// Package notification owns the inbox table, the fan-out steps, and the
// tag-typed-field registry that decides who hears about which event.
//
// Architecture: every relevant write (post create, comment create, task
// create/assign, message create) enqueues a `notification.fanout` row in
// the dbos_outbox table within the same transaction. The DBOS workflow
// in internal/workflows runs ResolveRecipients then WriteAndNotify as
// durable steps; each step is checkpointed so a crash mid-fanout
// resumes from the last completed step on restart.
//
// Decoupling enqueue from delivery means a hot post in a widely-subscribed
// tag doesn't block the request path on N inserts; the worker can also be
// scaled horizontally.
package notification

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/notifprefs"
	"github.com/bcnelson/pulse/services/api/internal/push"
	"github.com/bcnelson/pulse/services/api/internal/realtime"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// Reason values match the CHECK constraint on notifications.reason.
const (
	ReasonAssignment      = "assignment"
	ReasonMention         = "mention"
	ReasonWatcher         = "watcher"
	ReasonTagSubscription = "tag_subscription"
	ReasonDM              = "dm"
)

// Urgency values match the CHECK constraint on notifications.urgency.
const (
	UrgencyHigh   = "high"
	UrgencyNormal = "normal"
	UrgencyLow    = "low"
)

// FanoutPayload is the JSON encoded into dbos_outbox.input for a fan-out
// row. Producers fill it in inside the same transaction as the source
// write; the DBOS workflow decodes it and runs ResolveRecipients +
// WriteAndNotify as steps.
type FanoutPayload struct {
	SourceType  string  `json:"source_type"`            // 'post','comment','task','message'
	SourceID    string  `json:"source_id"`              // uuid of the source
	ActorID     string  `json:"actor_id"`               // principal who triggered the event
	Event       string  `json:"event"`                  // 'created','assigned','mentioned','sent', etc.
	RecipientID *string `json:"recipient_id,omitempty"` // optional: pre-resolved single recipient
}

// FanoutWorkflowName is the workflow_name written to dbos_outbox for
// notification fan-out and the key the DBOS dispatcher routes on.
const FanoutWorkflowName = "notification.fanout"

// Querier matches *pgxpool.Pool and pgx.Tx.
type Querier interface {
	Exec(ctx context.Context, sql string, args ...any) (pgconn.CommandTag, error)
}

// Pusher is what notification.fanout dispatches push notifications
// through. internal/push.Service satisfies it; tests can substitute a
// fake. The interface is declared here so the notification package
// stays decoupled from the concrete provider.
type Pusher interface {
	Dispatch(ctx context.Context, target push.Target, reason, title, body string) error
}

type Service struct {
	DB *pgxpool.Pool

	// Push is optional. When non-nil the fan-out handler dispatches a
	// push for any high-urgency notification whose channel decision
	// says push is on.
	Push Pusher

	// Prefs is optional. When non-nil the fan-out handler consults
	// per-principal notification preferences (inbox / realtime / push
	// channels, quiet hours, snooze, per-tag overrides, bypass_dnd,
	// force_mute). When nil, all three channels are treated as on for
	// every recipient (legacy behavior).
	Prefs *notifprefs.Service
}

// Recipient is the resolved target of a notification — recipient,
// reason, urgency, and the originating tag for context.
type Recipient struct {
	PrincipalID int64
	Reason      string
	Urgency     string
	SourceTagID *int64
}

// Inbox returns the recipient's notifications, newest first. unreadOnly
// constrains to read_at IS NULL; limit caps the page.
type Notification struct {
	ID          int64
	RecipientID int64
	Reason      string
	Urgency     string
	SourceType  string
	SourceID    int64
	SourceTagID *int64
	ReadAt      *time.Time
	CreatedAt   time.Time
}

func (s *Service) Inbox(ctx context.Context, recipient int64, unreadOnly bool, limit int) ([]*Notification, error) {
	if limit <= 0 || limit > 200 {
		limit = 50
	}
	rows, err := s.DB.Query(ctx, `
        SELECT id, recipient_id, reason, urgency, source_type, source_id,
               source_tag_id, read_at, created_at
        FROM notifications
        WHERE recipient_id = $1
          AND ($2::BOOLEAN IS FALSE OR read_at IS NULL)
        ORDER BY created_at DESC
        LIMIT $3
    `, recipient, unreadOnly, limit)
	if err != nil {
		return nil, fmt.Errorf("inbox: %w", err)
	}
	defer rows.Close()
	out := []*Notification{}
	for rows.Next() {
		var n Notification
		if err := rows.Scan(&n.ID, &n.RecipientID, &n.Reason, &n.Urgency,
			&n.SourceType, &n.SourceID, &n.SourceTagID, &n.ReadAt, &n.CreatedAt); err != nil {
			return nil, err
		}
		out = append(out, &n)
	}
	return out, rows.Err()
}

// MarkRead sets read_at on the named notifications belonging to recipient.
func (s *Service) MarkRead(ctx context.Context, recipient int64, ids []int64) error {
	if len(ids) == 0 {
		return nil
	}
	_, err := s.DB.Exec(ctx, `
        UPDATE notifications
           SET read_at = now()
         WHERE recipient_id = $1
           AND id = ANY($2::BIGINT[])
           AND read_at IS NULL
    `, recipient, ids)
	return err
}

// MarkAllRead marks every unread notification as read for the recipient.
func (s *Service) MarkAllRead(ctx context.Context, recipient int64) error {
	_, err := s.DB.Exec(ctx, `
        UPDATE notifications SET read_at = now()
         WHERE recipient_id = $1 AND read_at IS NULL
    `, recipient)
	return err
}

// Get returns one notification or ErrNotFound. Used by the realtime
// dispatcher to load a row before forwarding to a subscription.
func (s *Service) Get(ctx context.Context, id int64) (*Notification, error) {
	var n Notification
	row := s.DB.QueryRow(ctx, `
        SELECT id, recipient_id, reason, urgency, source_type, source_id,
               source_tag_id, read_at, created_at
        FROM notifications WHERE id = $1
    `, id)
	if err := row.Scan(&n.ID, &n.RecipientID, &n.Reason, &n.Urgency,
		&n.SourceType, &n.SourceID, &n.SourceTagID, &n.ReadAt, &n.CreatedAt); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil, ErrNotFound
		}
		return nil, err
	}
	return &n, nil
}

var ErrNotFound = errors.New("notification: not found")

// ParseFanoutIDs decodes the typed source and actor IDs from p. Kept on
// the Service for symmetry with the rest of the public surface and so the
// DBOS workflow can validate inputs once before kicking off steps.
func (s *Service) ParseFanoutIDs(p FanoutPayload) (srcID, actorID int64, err error) {
	srcID, _, err = ids.ParseAny(p.SourceID)
	if err != nil {
		return 0, 0, fmt.Errorf("source_id: %w", err)
	}
	actorID, err = ids.ParseAs(ids.KindUser, p.ActorID)
	if err != nil {
		return 0, 0, fmt.Errorf("actor_id: %w", err)
	}
	return srcID, actorID, nil
}

// ResolveRecipients dispatches to the source-type-specific resolver. Add
// new sources here; the rest of the fan-out is generic. Pure read — safe
// to run as a DBOS step.
func (s *Service) ResolveRecipients(ctx context.Context, p FanoutPayload, srcID, actorID int64) ([]Recipient, error) {
	switch p.SourceType {
	case "task":
		return s.taskRecipients(ctx, p, srcID, actorID)
	case "post":
		return s.postRecipients(ctx, srcID, actorID)
	case "comment":
		return s.commentRecipients(ctx, srcID, actorID)
	case "message":
		return s.messageRecipients(ctx, srcID, actorID)
	default:
		return nil, fmt.Errorf("unknown source_type %q", p.SourceType)
	}
}

// taskRecipients enumerates assignees + watchers + tag subscribers for a
// task. If RecipientID is set on an "assigned" event, only that principal
// is notified (the assigned-to person, with reason=assignment).
func (s *Service) taskRecipients(ctx context.Context, p FanoutPayload, taskID, actorID int64) ([]Recipient, error) {
	if p.Event == "assigned" && p.RecipientID != nil {
		recID, err := ids.ParseAs(ids.KindUser, *p.RecipientID)
		if err != nil {
			return nil, fmt.Errorf("recipient_id: %w", err)
		}
		if recID == actorID {
			return nil, nil
		}
		urgency, tagID := s.subscriptionDecision(ctx, recID, "task", taskID, ReasonAssignment)
		if urgency == "" {
			urgency = UrgencyHigh // assignments default to high
		}
		return []Recipient{{
			PrincipalID: recID, Reason: ReasonAssignment, Urgency: urgency, SourceTagID: tagID,
		}}, nil
	}

	// Created or otherwise: notify all assignees (reason=assignment), watchers
	// (reason=watcher), and tag subscribers (reason=tag_subscription).
	assignees, err := s.principalsFromJoin(ctx, "task_assignees", "task_id", "principal_id", taskID)
	if err != nil {
		return nil, err
	}
	watchers, err := s.principalsFromJoin(ctx, "task_watchers", "task_id", "principal_id", taskID)
	if err != nil {
		return nil, err
	}
	subscribers, err := s.tagSubscribersForTaskOrPost(ctx, "task_tags", "task_id", taskID)
	if err != nil {
		return nil, err
	}

	out := []Recipient{}
	seen := map[int64]struct{}{actorID: {}}
	add := func(p int64, reason string, defaultUrgency string) {
		if _, dup := seen[p]; dup {
			return
		}
		urgency, tagID := s.subscriptionDecision(ctx, p, "task", taskID, reason)
		if urgency == "" {
			urgency = defaultUrgency
		}
		out = append(out, Recipient{PrincipalID: p, Reason: reason, Urgency: urgency, SourceTagID: tagID})
		seen[p] = struct{}{}
	}
	for _, p := range assignees {
		add(p, ReasonAssignment, UrgencyHigh)
	}
	for _, p := range watchers {
		add(p, ReasonWatcher, UrgencyNormal)
	}
	for _, ts := range subscribers {
		if _, dup := seen[ts.PrincipalID]; dup {
			continue
		}
		out = append(out, Recipient{
			PrincipalID: ts.PrincipalID,
			Reason:      ReasonTagSubscription,
			Urgency:     ts.Urgency,
			SourceTagID: &ts.TagID,
		})
		seen[ts.PrincipalID] = struct{}{}
	}
	return out, nil
}

// postRecipients = mentions + tag subscribers.
func (s *Service) postRecipients(ctx context.Context, postID, actorID int64) ([]Recipient, error) {
	mentions, err := s.principalsFromJoin(ctx, "post_mentions", "post_id", "principal_id", postID)
	if err != nil {
		return nil, err
	}
	subscribers, err := s.tagSubscribersForTaskOrPost(ctx, "post_tags", "post_id", postID)
	if err != nil {
		return nil, err
	}

	out := []Recipient{}
	seen := map[int64]struct{}{actorID: {}}
	for _, p := range mentions {
		if _, dup := seen[p]; dup {
			continue
		}
		urgency, tagID := s.subscriptionDecision(ctx, p, "post", postID, ReasonMention)
		if urgency == "" {
			urgency = UrgencyHigh
		}
		out = append(out, Recipient{PrincipalID: p, Reason: ReasonMention, Urgency: urgency, SourceTagID: tagID})
		seen[p] = struct{}{}
	}
	for _, ts := range subscribers {
		if _, dup := seen[ts.PrincipalID]; dup {
			continue
		}
		out = append(out, Recipient{
			PrincipalID: ts.PrincipalID,
			Reason:      ReasonTagSubscription,
			Urgency:     ts.Urgency,
			SourceTagID: &ts.TagID,
		})
		seen[ts.PrincipalID] = struct{}{}
	}
	return out, nil
}

// commentRecipients = comment mentions + parent post tag subscribers.
func (s *Service) commentRecipients(ctx context.Context, commentID, actorID int64) ([]Recipient, error) {
	var postID int64
	if err := s.DB.QueryRow(ctx,
		`SELECT post_id FROM comments WHERE id = $1`, commentID).Scan(&postID); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil, nil
		}
		return nil, err
	}
	mentions, err := s.principalsFromJoin(ctx, "comment_mentions", "comment_id", "principal_id", commentID)
	if err != nil {
		return nil, err
	}
	subscribers, err := s.tagSubscribersForTaskOrPost(ctx, "post_tags", "post_id", postID)
	if err != nil {
		return nil, err
	}

	out := []Recipient{}
	seen := map[int64]struct{}{actorID: {}}
	for _, p := range mentions {
		if _, dup := seen[p]; dup {
			continue
		}
		urgency, _ := s.subscriptionDecision(ctx, p, "comment", commentID, ReasonMention)
		if urgency == "" {
			urgency = UrgencyHigh
		}
		out = append(out, Recipient{PrincipalID: p, Reason: ReasonMention, Urgency: urgency})
		seen[p] = struct{}{}
	}
	for _, ts := range subscribers {
		if _, dup := seen[ts.PrincipalID]; dup {
			continue
		}
		out = append(out, Recipient{
			PrincipalID: ts.PrincipalID,
			Reason:      ReasonTagSubscription,
			Urgency:     ts.Urgency,
			SourceTagID: &ts.TagID,
		})
		seen[ts.PrincipalID] = struct{}{}
	}
	return out, nil
}

// messageRecipients = mentions (reason=mention, urgency=high) layered on
// top of DM participants (reason=dm) for a DM room, or tag subscribers
// (reason=tag_subscription) for a team room. Mentions take precedence and
// dedupe everything below them.
func (s *Service) messageRecipients(ctx context.Context, messageID, actorID int64) ([]Recipient, error) {
	var roomID int64
	var isDM bool
	if err := s.DB.QueryRow(ctx, `
        SELECT cr.id, cr.is_dm
        FROM messages m JOIN chat_rooms cr ON cr.id = m.chat_room_id
        WHERE m.id = $1
    `, messageID).Scan(&roomID, &isDM); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil, nil
		}
		return nil, err
	}

	mentions, err := s.principalsFromJoin(ctx, "message_mentions", "message_id", "principal_id", messageID)
	if err != nil {
		return nil, err
	}

	out := []Recipient{}
	seen := map[int64]struct{}{actorID: {}}
	for _, p := range mentions {
		if _, dup := seen[p]; dup {
			continue
		}
		out = append(out, Recipient{PrincipalID: p, Reason: ReasonMention, Urgency: UrgencyHigh})
		seen[p] = struct{}{}
	}

	if isDM {
		rows, err := s.DB.Query(ctx, `
            SELECT principal_id FROM chat_room_participants
            WHERE chat_room_id = $1 AND principal_id <> $2 AND left_at IS NULL
        `, roomID, actorID)
		if err != nil {
			return nil, err
		}
		defer rows.Close()
		for rows.Next() {
			var p int64
			if err := rows.Scan(&p); err != nil {
				return nil, err
			}
			if _, dup := seen[p]; dup {
				continue
			}
			out = append(out, Recipient{PrincipalID: p, Reason: ReasonDM, Urgency: UrgencyHigh})
			seen[p] = struct{}{}
		}
		return out, rows.Err()
	}

	subscribers, err := s.tagSubscribersForTaskOrPost(ctx, "chat_room_tags", "chat_room_id", roomID)
	if err != nil {
		return nil, err
	}
	for _, ts := range subscribers {
		if _, dup := seen[ts.PrincipalID]; dup {
			continue
		}
		out = append(out, Recipient{
			PrincipalID: ts.PrincipalID,
			Reason:      ReasonTagSubscription,
			Urgency:     ts.Urgency,
			SourceTagID: &ts.TagID,
		})
		seen[ts.PrincipalID] = struct{}{}
	}
	return out, nil
}

// principalsFromJoin reads principal ids from a join table (assignees,
// watchers, mentions, etc.). Generic over the join schema as long as the
// columns are named.
func (s *Service) principalsFromJoin(ctx context.Context, table, sourceCol, principalCol string, sourceID int64) ([]int64, error) {
	// Table/column names are constants in this package — never user input.
	// Direct interpolation is intentional and safe here.
	q := fmt.Sprintf(`SELECT %s FROM %s WHERE %s = $1`, principalCol, table, sourceCol)
	rows, err := s.DB.Query(ctx, q, sourceID)
	if err != nil {
		return nil, fmt.Errorf("query %s: %w", table, err)
	}
	defer rows.Close()
	out := []int64{}
	for rows.Next() {
		var p int64
		if err := rows.Scan(&p); err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

type tagSubscriber struct {
	PrincipalID int64
	TagID       int64
	Urgency     string
}

// tagSubscribersForTaskOrPost finds tag subscribers (cascading) of any tag
// attached to the source. Returns one row per principal (closest tag
// wins); the caller dedupes against other reasons. Per-channel filtering
// is the notifprefs layer's job — this function returns every candidate.
func (s *Service) tagSubscribersForTaskOrPost(ctx context.Context, tagJoinTable, sourceCol string, sourceID int64) ([]tagSubscriber, error) {
	q := fmt.Sprintf(`
        SELECT DISTINCT ON (s.principal_id)
               s.principal_id, j.tag_id, s.urgency
        FROM %s j
        JOIN tag_closure c ON c.descendant_id = j.tag_id
        JOIN subscriptions s ON s.tag_id = c.ancestor_id
        WHERE j.%s = $1
          AND (c.depth = 0 OR s.cascade = TRUE)
        ORDER BY s.principal_id, c.depth ASC
    `, tagJoinTable, sourceCol)
	rows, err := s.DB.Query(ctx, q, sourceID)
	if err != nil {
		return nil, fmt.Errorf("query subscribers: %w", err)
	}
	defer rows.Close()
	out := []tagSubscriber{}
	for rows.Next() {
		var ts tagSubscriber
		if err := rows.Scan(&ts.PrincipalID, &ts.TagID, &ts.Urgency); err != nil {
			return nil, err
		}
		out = append(out, ts)
	}
	return out, rows.Err()
}

// subscriptionDecision looks up the recipient's strongest applicable
// subscription urgency for the source's tags, and returns ("", nil) if
// they have no subscription that affects this notification (caller
// applies its own default urgency).
//
// The reason argument is checked against reason_filter; an empty filter
// matches all reasons.
func (s *Service) subscriptionDecision(ctx context.Context, principal int64, sourceType string, sourceID int64, reason string) (string, *int64) {
	var joinTable, sourceCol string
	switch sourceType {
	case "task":
		joinTable, sourceCol = "task_tags", "task_id"
	case "post":
		joinTable, sourceCol = "post_tags", "post_id"
	case "comment":
		// Comments inherit from parent post.
		var postID int64
		if err := s.DB.QueryRow(ctx,
			`SELECT post_id FROM comments WHERE id = $1`, sourceID).Scan(&postID); err != nil {
			return "", nil
		}
		return s.subscriptionDecision(ctx, principal, "post", postID, reason)
	case "message":
		joinTable, sourceCol = "chat_room_tags", "chat_room_id"
	default:
		return "", nil
	}

	q := fmt.Sprintf(`
        SELECT s.urgency, j.tag_id
        FROM %s j
        JOIN tag_closure c ON c.descendant_id = j.tag_id
        JOIN subscriptions s ON s.tag_id = c.ancestor_id
        WHERE j.%s = $1
          AND s.principal_id = $2
          AND (c.depth = 0 OR s.cascade = TRUE)
        ORDER BY c.depth ASC
        LIMIT 1
    `, joinTable, sourceCol)

	var urgency string
	var tagID int64
	if err := s.DB.QueryRow(ctx, q, sourceID, principal).Scan(&urgency, &tagID); err != nil {
		return "", nil
	}
	_ = reason // reason filtering now lives in notifprefs.Decide
	return urgency, &tagID
}

// WriteAndNotify resolves per-channel preferences for each recipient
// and dispatches across the three independent channels:
//   - INBOX channel on → INSERT a row into `notifications` (the durable
//     history).
//   - REALTIME channel on → emit `notif.<principal_id>` pg_notify in the
//     same transaction. When INBOX is also on the payload carries the
//     new `notification_id`; when INBOX is off the payload is transient
//     (no row exists) and carries the source-identifying fields directly.
//   - PUSH channel on (and urgency=high) → after commit, dispatch the
//     push via s.Push.Dispatch with the per-(reason × device) filter.
//
// Each recipient may have all three channels suppressed (force_mute or
// DND); in that case the recipient is skipped entirely. Designed to be
// invoked as a DBOS step.
func (s *Service) WriteAndNotify(ctx context.Context, sourceType string, sourceID int64, recipients []Recipient) error {
	if len(recipients) == 0 {
		return nil
	}
	now := time.Now()

	type pushPlan struct {
		recipient int64
		reason    string
		target    push.Target
	}
	var pushPlans []pushPlan

	err := s.runInTx(ctx, func(tx pgx.Tx) error {
		for _, r := range recipients {
			dec, err := s.decide(ctx, r.PrincipalID, r.Reason, sourceType, sourceID, now)
			if err != nil {
				return err
			}
			if dec.AllOff() {
				continue
			}

			var notifID int64
			if dec.Inbox {
				if err := tx.QueryRow(ctx, `
                    INSERT INTO notifications (recipient_id, reason, urgency, source_type, source_id, source_tag_id)
                    VALUES ($1, $2, $3, $4, $5, $6)
                    RETURNING id
                `, r.PrincipalID, r.Reason, r.Urgency, sourceType, sourceID, r.SourceTagID).Scan(&notifID); err != nil {
					return fmt.Errorf("insert notification: %w", err)
				}
			}

			if dec.Realtime {
				payload := buildRealtimePayload(notifID, r, sourceType, sourceID)
				topic := "notif." + ids.FormatID(r.PrincipalID)
				notifySQL, args := realtime.NotifySQL(topic, payload)
				if _, err := tx.Exec(ctx, notifySQL, args...); err != nil {
					return fmt.Errorf("pg_notify: %w", err)
				}
			}

			if dec.Push && r.Urgency == UrgencyHigh {
				pushPlans = append(pushPlans, pushPlan{
					recipient: r.PrincipalID,
					reason:    r.Reason,
					target: push.Target{
						RecipientID:    r.PrincipalID,
						NotificationID: notifID, // 0 when INBOX off → transient payload
						SourceType:     sourceType,
						SourceID:       sourceID,
						SourceTagID:    r.SourceTagID,
					},
				})
			}
		}
		return nil
	})
	if err != nil {
		return err
	}
	// Push dispatch happens after commit so we never push a row that
	// rolled back. Best-effort — failures don't fail the worker.
	if s.Push != nil && len(pushPlans) > 0 {
		title, body := pushSummary(sourceType, sourceID)
		for _, p := range pushPlans {
			_ = s.Push.Dispatch(ctx, p.target, p.reason, title, body)
		}
	}
	return nil
}

// decide consults the prefs service if wired; otherwise returns
// "everything on" so existing tests + dev deployments without prefs
// configured keep working.
func (s *Service) decide(ctx context.Context, principal int64, reason, sourceType string, sourceID int64, at time.Time) (notifprefs.ChannelDecision, error) {
	if s.Prefs == nil {
		return notifprefs.ChannelDecision{Inbox: true, Realtime: true, Push: true}, nil
	}
	return s.Prefs.Decide(ctx, principal, reason, sourceType, sourceID, at)
}

// buildRealtimePayload returns the JSON for the pg_notify body. When a
// notifications row was written, the payload carries `notification_id`
// and the client can resolve full content via the inbox query. When no
// row exists (INBOX off, REALTIME on), the payload is transient — it
// includes a `transient: true` discriminator and the source-identifying
// fields so the client can render a toast directly.
func buildRealtimePayload(notifID int64, r Recipient, sourceType string, sourceID int64) []byte {
	if notifID != 0 {
		bs, _ := json.Marshal(map[string]any{
			"notification_id": ids.FormatID(notifID),
			"reason":          r.Reason,
			"urgency":         r.Urgency,
			"source_type":     sourceType,
			"source_id":       ids.FormatID(sourceID),
		})
		return bs
	}
	bs, _ := json.Marshal(map[string]any{
		"transient":   true,
		"reason":      r.Reason,
		"urgency":     r.Urgency,
		"source_type": sourceType,
		"source_id":   ids.FormatID(sourceID),
	})
	return bs
}

// pushSummary returns a generic title/body. v2 will pull the actual
// content (post title, message body) but that requires a perm-checked
// fetch — for v1, a generic summary is enough so the device can show
// "Pulse" with a "View" affordance.
func pushSummary(sourceType string, _ int64) (string, string) {
	switch sourceType {
	case "task":
		return "Pulse", "You have a new task update"
	case "post":
		return "Pulse", "New post in a tag you follow"
	case "comment":
		return "Pulse", "New comment on a thread you follow"
	case "message":
		return "Pulse", "New message"
	}
	return "Pulse", "New activity"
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
