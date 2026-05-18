package graphql

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"time"

	"github.com/bcnelson/pulse/services/api/internal/graphql/model"
	"github.com/bcnelson/pulse/services/api/internal/notifprefs"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// channelDefaultsOn returns a ChannelPrefs with every field true. Used
// for cells where the JSONB key is absent.
func channelDefaultsOn() *model.ChannelPrefs {
	return &model.ChannelPrefs{Inbox: true, Realtime: true, Push: true, Email: true}
}

// modelChannelPrefs resolves a (channel × reason) verdict against a
// notifprefs.ChannelMatrix and returns the GQL ChannelPrefs.
func modelChannelPrefs(m notifprefs.ChannelMatrix, reason string) *model.ChannelPrefs {
	out := channelDefaultsOn()
	if v, ok := m.Get(notifprefs.ChannelInbox, reason); ok {
		out.Inbox = v
	}
	if v, ok := m.Get(notifprefs.ChannelRealtime, reason); ok {
		out.Realtime = v
	}
	if v, ok := m.Get(notifprefs.ChannelPush, reason); ok {
		out.Push = v
	}
	if v, ok := m.Get(notifprefs.ChannelEmail, reason); ok {
		out.Email = v
	}
	return out
}

func modelMatrix(m notifprefs.ChannelMatrix) *model.ReasonChannelMatrix {
	return &model.ReasonChannelMatrix{
		Assignment:      modelChannelPrefs(m, notifprefs.ReasonAssignment),
		Mention:         modelChannelPrefs(m, notifprefs.ReasonMention),
		Watcher:         modelChannelPrefs(m, notifprefs.ReasonWatcher),
		TagSubscription: modelChannelPrefs(m, notifprefs.ReasonTagSubscription),
		Dm:              modelChannelPrefs(m, notifprefs.ReasonDM),
	}
}

func modelPrefs(p *notifprefs.Prefs) *model.NotificationPreferences {
	out := &model.NotificationPreferences{Reasons: modelMatrix(p.Channels)}
	if p.QuietHours != nil {
		out.QuietHours = &model.QuietHours{
			StartMinuteOfDay: p.QuietHours.StartMinute,
			EndMinuteOfDay:   p.QuietHours.EndMinute,
			Timezone:         p.QuietHours.Timezone,
			Mode:             model.QuietHoursModeSuppress, // DEFER is Phase 1.5
		}
	}
	if p.SnoozedUntil != nil {
		t := *p.SnoozedUntil
		out.SnoozedUntil = &t
	}
	return out
}

// matrixFromInput merges the sparse input matrix into the existing one.
// Only fields explicitly set on the input overwrite existing cells.
func matrixFromInput(in *model.ReasonChannelMatrixInput) notifprefs.ChannelMatrix {
	out := notifprefs.ChannelMatrix{}
	if in == nil {
		return out
	}
	apply := func(reason string, c *model.ChannelPrefsInput) {
		if c == nil {
			return
		}
		setCell := func(ch notifprefs.Channel, v *bool) {
			if v == nil {
				return
			}
			if out[ch] == nil {
				out[ch] = map[string]bool{}
			}
			out[ch][reason] = *v
		}
		setCell(notifprefs.ChannelInbox, c.Inbox)
		setCell(notifprefs.ChannelRealtime, c.Realtime)
		setCell(notifprefs.ChannelPush, c.Push)
		setCell(notifprefs.ChannelEmail, c.Email)
	}
	apply(notifprefs.ReasonAssignment, in.Assignment)
	apply(notifprefs.ReasonMention, in.Mention)
	apply(notifprefs.ReasonWatcher, in.Watcher)
	apply(notifprefs.ReasonTagSubscription, in.TagSubscription)
	apply(notifprefs.ReasonDM, in.Dm)
	return out
}

// modelTagOverride converts a notifprefs.TagPrefs (which carries only
// the principal/tag/channel data) plus the tag's full row into the GQL
// type. The caller passes a *model.Tag built via toModelTag.
func modelTagOverride(tagModel *model.Tag, tp *notifprefs.TagPrefs) *model.TagNotificationOverride {
	return &model.TagNotificationOverride{
		Tag:       tagModel,
		Reasons:   modelMatrix(tp.Channels),
		Cascade:   tp.Cascade,
		ForceMute: tp.ForceMute,
		BypassDnd: tp.BypassDND,
	}
}

// modelDevice converts a deviceRow from device_tokens to the GQL Device.
type deviceRow struct {
	ID             int64
	DisplayName    *string
	Platform       string
	RegisteredAt   time.Time
	LastSeenAt     time.Time
	PushEnabled    bool
	PushFilterJSON []byte
}

func modelDevice(r deviceRow, currentToken string, currentTokenMatches bool) *model.Device {
	d := &model.Device{
		ID:              ids.FormatID(r.ID),
		DisplayName:     r.DisplayName,
		Platform:        mapDevicePlatformDBToGQL(r.Platform),
		RegisteredAt:    r.RegisteredAt,
		LastSeenAt:      r.LastSeenAt,
		PushEnabled:     r.PushEnabled,
		PushFilter:      pushFilterFromJSON(r.PushFilterJSON),
		IsCurrentDevice: currentTokenMatches,
	}
	_ = currentToken // present for future use; we already accept the match bool
	return d
}

func mapDevicePlatformDBToGQL(p string) model.DevicePlatform {
	switch p {
	case "ios":
		return model.DevicePlatformIos
	case "android":
		return model.DevicePlatformAndroid
	case "web":
		return model.DevicePlatformWeb
	}
	return ""
}

// pushFilterFromJSON decodes the per-device JSONB filter, defaulting
// every reason to true when absent.
func pushFilterFromJSON(bs []byte) *model.ReasonPushFilter {
	out := &model.ReasonPushFilter{
		Assignment: true, Mention: true, Watcher: true, TagSubscription: true, Dm: true,
	}
	if len(bs) == 0 {
		return out
	}
	m := map[string]bool{}
	if err := json.Unmarshal(bs, &m); err != nil {
		return out
	}
	if v, ok := m[notifprefs.ReasonAssignment]; ok {
		out.Assignment = v
	}
	if v, ok := m[notifprefs.ReasonMention]; ok {
		out.Mention = v
	}
	if v, ok := m[notifprefs.ReasonWatcher]; ok {
		out.Watcher = v
	}
	if v, ok := m[notifprefs.ReasonTagSubscription]; ok {
		out.TagSubscription = v
	}
	if v, ok := m[notifprefs.ReasonDM]; ok {
		out.Dm = v
	}
	return out
}

// pushFilterMergeJSON returns a JSONB blob with the input's keys merged
// over an existing filter. Missing input keys leave the existing values
// untouched.
func pushFilterMergeJSON(existing []byte, in *model.ReasonPushFilterInput) ([]byte, error) {
	current := map[string]bool{}
	if len(existing) > 0 {
		if err := json.Unmarshal(existing, &current); err != nil {
			current = map[string]bool{}
		}
	}
	if in.Assignment != nil {
		current[notifprefs.ReasonAssignment] = *in.Assignment
	}
	if in.Mention != nil {
		current[notifprefs.ReasonMention] = *in.Mention
	}
	if in.Watcher != nil {
		current[notifprefs.ReasonWatcher] = *in.Watcher
	}
	if in.TagSubscription != nil {
		current[notifprefs.ReasonTagSubscription] = *in.TagSubscription
	}
	if in.Dm != nil {
		current[notifprefs.ReasonDM] = *in.Dm
	}
	return json.Marshal(current)
}

// parseDeviceID parses a typed device ID from the wire format.
func parseDeviceID(s string) (int64, error) {
	n, k, err := ids.ParseAny(s)
	if err != nil {
		return 0, fmt.Errorf("device id: %w", err)
	}
	if k != ids.KindDevice {
		return 0, errors.New("device id: wrong kind")
	}
	return n, nil
}

// requireUser is a thin wrapper that turns the missing-identity error
// into a clearer message for the prefs/devices resolvers.
func requireUser(ctx context.Context) (int64, error) {
	id, err := requireIdentity(ctx)
	if err != nil {
		return 0, err
	}
	return id.EffectiveID, nil
}

// loadDeviceForUser fetches a single device row for the principal,
// returning the *model.Device shape. Used after rename/setPrefs to
// return the post-write state.
func (r *Resolver) loadDeviceForUser(ctx context.Context, principal, deviceID int64) (*model.Device, error) {
	var dr deviceRow
	if err := r.DB.QueryRow(ctx, `
        SELECT id, display_name, platform, registered_at, last_seen_at,
               push_enabled, push_filter
        FROM device_tokens WHERE id = $1 AND principal_id = $2
    `, deviceID, principal).Scan(&dr.ID, &dr.DisplayName, &dr.Platform, &dr.RegisteredAt,
		&dr.LastSeenAt, &dr.PushEnabled, &dr.PushFilterJSON); err != nil {
		return nil, fmt.Errorf("load device: %w", err)
	}
	return modelDevice(dr, "", false), nil
}
