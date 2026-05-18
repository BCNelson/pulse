package notifprefs

import (
	"context"
	"errors"
	"fmt"
	"time"

	"github.com/jackc/pgx/v5"
)

// Decide resolves the channel matrix for one (recipient, reason,
// source) triple at a specific instant. The returned ChannelDecision
// gates the row write (Inbox), the pg_notify (Realtime), and the push
// dispatch (Push) independently.
//
// Resolution order:
//  1. Collect the source-tag set: for posts/tasks it's their *_tags
//     rows; for comments it's the parent post's tags; for messages it's
//     the chat_room's tags.
//  2. For each source tag, walk ancestors via tag_closure (filtered by
//     depth=0 OR cascade=true). Pick the closest ancestor that defines
//     each channel cell / force_mute / bypass_dnd.
//  3. Union per-source-tag verdicts via most-permissive (OR per cell).
//     If any verdict has force_mute=true, all channels go off.
//  4. Fall back to global defaults for cells nothing voted on (missing
//     in JSONB at every layer): all channels default ON.
//  5. Compute DND state (inQuietHours(at) OR at < snoozed_until). If
//     active and no source-tag verdict has bypass_dnd=true, force
//     Realtime + Push off.
//
// Each channel decision is independent in the output — INBOX off does
// not force REALTIME/PUSH off. The caller wires up transient realtime
// and push payloads for the INBOX-off case.
func (s *Service) Decide(ctx context.Context, principal int64, reason, sourceType string, sourceID int64, at time.Time) (ChannelDecision, error) {
	// Resolve the source object to its parent tag-join table and source id.
	joinTable, sourceCol, resolvedID, err := s.resolveTagSource(ctx, sourceType, sourceID)
	if err != nil {
		return ChannelDecision{}, err
	}

	rows, err := s.fetchSubscriptionWalk(ctx, principal, joinTable, sourceCol, resolvedID)
	if err != nil {
		return ChannelDecision{}, err
	}

	verdict, anyBypass, anyForceMute := combineSourceTagVerdicts(rows, reason)

	// Pull global defaults; missing/empty Prefs row → all ON.
	global, err := s.Get(ctx, principal)
	if err != nil {
		return ChannelDecision{}, err
	}

	dec := ChannelDecision{
		Inbox:    resolveCell(verdict.Inbox, global.Channels, ChannelInbox, reason),
		Realtime: resolveCell(verdict.Realtime, global.Channels, ChannelRealtime, reason),
		Push:     resolveCell(verdict.Push, global.Channels, ChannelPush, reason),
	}

	if anyForceMute {
		return ChannelDecision{}, nil
	}

	if isDNDActive(global, at) && !anyBypass {
		dec.Realtime = false
		dec.Push = false
	}

	return dec, nil
}

// subscriptionWalkRow is a single (source-tag, ancestor) join result.
type subscriptionWalkRow struct {
	SourceTagID   int64
	AncestorTagID int64
	Depth         int
	Channels      ChannelMatrix
	ForceMute     bool
	BypassDND     bool
}

// optBool tracks "explicitly set" vs "no opinion" across resolution layers.
type optBool struct {
	value    bool
	explicit bool
}

// combinedVerdict is the cross-tag union per channel cell for one reason.
type combinedVerdict struct {
	Inbox, Realtime, Push optBool
}

// combineSourceTagVerdicts groups the walk rows by source_tag_id, picks
// the closest-ancestor row per dimension within each group, then ORs
// across groups. Also reports whether any group's resolved verdict has
// bypass_dnd=true and force_mute=true.
func combineSourceTagVerdicts(rows []subscriptionWalkRow, reason string) (combinedVerdict, bool, bool) {
	groups := map[int64][]subscriptionWalkRow{}
	for _, r := range rows {
		groups[r.SourceTagID] = append(groups[r.SourceTagID], r)
	}
	combined := combinedVerdict{}
	anyBypass, anyForceMute := false, false
	for _, group := range groups {
		// Sort by depth ascending so the closest ancestor comes first.
		// (We don't import sort here; the walk query already orders by depth.)
		var inbox, realtime, push optBool
		var force, bypass optBool
		for _, r := range group {
			if !inbox.explicit {
				if v, ok := r.Channels.Get(ChannelInbox, reason); ok {
					inbox = optBool{value: v, explicit: true}
				}
			}
			if !realtime.explicit {
				if v, ok := r.Channels.Get(ChannelRealtime, reason); ok {
					realtime = optBool{value: v, explicit: true}
				}
			}
			if !push.explicit {
				if v, ok := r.Channels.Get(ChannelPush, reason); ok {
					push = optBool{value: v, explicit: true}
				}
			}
			// force_mute and bypass_dnd are columns, not JSONB cells —
			// they are always "explicit" on a row that exists. Closest
			// ancestor still wins.
			if !force.explicit {
				force = optBool{value: r.ForceMute, explicit: true}
			}
			if !bypass.explicit {
				bypass = optBool{value: r.BypassDND, explicit: true}
			}
		}
		if force.value {
			anyForceMute = true
		}
		if bypass.value {
			anyBypass = true
		}
		combined.Inbox = orVerdict(combined.Inbox, inbox)
		combined.Realtime = orVerdict(combined.Realtime, realtime)
		combined.Push = orVerdict(combined.Push, push)
	}
	return combined, anyBypass, anyForceMute
}

// orVerdict implements most-permissive across source-tag groups. If any
// group voted explicit-true, the result is explicit-true. If all groups
// voted explicit-false (or only false-voters exist), result is explicit-
// false. If no group voted, result stays unset → caller falls through.
func orVerdict(acc, next optBool) optBool {
	if !next.explicit {
		return acc
	}
	if !acc.explicit {
		return next
	}
	return optBool{value: acc.value || next.value, explicit: true}
}

// resolveCell takes the per-tag verdict, falls back to global, then to
// the default (true).
func resolveCell(perTag optBool, global ChannelMatrix, c Channel, reason string) bool {
	if perTag.explicit {
		return perTag.value
	}
	if v, ok := global.Get(c, reason); ok {
		return v
	}
	return true // default: channel on
}

// resolveTagSource maps the polymorphic (sourceType, sourceID) to the
// concrete (tag join table, source column, source id) used by the
// closure-walk query. Returns an error for unknown sources.
func (s *Service) resolveTagSource(ctx context.Context, sourceType string, sourceID int64) (joinTable, sourceCol string, resolvedID int64, err error) {
	switch sourceType {
	case "post":
		return "post_tags", "post_id", sourceID, nil
	case "task":
		return "task_tags", "task_id", sourceID, nil
	case "comment":
		var postID int64
		if err := s.DB.QueryRow(ctx,
			`SELECT post_id FROM comments WHERE id = $1`, sourceID).Scan(&postID); err != nil {
			if errors.Is(err, pgx.ErrNoRows) {
				return "", "", 0, fmt.Errorf("notifprefs: comment %d not found", sourceID)
			}
			return "", "", 0, fmt.Errorf("notifprefs: lookup comment parent: %w", err)
		}
		return "post_tags", "post_id", postID, nil
	case "message":
		var roomID int64
		if err := s.DB.QueryRow(ctx,
			`SELECT chat_room_id FROM messages WHERE id = $1`, sourceID).Scan(&roomID); err != nil {
			if errors.Is(err, pgx.ErrNoRows) {
				return "", "", 0, fmt.Errorf("notifprefs: message %d not found", sourceID)
			}
			return "", "", 0, fmt.Errorf("notifprefs: lookup message room: %w", err)
		}
		return "chat_room_tags", "chat_room_id", roomID, nil
	default:
		return "", "", 0, fmt.Errorf("notifprefs: unknown source_type %q", sourceType)
	}
}

// fetchSubscriptionWalk runs the join post_tags/task_tags/chat_room_tags
// → tag_closure → subscriptions, filtering by (depth=0 OR cascade=true).
// Returns one row per (source_tag, ancestor) match.
//
// The table/column names are constants (chosen above); direct
// interpolation is intentional and safe.
func (s *Service) fetchSubscriptionWalk(ctx context.Context, principal int64, joinTable, sourceCol string, sourceID int64) ([]subscriptionWalkRow, error) {
	q := fmt.Sprintf(`
        SELECT j.tag_id, s.tag_id, c.depth, s.channels, s.force_mute, s.bypass_dnd
        FROM %s j
        JOIN tag_closure c ON c.descendant_id = j.tag_id
        JOIN subscriptions s ON s.tag_id = c.ancestor_id AND s.principal_id = $1
        WHERE j.%s = $2
          AND (c.depth = 0 OR s.cascade = TRUE)
        ORDER BY j.tag_id, c.depth ASC
    `, joinTable, sourceCol)
	rows, err := s.DB.Query(ctx, q, principal, sourceID)
	if err != nil {
		return nil, fmt.Errorf("notifprefs.fetchSubscriptionWalk: %w", err)
	}
	defer rows.Close()
	out := []subscriptionWalkRow{}
	for rows.Next() {
		var (
			r            subscriptionWalkRow
			channelsJSON []byte
		)
		if err := rows.Scan(&r.SourceTagID, &r.AncestorTagID, &r.Depth, &channelsJSON, &r.ForceMute, &r.BypassDND); err != nil {
			return nil, fmt.Errorf("notifprefs.fetchSubscriptionWalk: scan: %w", err)
		}
		matrix, err := decodeMatrix(channelsJSON)
		if err != nil {
			return nil, err
		}
		r.Channels = matrix
		out = append(out, r)
	}
	return out, rows.Err()
}

// isDNDActive returns true when the user is currently in their quiet
// hours window or has an active snooze.
func isDNDActive(p *Prefs, at time.Time) bool {
	if p.SnoozedUntil != nil && at.Before(*p.SnoozedUntil) {
		return true
	}
	if p.QuietHours == nil {
		return false
	}
	loc, err := time.LoadLocation(p.QuietHours.Timezone)
	if err != nil {
		// If the IANA name is bad we conservatively say DND is off.
		// (Better to over-notify than to silently swallow.)
		return false
	}
	local := at.In(loc)
	mod := local.Hour()*60 + local.Minute()
	s, e := p.QuietHours.StartMinute, p.QuietHours.EndMinute
	if s == e {
		return false // zero-width window
	}
	if s < e {
		// Same-day window: [s, e)
		return mod >= s && mod < e
	}
	// Wrap-around (e.g. 22:00 → 06:00): outside the gap [e, s) is in.
	return mod >= s || mod < e
}
