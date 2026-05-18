// Package push delivers high-urgency notifications to registered
// device tokens. v1 ships with a Provider interface and a logging stub
// — real APNs/FCM credentials are deployment configuration the
// operator wires in (Q35 in the architecture).
//
// The notification fan-out worker calls Service.Dispatch(target,
// reason, title, body) for any notification with urgency=high and
// decision.Push=true. The service looks up the recipient's device
// tokens, applies per-device filters, and hands each (token, platform,
// payload) to the configured provider.
//
// Each device row carries a master switch (push_enabled) and a
// per-reason JSONB filter (push_filter). The principal-level decision
// is the gate; per-device filtering is a narrower filter on top — it
// can suppress further but cannot re-enable a globally-off push.
package push

import (
	"context"
	"encoding/json"
	"fmt"
	"log/slog"

	"github.com/bcnelson/pulse/services/api/pkg/ids"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Provider sends a single push. Implementations: LogProvider (dev),
// APNsProvider / FCMProvider (production).
type Provider interface {
	Send(ctx context.Context, msg Message) error
}

// Message is what a provider needs to dispatch one push.
type Message struct {
	Token    string
	Platform string // 'ios', 'android', 'web'
	Title    string
	Body     string
	Data     map[string]string // arbitrary extras (e.g. deep-link target)
}

// Target identifies the recipient and the source the push points at.
// When NotificationID != 0, the deep-link target is the notification
// row (existing behavior). When 0, the push is "transient" — the row
// was never written because the user has INBOX off for this reason —
// and the deep-link points to the source content directly.
type Target struct {
	RecipientID    int64
	NotificationID int64 // 0 = transient
	SourceType     string
	SourceID       int64
	ActorID        int64
	SourceTagID    *int64
}

// LogProvider just logs each send. Use in dev / when no real provider
// is configured. Operators replace with a real Provider via the
// Service's constructor.
type LogProvider struct {
	Logger *slog.Logger
}

func (p *LogProvider) Send(ctx context.Context, msg Message) error {
	if p.Logger == nil {
		p.Logger = slog.Default()
	}
	p.Logger.Info("push.stub.send",
		"platform", msg.Platform,
		"token", maskToken(msg.Token),
		"title", msg.Title,
	)
	return nil
}

// Service owns device token registration and push dispatch.
type Service struct {
	DB       *pgxpool.Pool
	Provider Provider
	Logger   *slog.Logger
}

// Register inserts (or refreshes) a (principal, token) pair. Idempotent
// on the unique key — re-registering bumps last_seen_at so stale-token
// reapers can prune the long-tail. Per-device preferences (push_enabled,
// push_filter, display_name) keep their existing values on a refresh.
func (s *Service) Register(ctx context.Context, principal int64, token, platform string) error {
	if token == "" {
		return fmt.Errorf("push: token required")
	}
	if !validPlatform(platform) {
		return fmt.Errorf("push: invalid platform %q", platform)
	}
	_, err := s.DB.Exec(ctx, `
        INSERT INTO device_tokens (principal_id, token, platform)
        VALUES ($1, $2, $3)
        ON CONFLICT (principal_id, token) DO UPDATE
        SET platform = EXCLUDED.platform, last_seen_at = now()
    `, principal, token, platform)
	if err != nil {
		return fmt.Errorf("register device: %w", err)
	}
	return nil
}

// Unregister removes a token. Idempotent.
func (s *Service) Unregister(ctx context.Context, principal int64, token string) error {
	_, err := s.DB.Exec(ctx,
		`DELETE FROM device_tokens WHERE principal_id = $1 AND token = $2`,
		principal, token)
	return err
}

// Dispatch sends to every registered device token for the recipient,
// after applying the device's master switch and per-reason filter.
// Skipped silently when no provider is configured or no tokens exist.
// The caller is responsible for the principal-level push decision —
// Dispatch never re-checks it.
func (s *Service) Dispatch(ctx context.Context, target Target, reason, title, body string) error {
	if s.Provider == nil {
		return nil
	}
	if target.RecipientID == 0 {
		return fmt.Errorf("push: target.RecipientID required")
	}
	rows, err := s.DB.Query(ctx, `
        SELECT token, platform, push_enabled, push_filter
        FROM device_tokens WHERE principal_id = $1
    `, target.RecipientID)
	if err != nil {
		return fmt.Errorf("load tokens: %w", err)
	}
	defer rows.Close()
	for rows.Next() {
		var (
			token, platform string
			pushEnabled     bool
			pushFilterJSON  []byte
		)
		if err := rows.Scan(&token, &platform, &pushEnabled, &pushFilterJSON); err != nil {
			return err
		}
		if !pushEnabled {
			continue
		}
		if !allowsReason(pushFilterJSON, reason) {
			continue
		}
		msg := Message{
			Token: token, Platform: platform,
			Title: title, Body: body,
			Data: pushData(target),
		}
		if err := s.Provider.Send(ctx, msg); err != nil {
			if s.Logger != nil {
				s.Logger.Warn("push.send.failed", "err", err, "platform", platform)
			}
			// Don't bail the loop on one provider error — best-effort
			// per device. The worker that drove us is fire-and-forget.
		}
	}
	return rows.Err()
}

// allowsReason returns true unless the device's push_filter explicitly
// says false for this reason. A missing key (or empty JSONB) means "no
// opinion" → allow.
func allowsReason(pushFilterJSON []byte, reason string) bool {
	if len(pushFilterJSON) == 0 {
		return true
	}
	m := map[string]bool{}
	if err := json.Unmarshal(pushFilterJSON, &m); err != nil {
		// Malformed JSONB shouldn't blackhole pushes; allow.
		return true
	}
	v, ok := m[reason]
	if !ok {
		return true
	}
	return v
}

// pushData builds the deep-link payload. When the notification row exists
// the client can resolve full details from the inbox; otherwise the
// transient source-identifying fields drive the deep-link directly.
func pushData(target Target) map[string]string {
	data := map[string]string{}
	if target.NotificationID != 0 {
		data["notification_id"] = ids.FormatID(target.NotificationID)
		return data
	}
	data["transient"] = "true"
	if target.SourceType != "" {
		data["source_type"] = target.SourceType
	}
	if target.SourceID != 0 {
		data["source_id"] = ids.FormatID(target.SourceID)
	}
	if target.ActorID != 0 {
		data["actor_id"] = ids.FormatID(target.ActorID)
	}
	if target.SourceTagID != nil {
		data["source_tag_id"] = ids.FormatID(*target.SourceTagID)
	}
	return data
}

func validPlatform(p string) bool {
	switch p {
	case "ios", "android", "web":
		return true
	}
	return false
}

func maskToken(t string) string {
	if len(t) <= 8 {
		return "***"
	}
	return t[:4] + "..." + t[len(t)-4:]
}
