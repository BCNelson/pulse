// Package notifprefs owns the per-principal notification preference layer
// that the fan-out worker consults to decide which of the three channels
// (INBOX = write a row, REALTIME = pg_notify, PUSH = mobile dispatch)
// should fire for a given (recipient, reason, source-tag) triple.
//
// The model is tag-tree-native: a principal has a global default row in
// notification_prefs, and any number of per-tag overrides stored on
// subscriptions rows. Resolution walks the source tags' ancestor chains
// via tag_closure (closest-ancestor-wins per dimension), unions across
// multi-tagged sources via most-permissive, and hard-suppresses if any
// resolved verdict has force_mute=true. Do Not Disturb (quiet hours OR
// active snooze) silences realtime + push unless a source tag has
// bypass_dnd=true. Each channel is independent — INBOX off + REALTIME on
// is a transient in-app toast with no durable record.
package notifprefs

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Channel identifies one of the three delivery surfaces.
type Channel string

const (
	ChannelInbox    Channel = "inbox"
	ChannelRealtime Channel = "realtime"
	ChannelPush     Channel = "push"
	// ChannelEmail is reserved for Phase 4. Writes are rejected at the
	// resolver/mutation layer; the resolver treats it as off.
	ChannelEmail Channel = "email"
)

// AllChannels is the list of channels the matrix covers. Email is
// included so callers can render a stub UI, but writes are rejected.
var AllChannels = []Channel{ChannelInbox, ChannelRealtime, ChannelPush, ChannelEmail}

// Reason matches notifications.reason / NotificationReason values used
// throughout the notification package.
const (
	ReasonAssignment      = "assignment"
	ReasonMention         = "mention"
	ReasonWatcher         = "watcher"
	ReasonTagSubscription = "tag_subscription"
	ReasonDM              = "dm"
)

// AllReasons is the closed set of reasons the matrix covers.
var AllReasons = []string{
	ReasonAssignment, ReasonMention, ReasonWatcher, ReasonTagSubscription, ReasonDM,
}

// ChannelDecision is the resolver's per-(recipient, reason) verdict.
// Each bool is independent.
type ChannelDecision struct {
	Inbox    bool
	Realtime bool
	Push     bool
}

// AllOff returns true when none of the three channels should fire. The
// caller can skip the recipient entirely.
func (d ChannelDecision) AllOff() bool { return !d.Inbox && !d.Realtime && !d.Push }

// QuietHours encodes the user's optional recurring quiet-hours window.
// All three fields are non-nil together or all nil together (DB CHECK).
type QuietHours struct {
	StartMinute int
	EndMinute   int
	Timezone    string // IANA name, e.g. "America/Los_Angeles"
}

// Prefs is the global notification preference row for a principal.
// Channels is a sparse map: missing keys mean "no opinion" → defer to
// defaults (currently: all channels on).
type Prefs struct {
	PrincipalID  int64
	Channels     ChannelMatrix
	QuietHours   *QuietHours
	SnoozedUntil *time.Time
	UpdatedAt    time.Time
}

// TagPrefs is the per-tag override stored on a subscriptions row. Like
// Prefs, the channel matrix is sparse; missing dimensions defer to the
// next layer (closest ancestor, then global, then defaults).
type TagPrefs struct {
	PrincipalID int64
	TagID       int64
	Cascade     bool
	ForceMute   bool
	BypassDND   bool
	Channels    ChannelMatrix
}

// ChannelMatrix is a sparse 2D bool grid: channels[channel][reason] →
// bool. A missing top-level key (channel absent) or inner key (reason
// absent) both mean "no opinion."
type ChannelMatrix map[Channel]map[string]bool

// Get returns the cell value and an "explicit" bool. When explicit is
// false the caller should fall through to the next preference layer.
func (m ChannelMatrix) Get(c Channel, reason string) (value bool, explicit bool) {
	if m == nil {
		return false, false
	}
	row, ok := m[c]
	if !ok {
		return false, false
	}
	v, ok := row[reason]
	if !ok {
		return false, false
	}
	return v, true
}

// merge applies patch on top of m, returning a new matrix. Keys present
// in patch overwrite m's; everything else is preserved. Used by Set*.
func (m ChannelMatrix) merge(patch ChannelMatrix) ChannelMatrix {
	out := make(ChannelMatrix, len(m)+len(patch))
	for c, row := range m {
		copyRow := make(map[string]bool, len(row))
		for k, v := range row {
			copyRow[k] = v
		}
		out[c] = copyRow
	}
	for c, row := range patch {
		if out[c] == nil {
			out[c] = map[string]bool{}
		}
		for reason, v := range row {
			out[c][reason] = v
		}
	}
	return out
}

// Service is the public surface.
type Service struct {
	DB *pgxpool.Pool
}

// ErrEmailWriteRejected is returned when a caller tries to write to the
// email channel before Phase 4 wires it up.
var ErrEmailWriteRejected = errors.New("notifprefs: email channel writes are not yet supported")

// Get returns the principal's global prefs, synthesizing defaults if no
// row exists. The returned struct's PrincipalID is always set.
func (s *Service) Get(ctx context.Context, principal int64) (*Prefs, error) {
	row := s.DB.QueryRow(ctx, `
        SELECT channels, quiet_hours_start_min, quiet_hours_end_min, quiet_hours_tz,
               snoozed_until, updated_at
        FROM notification_prefs
        WHERE principal_id = $1
    `, principal)
	var (
		channelsJSON []byte
		startMin     *int
		endMin       *int
		tz           *string
		snoozed      *time.Time
		updatedAt    time.Time
	)
	if err := row.Scan(&channelsJSON, &startMin, &endMin, &tz, &snoozed, &updatedAt); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return &Prefs{PrincipalID: principal, Channels: ChannelMatrix{}}, nil
		}
		return nil, fmt.Errorf("notifprefs.Get: %w", err)
	}
	channels, err := decodeMatrix(channelsJSON)
	if err != nil {
		return nil, err
	}
	p := &Prefs{
		PrincipalID:  principal,
		Channels:     channels,
		SnoozedUntil: snoozed,
		UpdatedAt:    updatedAt,
	}
	if startMin != nil && endMin != nil && tz != nil {
		p.QuietHours = &QuietHours{StartMinute: *startMin, EndMinute: *endMin, Timezone: *tz}
	}
	return p, nil
}

// PrefsPatch is the sparse update payload for Set. Nil pointers mean "do
// not touch this dimension"; ClearQuietHours/ClearSnooze explicitly null
// them out (since a nil pointer can't differentiate "no update" from
// "set to null").
type PrefsPatch struct {
	Channels        ChannelMatrix
	QuietHours      *QuietHours
	ClearQuietHours bool
	SnoozedUntil    *time.Time
	ClearSnooze     bool
}

// Set applies patch to the principal's prefs row using SELECT … FOR
// UPDATE so concurrent writes from multiple devices serialize cleanly.
// Returns the resulting state.
func (s *Service) Set(ctx context.Context, principal int64, patch PrefsPatch) (*Prefs, error) {
	if err := validateMatrixForWrite(patch.Channels); err != nil {
		return nil, err
	}
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return nil, fmt.Errorf("notifprefs.Set: begin: %w", err)
	}
	defer func() { _ = tx.Rollback(ctx) }()

	var (
		channelsJSON []byte
		startMin     *int
		endMin       *int
		tz           *string
		snoozed      *time.Time
	)
	err = tx.QueryRow(ctx, `
        SELECT channels, quiet_hours_start_min, quiet_hours_end_min, quiet_hours_tz, snoozed_until
        FROM notification_prefs
        WHERE principal_id = $1
        FOR UPDATE
    `, principal).Scan(&channelsJSON, &startMin, &endMin, &tz, &snoozed)
	exists := !errors.Is(err, pgx.ErrNoRows)
	if err != nil && !errors.Is(err, pgx.ErrNoRows) {
		return nil, fmt.Errorf("notifprefs.Set: select: %w", err)
	}
	current := ChannelMatrix{}
	if exists {
		current, err = decodeMatrix(channelsJSON)
		if err != nil {
			return nil, err
		}
	}
	merged := current.merge(patch.Channels)
	mergedJSON, err := encodeMatrix(merged)
	if err != nil {
		return nil, err
	}

	if patch.ClearQuietHours {
		startMin, endMin, tz = nil, nil, nil
	} else if patch.QuietHours != nil {
		s, e := patch.QuietHours.StartMinute, patch.QuietHours.EndMinute
		t := patch.QuietHours.Timezone
		startMin, endMin, tz = &s, &e, &t
	}
	if patch.ClearSnooze {
		snoozed = nil
	} else if patch.SnoozedUntil != nil {
		snoozed = patch.SnoozedUntil
	}

	if exists {
		if _, err := tx.Exec(ctx, `
            UPDATE notification_prefs
               SET channels = $1::jsonb,
                   quiet_hours_start_min = $2,
                   quiet_hours_end_min = $3,
                   quiet_hours_tz = $4,
                   snoozed_until = $5,
                   updated_at = now()
             WHERE principal_id = $6
        `, mergedJSON, startMin, endMin, tz, snoozed, principal); err != nil {
			return nil, fmt.Errorf("notifprefs.Set: update: %w", err)
		}
	} else {
		if _, err := tx.Exec(ctx, `
            INSERT INTO notification_prefs
                (principal_id, channels, quiet_hours_start_min, quiet_hours_end_min, quiet_hours_tz, snoozed_until)
            VALUES ($1, $2::jsonb, $3, $4, $5, $6)
        `, principal, mergedJSON, startMin, endMin, tz, snoozed); err != nil {
			return nil, fmt.Errorf("notifprefs.Set: insert: %w", err)
		}
	}
	if err := tx.Commit(ctx); err != nil {
		return nil, fmt.Errorf("notifprefs.Set: commit: %w", err)
	}
	return s.Get(ctx, principal)
}

// GetTagOverride returns the per-tag pref row or nil if absent.
func (s *Service) GetTagOverride(ctx context.Context, principal, tagID int64) (*TagPrefs, error) {
	var (
		cascade, forceMute, bypassDND bool
		channelsJSON                  []byte
	)
	err := s.DB.QueryRow(ctx, `
        SELECT cascade, force_mute, bypass_dnd, channels
        FROM subscriptions
        WHERE principal_id = $1 AND tag_id = $2
    `, principal, tagID).Scan(&cascade, &forceMute, &bypassDND, &channelsJSON)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, nil
	}
	if err != nil {
		return nil, fmt.Errorf("notifprefs.GetTagOverride: %w", err)
	}
	channels, err := decodeMatrix(channelsJSON)
	if err != nil {
		return nil, err
	}
	return &TagPrefs{
		PrincipalID: principal,
		TagID:       tagID,
		Cascade:     cascade,
		ForceMute:   forceMute,
		BypassDND:   bypassDND,
		Channels:    channels,
	}, nil
}

// TagPatch is the sparse update payload for SetTagOverride.
type TagPatch struct {
	Channels  ChannelMatrix // sparse merge over existing
	Cascade   *bool         // nil = no change
	ForceMute *bool
	BypassDND *bool
}

// SetTagOverride writes a per-tag override using SELECT … FOR UPDATE.
// Creates the subscriptions row if absent (with sane defaults: cascade
// true, urgency normal).
func (s *Service) SetTagOverride(ctx context.Context, principal, tagID int64, patch TagPatch) (*TagPrefs, error) {
	if err := validateMatrixForWrite(patch.Channels); err != nil {
		return nil, err
	}
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return nil, fmt.Errorf("notifprefs.SetTagOverride: begin: %w", err)
	}
	defer func() { _ = tx.Rollback(ctx) }()

	var (
		cascade, forceMute, bypassDND bool
		channelsJSON                  []byte
	)
	err = tx.QueryRow(ctx, `
        SELECT cascade, force_mute, bypass_dnd, channels
        FROM subscriptions
        WHERE principal_id = $1 AND tag_id = $2
        FOR UPDATE
    `, principal, tagID).Scan(&cascade, &forceMute, &bypassDND, &channelsJSON)
	exists := !errors.Is(err, pgx.ErrNoRows)
	if err != nil && !errors.Is(err, pgx.ErrNoRows) {
		return nil, fmt.Errorf("notifprefs.SetTagOverride: select: %w", err)
	}
	current := ChannelMatrix{}
	if exists {
		current, err = decodeMatrix(channelsJSON)
		if err != nil {
			return nil, err
		}
	} else {
		cascade = true
	}
	if patch.Cascade != nil {
		cascade = *patch.Cascade
	}
	if patch.ForceMute != nil {
		forceMute = *patch.ForceMute
	}
	if patch.BypassDND != nil {
		bypassDND = *patch.BypassDND
	}
	merged := current.merge(patch.Channels)
	mergedJSON, err := encodeMatrix(merged)
	if err != nil {
		return nil, err
	}
	if exists {
		if _, err := tx.Exec(ctx, `
            UPDATE subscriptions
               SET cascade = $1, force_mute = $2, bypass_dnd = $3, channels = $4::jsonb
             WHERE principal_id = $5 AND tag_id = $6
        `, cascade, forceMute, bypassDND, mergedJSON, principal, tagID); err != nil {
			return nil, fmt.Errorf("notifprefs.SetTagOverride: update: %w", err)
		}
	} else {
		if _, err := tx.Exec(ctx, `
            INSERT INTO subscriptions
                (principal_id, tag_id, cascade, urgency, channels, force_mute, bypass_dnd)
            VALUES ($1, $2, $3, 'normal', $4::jsonb, $5, $6)
        `, principal, tagID, cascade, mergedJSON, forceMute, bypassDND); err != nil {
			return nil, fmt.Errorf("notifprefs.SetTagOverride: insert: %w", err)
		}
	}
	if err := tx.Commit(ctx); err != nil {
		return nil, fmt.Errorf("notifprefs.SetTagOverride: commit: %w", err)
	}
	return s.GetTagOverride(ctx, principal, tagID)
}

// ClearTagOverride deletes the subscriptions row entirely so the
// principal's prefs at that tag fall back to ancestors / global defaults.
func (s *Service) ClearTagOverride(ctx context.Context, principal, tagID int64) error {
	_, err := s.DB.Exec(ctx,
		`DELETE FROM subscriptions WHERE principal_id = $1 AND tag_id = $2`,
		principal, tagID)
	if err != nil {
		return fmt.Errorf("notifprefs.ClearTagOverride: %w", err)
	}
	return nil
}

// validateMatrixForWrite rejects email channel writes (reserved for
// Phase 4) and unknown reasons / channels.
func validateMatrixForWrite(m ChannelMatrix) error {
	for c, row := range m {
		switch c {
		case ChannelInbox, ChannelRealtime, ChannelPush:
		case ChannelEmail:
			return ErrEmailWriteRejected
		default:
			return fmt.Errorf("notifprefs: unknown channel %q", c)
		}
		for reason := range row {
			if !validReason(reason) {
				return fmt.Errorf("notifprefs: unknown reason %q", reason)
			}
		}
	}
	return nil
}

func validReason(r string) bool {
	for _, ok := range AllReasons {
		if r == ok {
			return true
		}
	}
	return false
}

// decodeMatrix is tolerant of NULL/empty JSONB. Empty matrix = no opinions.
func decodeMatrix(b []byte) (ChannelMatrix, error) {
	if len(b) == 0 {
		return ChannelMatrix{}, nil
	}
	// pgx returns the JSONB as bytes. Use json.Unmarshal directly.
	raw := map[string]map[string]bool{}
	if err := json.Unmarshal(b, &raw); err != nil {
		return nil, fmt.Errorf("notifprefs: decode channels: %w", err)
	}
	out := make(ChannelMatrix, len(raw))
	for c, row := range raw {
		copyRow := make(map[string]bool, len(row))
		for k, v := range row {
			copyRow[k] = v
		}
		out[Channel(c)] = copyRow
	}
	return out, nil
}

func encodeMatrix(m ChannelMatrix) ([]byte, error) {
	out := make(map[string]map[string]bool, len(m))
	for c, row := range m {
		if len(row) == 0 {
			continue
		}
		copyRow := make(map[string]bool, len(row))
		for k, v := range row {
			copyRow[k] = v
		}
		out[string(c)] = copyRow
	}
	return json.Marshal(out)
}
