// Package chat owns chat rooms, participants, and messages. The DM
// distinction (is_dm) is denormalized — recomputed on participant or tag
// changes rather than computed at read time so the UI doesn't have to
// know the rule. Authorization checks live one layer up.
package chat

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"strings"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/outbox"
	"github.com/bcnelson/pulse/services/api/internal/post"
	"github.com/bcnelson/pulse/services/api/internal/realtime"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

var (
	ErrNotFound        = errors.New("chat: not found")
	ErrAlreadyEdited   = errors.New("chat: body unchanged")
	ErrPromoteDM       = errors.New("chat: cannot promote a message in a tag-less room — add a tag first")
	ErrAlreadyPromoted = errors.New("chat: message already promoted")
)

type Service struct {
	DB    *pgxpool.Pool
	Posts *post.Service
}

// Room is the read-side row for a chat room.
type Room struct {
	ID            int64
	IsDM          bool
	CreatedAt     time.Time
	ArchivedAt    *time.Time
	LastMessageAt time.Time
}

// Participant is a (room, principal, role) row.
type Participant struct {
	PrincipalID int64
	Role        string
	JoinedAt    time.Time
	LeftAt      *time.Time
}

// Message is the read-side row for a chat message.
type Message struct {
	ID             int64
	ChatRoomID     int64
	AuthorID       int64
	Body           string
	ReplyTo        *int64
	CreatedAt      time.Time
	EditedAt       *time.Time
	DeletedAt      *time.Time
	PromotedToPost *int64
}

// CreateRoomInput is the payload for createRoom.
type CreateRoomInput struct {
	Tags         []int64
	Participants []ParticipantInput
}

type ParticipantInput struct {
	PrincipalID int64
	Role        string // 'member' | 'admin'
}

// SendInput captures a single send-message call.
type SendInput struct {
	RoomID   int64
	AuthorID int64
	Body     string
	ReplyTo  *int64
	Mentions []int64 // principal ids extracted from canonical mention links
	TagRefs  []int64 // tag ids extracted from canonical tag-reference links
}

// CreateRoom inserts a room with its initial tags and participants. Computes
// is_dm before returning. Per architecture: room with no org-tag + all-user
// participants is a DM.
func (s *Service) CreateRoom(ctx context.Context, in CreateRoomInput) (int64, error) {
	var id int64
	err := s.runInTx(ctx, func(tx pgx.Tx) error {
		row := tx.QueryRow(ctx, `INSERT INTO chat_rooms DEFAULT VALUES RETURNING id`)
		if err := row.Scan(&id); err != nil {
			return fmt.Errorf("insert room: %w", err)
		}
		for _, tagID := range in.Tags {
			if _, err := tx.Exec(ctx, `
                INSERT INTO chat_room_tags (chat_room_id, tag_id) VALUES ($1, $2)
            `, id, tagID); err != nil {
				return fmt.Errorf("attach tag: %w", err)
			}
		}
		for _, p := range in.Participants {
			role := p.Role
			if role == "" {
				role = "member"
			}
			if _, err := tx.Exec(ctx, `
                INSERT INTO chat_room_participants (chat_room_id, principal_id, role)
                VALUES ($1, $2, $3)
            `, id, p.PrincipalID, role); err != nil {
				return fmt.Errorf("add participant: %w", err)
			}
		}
		if err := s.recomputeIsDMTx(ctx, tx, id); err != nil {
			return err
		}
		return s.notifyParticipantsTx(ctx, tx, id, "room_created", nil)
	})
	return id, err
}

// AddParticipant adds (or rejoins) a principal to a room and recomputes
// is_dm. Idempotent: re-adding the same principal updates role and clears
// left_at.
func (s *Service) AddParticipant(ctx context.Context, roomID, principalID int64, role string) error {
	if role == "" {
		role = "member"
	}
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		if _, err := tx.Exec(ctx, `
            INSERT INTO chat_room_participants (chat_room_id, principal_id, role)
            VALUES ($1, $2, $3)
            ON CONFLICT (chat_room_id, principal_id) DO UPDATE
                SET role = EXCLUDED.role, left_at = NULL
        `, roomID, principalID, role); err != nil {
			return fmt.Errorf("add participant: %w", err)
		}
		if err := s.recomputeIsDMTx(ctx, tx, roomID); err != nil {
			return err
		}
		return s.notifyParticipantsTx(ctx, tx, roomID, "participant_changed", nil)
	})
}

// RemoveParticipant marks a participant as having left (preserves history).
func (s *Service) RemoveParticipant(ctx context.Context, roomID, principalID int64) error {
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		tag, err := tx.Exec(ctx, `
            UPDATE chat_room_participants
            SET left_at = now()
            WHERE chat_room_id = $1 AND principal_id = $2 AND left_at IS NULL
        `, roomID, principalID)
		if err != nil {
			return fmt.Errorf("remove participant: %w", err)
		}
		if tag.RowsAffected() == 0 {
			return ErrNotFound
		}
		if err := s.recomputeIsDMTx(ctx, tx, roomID); err != nil {
			return err
		}
		// Notify the removed principal too — their list view needs to drop
		// the room. notifyParticipantsTx only covers active members, so
		// emit one extra envelope for the departing principal.
		if err := s.notifyParticipantsTx(ctx, tx, roomID, "participant_changed", nil); err != nil {
			return err
		}
		payload := json.RawMessage(fmt.Sprintf(
			`{"room_id":"%s","kind":"participant_changed"}`, ids.FormatID(roomID)))
		sql, args := realtime.NotifySQL("chat.user."+ids.FormatID(principalID), payload)
		if _, err := tx.Exec(ctx, sql, args...); err != nil {
			return fmt.Errorf("notify removed user: %w", err)
		}
		return nil
	})
}

// AddTag attaches a tag to a room and recomputes is_dm. The DM → team
// space promotion path: adding an org tag flips is_dm to false.
func (s *Service) AddTag(ctx context.Context, roomID, tagID int64) error {
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		if _, err := tx.Exec(ctx, `
            INSERT INTO chat_room_tags (chat_room_id, tag_id) VALUES ($1, $2)
            ON CONFLICT DO NOTHING
        `, roomID, tagID); err != nil {
			return fmt.Errorf("attach tag: %w", err)
		}
		if err := s.recomputeIsDMTx(ctx, tx, roomID); err != nil {
			return err
		}
		return s.notifyParticipantsTx(ctx, tx, roomID, "participant_changed", nil)
	})
}

// RemoveTag detaches a tag from a room and recomputes is_dm.
func (s *Service) RemoveTag(ctx context.Context, roomID, tagID int64) error {
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		if _, err := tx.Exec(ctx, `
            DELETE FROM chat_room_tags WHERE chat_room_id = $1 AND tag_id = $2
        `, roomID, tagID); err != nil {
			return fmt.Errorf("detach tag: %w", err)
		}
		if err := s.recomputeIsDMTx(ctx, tx, roomID); err != nil {
			return err
		}
		return s.notifyParticipantsTx(ctx, tx, roomID, "participant_changed", nil)
	})
}

// recomputeIsDMTx evaluates the DM rule against the current state.
// is_dm = true iff:
//   - no workspace-kind tag attached, AND
//   - every active participant is a user (not a bot)
//
// Anything else falls back to false.
func (s *Service) recomputeIsDMTx(ctx context.Context, tx pgx.Tx, roomID int64) error {
	var hasWorkspaceTag bool
	if err := tx.QueryRow(ctx, `
        SELECT EXISTS (
          SELECT 1 FROM chat_room_tags crt
          JOIN tags t ON t.id = crt.tag_id
          WHERE crt.chat_room_id = $1 AND t.root_kind = 'workspace'
        )
    `, roomID).Scan(&hasWorkspaceTag); err != nil {
		return fmt.Errorf("check workspace tag: %w", err)
	}
	var allUsers bool
	if err := tx.QueryRow(ctx, `
        SELECT NOT EXISTS (
          SELECT 1 FROM chat_room_participants crp
          JOIN principals p ON p.id = crp.principal_id
          WHERE crp.chat_room_id = $1 AND crp.left_at IS NULL AND p.kind <> 'user'
        )
    `, roomID).Scan(&allUsers); err != nil {
		return fmt.Errorf("check participants: %w", err)
	}
	isDM := !hasWorkspaceTag && allUsers
	if _, err := tx.Exec(ctx, `UPDATE chat_rooms SET is_dm = $1 WHERE id = $2`, isDM, roomID); err != nil {
		return fmt.Errorf("update is_dm: %w", err)
	}
	return nil
}

// GetRoom returns a room by id.
func (s *Service) GetRoom(ctx context.Context, id int64) (*Room, error) {
	var r Room
	err := s.DB.QueryRow(ctx, `
        SELECT id, is_dm, created_at, archived_at, last_message_at
        FROM chat_rooms WHERE id = $1
    `, id).Scan(&r.ID, &r.IsDM, &r.CreatedAt, &r.ArchivedAt, &r.LastMessageAt)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, fmt.Errorf("load room: %w", err)
	}
	return &r, nil
}

// Participants returns the active participants of a room.
func (s *Service) Participants(ctx context.Context, roomID int64) ([]Participant, error) {
	rows, err := s.DB.Query(ctx, `
        SELECT principal_id, role, joined_at, left_at
        FROM chat_room_participants
        WHERE chat_room_id = $1
        ORDER BY joined_at
    `, roomID)
	if err != nil {
		return nil, fmt.Errorf("list participants: %w", err)
	}
	defer rows.Close()
	var out []Participant
	for rows.Next() {
		var p Participant
		if err := rows.Scan(&p.PrincipalID, &p.Role, &p.JoinedAt, &p.LeftAt); err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

// RoomTags returns the tag ids attached to a room.
func (s *Service) RoomTags(ctx context.Context, roomID int64) ([]int64, error) {
	rows, err := s.DB.Query(ctx, `SELECT tag_id FROM chat_room_tags WHERE chat_room_id = $1`, roomID)
	if err != nil {
		return nil, fmt.Errorf("list room tags: %w", err)
	}
	defer rows.Close()
	var out []int64
	for rows.Next() {
		var id int64
		if err := rows.Scan(&id); err != nil {
			return nil, err
		}
		out = append(out, id)
	}
	return out, rows.Err()
}

// ListMyRooms returns the chat rooms the viewer can see, ordered by
// last_message_at DESC. Visibility is enforced as a SQL predicate
// (perm.RoomVisibilityPredicateSQL) so a viewer never receives rows they
// can't access — no post-fetch filtering.
//
// Caller passes the predicate SQL fragment to keep the perm package out
// of the chat service's import graph. limit is capped at 200; before is
// optional and excludes rooms whose last_message_at >= before (i.e.
// "older than"). Archived rooms are excluded.
func (s *Service) ListMyRooms(ctx context.Context, viewer int64, predicateSQL string, limit int, before *time.Time) ([]*Room, error) {
	if limit <= 0 || limit > 200 {
		limit = 50
	}
	q := `
        SELECT r.id, r.is_dm, r.created_at, r.archived_at, r.last_message_at
        FROM chat_rooms r
        WHERE r.archived_at IS NULL
          AND ` + predicateSQL + `
          AND ($3::timestamptz IS NULL OR r.last_message_at < $3)
        ORDER BY r.last_message_at DESC
        LIMIT $2
    `
	rows, err := s.DB.Query(ctx, q, viewer, limit, before)
	if err != nil {
		return nil, fmt.Errorf("list my rooms: %w", err)
	}
	defer rows.Close()
	var out []*Room
	for rows.Next() {
		var r Room
		if err := rows.Scan(&r.ID, &r.IsDM, &r.CreatedAt, &r.ArchivedAt, &r.LastMessageAt); err != nil {
			return nil, err
		}
		out = append(out, &r)
	}
	return out, rows.Err()
}

// FindDMByParticipants returns the id of an active DM whose participant
// set is exactly the given principals. Returns ErrNotFound when no such
// room exists. The match is strict: extra or missing active participants
// disqualify the room. Archived rooms are excluded.
//
// Used by CreateOrFindDM to make createDM idempotent.
func (s *Service) FindDMByParticipants(ctx context.Context, principalIDs []int64) (int64, error) {
	if len(principalIDs) == 0 {
		return 0, ErrNotFound
	}
	var id int64
	err := s.DB.QueryRow(ctx, `
        SELECT crp.chat_room_id
        FROM chat_room_participants crp
        JOIN chat_rooms r ON r.id = crp.chat_room_id
        WHERE r.is_dm = TRUE
          AND r.archived_at IS NULL
          AND crp.left_at IS NULL
          AND crp.principal_id = ANY($1::bigint[])
        GROUP BY crp.chat_room_id
        HAVING COUNT(*) = $2::int
           AND COUNT(*) = (
             SELECT COUNT(*) FROM chat_room_participants
             WHERE chat_room_id = crp.chat_room_id AND left_at IS NULL
           )
        LIMIT 1
    `, principalIDs, len(principalIDs)).Scan(&id)
	if errors.Is(err, pgx.ErrNoRows) {
		return 0, ErrNotFound
	}
	if err != nil {
		return 0, fmt.Errorf("find dm: %w", err)
	}
	return id, nil
}

// CreateOrFindDM returns an existing DM room with exactly the set
// {viewer ∪ others} if one exists, otherwise creates a new DM with
// viewer as admin and the rest as members. Idempotent for repeated calls
// with the same participant set. Concurrent calls may race; this is
// acceptable — a duplicate room is the worst case and stops being a
// problem after the second client also calls CreateOrFindDM.
func (s *Service) CreateOrFindDM(ctx context.Context, viewer int64, others []int64) (int64, error) {
	set := make(map[int64]struct{}, len(others)+1)
	set[viewer] = struct{}{}
	for _, p := range others {
		set[p] = struct{}{}
	}
	if len(set) < 2 {
		return 0, fmt.Errorf("dm needs at least 2 distinct participants")
	}
	all := make([]int64, 0, len(set))
	for p := range set {
		all = append(all, p)
	}
	if id, err := s.FindDMByParticipants(ctx, all); err == nil {
		return id, nil
	} else if !errors.Is(err, ErrNotFound) {
		return 0, err
	}
	parts := make([]ParticipantInput, 0, len(all))
	for _, p := range all {
		role := "member"
		if p == viewer {
			role = "admin"
		}
		parts = append(parts, ParticipantInput{PrincipalID: p, Role: role})
	}
	id, err := s.CreateRoom(ctx, CreateRoomInput{Participants: parts})
	if err != nil {
		return 0, err
	}
	// One more lookup after creation to handle the rare race where another
	// client created the same DM between our miss and our insert. If a
	// duplicate exists, prefer the older one (smallest id).
	if dup, err := s.FindDMByParticipants(ctx, all); err == nil && dup != id {
		// Both rooms exist; we keep the duplicate row but return the older
		// one so subsequent callers converge. The orphan can be reaped by
		// a later sweep if needed.
		if dup < id {
			return dup, nil
		}
	}
	return id, nil
}

// SendMessage inserts a chat message, writes mention/tag-ref junctions,
// emits a chat.room.<id> NOTIFY (per-room open subscribers re-fetch and
// recheck visibility) and a chat.user.<pid> NOTIFY for every active
// participant so each one's room-list view can splice the bump without
// polling.
func (s *Service) SendMessage(ctx context.Context, in SendInput) (int64, error) {
	var id int64
	err := s.runInTx(ctx, func(tx pgx.Tx) error {
		row := tx.QueryRow(ctx, `
            INSERT INTO messages (chat_room_id, author_id, body, reply_to)
            VALUES ($1, $2, $3, $4) RETURNING id
        `, in.RoomID, in.AuthorID, in.Body, in.ReplyTo)
		if err := row.Scan(&id); err != nil {
			return fmt.Errorf("insert message: %w", err)
		}
		for _, p := range in.Mentions {
			if _, err := tx.Exec(ctx, `
                INSERT INTO message_mentions (message_id, principal_id) VALUES ($1, $2)
                ON CONFLICT DO NOTHING
            `, id, p); err != nil {
				return fmt.Errorf("insert mention: %w", err)
			}
		}
		for _, t := range in.TagRefs {
			if _, err := tx.Exec(ctx, `
                INSERT INTO message_tag_refs (message_id, tag_id) VALUES ($1, $2)
                ON CONFLICT DO NOTHING
            `, id, t); err != nil {
				return fmt.Errorf("insert tag ref: %w", err)
			}
		}
		// Bump denormalized recency so the room-list query is one index scan.
		var lastAt time.Time
		if err := tx.QueryRow(ctx, `
            UPDATE chat_rooms SET last_message_at = now() WHERE id = $1
            RETURNING last_message_at
        `, in.RoomID).Scan(&lastAt); err != nil {
			return fmt.Errorf("bump last_message_at: %w", err)
		}
		// pg_notify is the realtime hook — payload carries IDs only,
		// subscribers re-fetch + recheck visibility before emitting.
		payload := json.RawMessage(fmt.Sprintf(
			`{"message_id":"%s","author_id":"%s","room_id":"%s","kind":"sent"}`,
			ids.FormatID(id), ids.FormatID(in.AuthorID), ids.FormatID(in.RoomID)))
		sql, args := realtime.NotifySQL("chat.room."+ids.FormatID(in.RoomID), payload)
		if _, err := tx.Exec(ctx, sql, args...); err != nil {
			return fmt.Errorf("notify: %w", err)
		}
		if err := s.notifyParticipantsTx(ctx, tx, in.RoomID, "message_added", &lastAt); err != nil {
			return err
		}
		return outbox.Enqueue(ctx, tx, "notification.fanout", map[string]any{
			"source_type": "message",
			"source_id":   ids.FormatID(id),
			"actor_id":    ids.FormatID(in.AuthorID),
			"event":       "sent",
		})
	})
	return id, err
}

// notifyParticipantsTx emits one chat.user.<pid> envelope per active
// participant of the room. Used by SendMessage, CreateRoom,
// AddParticipant, RemoveParticipant, AddTag, RemoveTag — the client uses
// this to live-update its room list without polling.
//
// Reads the participant set inside the same tx so a concurrent join/leave
// can't slip past the snapshot.
func (s *Service) notifyParticipantsTx(ctx context.Context, tx pgx.Tx, roomID int64, kind string, lastAt *time.Time) error {
	rows, err := tx.Query(ctx, `
        SELECT principal_id FROM chat_room_participants
        WHERE chat_room_id = $1 AND left_at IS NULL
    `, roomID)
	if err != nil {
		return fmt.Errorf("load participants for notify: %w", err)
	}
	defer rows.Close()
	var pids []int64
	for rows.Next() {
		var pid int64
		if err := rows.Scan(&pid); err != nil {
			return err
		}
		pids = append(pids, pid)
	}
	if err := rows.Err(); err != nil {
		return err
	}
	roomStr := ids.FormatID(roomID)
	var lastStr string
	if lastAt != nil {
		lastStr = lastAt.UTC().Format(time.RFC3339Nano)
	}
	for _, pid := range pids {
		var payload json.RawMessage
		if lastStr != "" {
			payload = json.RawMessage(fmt.Sprintf(
				`{"room_id":"%s","kind":%q,"last_message_at":%q}`, roomStr, kind, lastStr))
		} else {
			payload = json.RawMessage(fmt.Sprintf(
				`{"room_id":"%s","kind":%q}`, roomStr, kind))
		}
		sql, args := realtime.NotifySQL("chat.user."+ids.FormatID(pid), payload)
		if _, err := tx.Exec(ctx, sql, args...); err != nil {
			return fmt.Errorf("notify user %d: %w", pid, err)
		}
	}
	return nil
}

// GetMessage returns a message by id.
func (s *Service) GetMessage(ctx context.Context, id int64) (*Message, error) {
	var m Message
	err := s.DB.QueryRow(ctx, `
        SELECT id, chat_room_id, author_id, body, reply_to, created_at, edited_at, deleted_at, promoted_to_post
        FROM messages WHERE id = $1
    `, id).Scan(&m.ID, &m.ChatRoomID, &m.AuthorID, &m.Body, &m.ReplyTo, &m.CreatedAt, &m.EditedAt, &m.DeletedAt, &m.PromotedToPost)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, fmt.Errorf("load message: %w", err)
	}
	return &m, nil
}

// EditMessage updates the body, re-derives the mention and tag-ref
// junctions from the new body, and stamps edited_at — all in a single
// transaction. Note: M3 still does NOT snapshot prior body to a
// message_edits table; chat edit history is deferred to a later
// milestone if user research demands it.
func (s *Service) EditMessage(ctx context.Context, id, editor int64, body string, mentions, tagRefs []int64) error {
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		var roomID int64
		if err := tx.QueryRow(ctx, `SELECT chat_room_id FROM messages WHERE id = $1`, id).Scan(&roomID); err != nil {
			if errors.Is(err, pgx.ErrNoRows) {
				return ErrNotFound
			}
			return fmt.Errorf("load room id: %w", err)
		}
		tag, err := tx.Exec(ctx, `
            UPDATE messages SET body = $1, edited_at = now()
            WHERE id = $2 AND deleted_at IS NULL AND body <> $1
        `, body, id)
		if err != nil {
			return fmt.Errorf("edit message: %w", err)
		}
		if tag.RowsAffected() == 0 {
			var exists bool
			if err := tx.QueryRow(ctx,
				`SELECT EXISTS(SELECT 1 FROM messages WHERE id = $1 AND deleted_at IS NULL)`, id).
				Scan(&exists); err != nil {
				return err
			}
			if !exists {
				return ErrNotFound
			}
			return ErrAlreadyEdited
		}
		if _, err := tx.Exec(ctx, `DELETE FROM message_mentions WHERE message_id = $1`, id); err != nil {
			return fmt.Errorf("clear mentions: %w", err)
		}
		for _, p := range mentions {
			if _, err := tx.Exec(ctx, `
                INSERT INTO message_mentions (message_id, principal_id) VALUES ($1, $2)
                ON CONFLICT DO NOTHING
            `, id, p); err != nil {
				return fmt.Errorf("insert mention: %w", err)
			}
		}
		if _, err := tx.Exec(ctx, `DELETE FROM message_tag_refs WHERE message_id = $1`, id); err != nil {
			return fmt.Errorf("clear tag refs: %w", err)
		}
		for _, t := range tagRefs {
			if _, err := tx.Exec(ctx, `
                INSERT INTO message_tag_refs (message_id, tag_id) VALUES ($1, $2)
                ON CONFLICT DO NOTHING
            `, id, t); err != nil {
				return fmt.Errorf("insert tag ref: %w", err)
			}
		}
		// Re-fire the room topic so open subscribers refetch and surface the
		// new body. Same payload shape as send, with kind:"edited".
		payload := json.RawMessage(fmt.Sprintf(
			`{"message_id":"%s","author_id":"%s","room_id":"%s","kind":"edited"}`,
			ids.FormatID(id), ids.FormatID(editor), ids.FormatID(roomID)))
		sql, args := realtime.NotifySQL("chat.room."+ids.FormatID(roomID), payload)
		if _, err := tx.Exec(ctx, sql, args...); err != nil {
			return fmt.Errorf("notify edit: %w", err)
		}
		return nil
	})
}

// MessageMentions returns the principal ids mentioned in a chat message.
func (s *Service) MessageMentions(ctx context.Context, id int64) ([]int64, error) {
	rows, err := s.DB.Query(ctx,
		`SELECT principal_id FROM message_mentions WHERE message_id = $1`, id)
	if err != nil {
		return nil, fmt.Errorf("load message mentions: %w", err)
	}
	defer rows.Close()
	var out []int64
	for rows.Next() {
		var p int64
		if err := rows.Scan(&p); err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

// MessageTagRefs returns the tag ids referenced inline in a chat message.
func (s *Service) MessageTagRefs(ctx context.Context, id int64) ([]int64, error) {
	rows, err := s.DB.Query(ctx,
		`SELECT tag_id FROM message_tag_refs WHERE message_id = $1`, id)
	if err != nil {
		return nil, fmt.Errorf("load message tag refs: %w", err)
	}
	defer rows.Close()
	var out []int64
	for rows.Next() {
		var t int64
		if err := rows.Scan(&t); err != nil {
			return nil, err
		}
		out = append(out, t)
	}
	return out, rows.Err()
}

// DeleteMessage soft-deletes a message and notifies the room topic so
// open subscribers can drop the row.
func (s *Service) DeleteMessage(ctx context.Context, id int64) error {
	return s.runInTx(ctx, func(tx pgx.Tx) error {
		var roomID, authorID int64
		if err := tx.QueryRow(ctx,
			`SELECT chat_room_id, author_id FROM messages WHERE id = $1`, id).
			Scan(&roomID, &authorID); err != nil {
			if errors.Is(err, pgx.ErrNoRows) {
				return ErrNotFound
			}
			return fmt.Errorf("load message: %w", err)
		}
		tag, err := tx.Exec(ctx,
			`UPDATE messages SET deleted_at = now() WHERE id = $1 AND deleted_at IS NULL`, id)
		if err != nil {
			return fmt.Errorf("delete message: %w", err)
		}
		if tag.RowsAffected() == 0 {
			return ErrNotFound
		}
		payload := json.RawMessage(fmt.Sprintf(
			`{"message_id":"%s","author_id":"%s","room_id":"%s","kind":"deleted"}`,
			ids.FormatID(id), ids.FormatID(authorID), ids.FormatID(roomID)))
		sql, args := realtime.NotifySQL("chat.room."+ids.FormatID(roomID), payload)
		if _, err := tx.Exec(ctx, sql, args...); err != nil {
			return fmt.Errorf("notify delete: %w", err)
		}
		return nil
	})
}

// ListMessages returns active messages in a room, oldest first, capped
// at limit. Soft-deleted messages render as `[deleted]` placeholders;
// for now we just exclude them — the client-side placeholder UX comes
// when chat surfaces ship in the Flutter app (M5).
func (s *Service) ListMessages(ctx context.Context, roomID int64, limit int) ([]*Message, error) {
	if limit <= 0 || limit > 500 {
		limit = 100
	}
	rows, err := s.DB.Query(ctx, `
        SELECT id, chat_room_id, author_id, body, reply_to, created_at, edited_at, deleted_at, promoted_to_post
        FROM messages
        WHERE chat_room_id = $1 AND deleted_at IS NULL
        ORDER BY created_at DESC
        LIMIT $2
    `, roomID, limit)
	if err != nil {
		return nil, fmt.Errorf("list messages: %w", err)
	}
	defer rows.Close()
	var out []*Message
	for rows.Next() {
		var m Message
		if err := rows.Scan(&m.ID, &m.ChatRoomID, &m.AuthorID, &m.Body, &m.ReplyTo, &m.CreatedAt, &m.EditedAt, &m.DeletedAt, &m.PromotedToPost); err != nil {
			return nil, err
		}
		out = append(out, &m)
	}
	return out, rows.Err()
}

// PromoteMessage hoists a chat message into a post. Tag attachments come
// from the room's tags; mentions are extracted from the body. The
// message's promoted_to_post is set so the UI can link both directions.
// Returns the new post id.
//
// Constraints:
//   - room must have at least one tag (otherwise the post would be invisible)
//   - message must not already be promoted (idempotency error)
func (s *Service) PromoteMessage(ctx context.Context, msgID, promoter int64) (int64, error) {
	var postID int64
	err := s.runInTx(ctx, func(tx pgx.Tx) error {
		var roomID int64
		var body string
		var existing *int64
		err := tx.QueryRow(ctx, `
            SELECT chat_room_id, body, promoted_to_post
            FROM messages WHERE id = $1 AND deleted_at IS NULL FOR UPDATE
        `, msgID).Scan(&roomID, &body, &existing)
		if errors.Is(err, pgx.ErrNoRows) {
			return ErrNotFound
		}
		if err != nil {
			return fmt.Errorf("lock message: %w", err)
		}
		if existing != nil {
			postID = *existing
			return ErrAlreadyPromoted
		}
		// Pull room tags inside the same tx so a concurrent tag change
		// doesn't slip past the constraint check below.
		tagRows, err := tx.Query(ctx, `SELECT tag_id FROM chat_room_tags WHERE chat_room_id = $1`, roomID)
		if err != nil {
			return fmt.Errorf("load room tags: %w", err)
		}
		var tagIDs []int64
		for tagRows.Next() {
			var t int64
			if err := tagRows.Scan(&t); err != nil {
				tagRows.Close()
				return err
			}
			tagIDs = append(tagIDs, t)
		}
		tagRows.Close()
		if len(tagIDs) == 0 {
			return ErrPromoteDM
		}
		// Insert the post directly inside this tx so the cross-table state
		// (post + post_tags + messages.promoted_to_post) is atomic.
		title := promoteTitle(body)
		row := tx.QueryRow(ctx, `
            INSERT INTO posts (title, body, author_id) VALUES ($1, $2, $3)
            RETURNING id
        `, title, body, promoter)
		if err := row.Scan(&postID); err != nil {
			return fmt.Errorf("insert post: %w", err)
		}
		for _, tid := range tagIDs {
			if _, err := tx.Exec(ctx, `
                INSERT INTO post_tags (post_id, tag_id, view_role, interact_role, moderate_role)
                VALUES ($1, $2, TRUE, TRUE, TRUE)
            `, postID, tid); err != nil {
				return fmt.Errorf("insert post_tag: %w", err)
			}
		}
		if _, err := tx.Exec(ctx,
			`UPDATE messages SET promoted_to_post = $1 WHERE id = $2`, postID, msgID); err != nil {
			return fmt.Errorf("link promotion: %w", err)
		}
		return nil
	})
	return postID, err
}

func promoteTitle(body string) string {
	body = strings.TrimSpace(body)
	if len(body) == 0 {
		return "(promoted message)"
	}
	if i := strings.IndexAny(body, "\n.!?"); i > 0 && i < 80 {
		return body[:i]
	}
	if len(body) > 60 {
		return body[:60] + "…"
	}
	return body
}

func (s *Service) runInTx(ctx context.Context, fn func(pgx.Tx) error) error {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return fmt.Errorf("begin: %w", err)
	}
	defer func() { _ = tx.Rollback(ctx) }()
	if err := fn(tx); err != nil {
		return err
	}
	return tx.Commit(ctx)
}
