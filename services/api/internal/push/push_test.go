package push_test

import (
	"context"
	"sync"
	"testing"

	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/push"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// recordingProvider captures every Send call so tests can assert.
type recordingProvider struct {
	mu   sync.Mutex
	sent []push.Message
}

func (p *recordingProvider) Send(_ context.Context, msg push.Message) error {
	p.mu.Lock()
	defer p.mu.Unlock()
	p.sent = append(p.sent, msg)
	return nil
}

func (p *recordingProvider) Count() int {
	p.mu.Lock()
	defer p.mu.Unlock()
	return len(p.sent)
}

func (p *recordingProvider) reset() {
	p.mu.Lock()
	defer p.mu.Unlock()
	p.sent = nil
}

func TestRegisterAndDispatch(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()

	// Seed a principal.
	principalID := ids.New(ids.KindUser)
	if _, err := pool.Exec(ctx, `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email)
        VALUES ($1, 'user', 'active', $2, 'Alice', 'a@example.com')
    `, principalID, "local://principals/"+ids.FormatID(principalID)); err != nil {
		t.Fatalf("seed: %v", err)
	}

	prov := &recordingProvider{}
	svc := &push.Service{DB: pool, Provider: prov}

	// Register two devices, then dispatch to a fake notification.
	if err := svc.Register(ctx, principalID, "tok-ios-1", "ios"); err != nil {
		t.Fatalf("register ios: %v", err)
	}
	if err := svc.Register(ctx, principalID, "tok-and-1", "android"); err != nil {
		t.Fatalf("register android: %v", err)
	}

	// Insert a notification row to dispatch against.
	notifID := ids.New(ids.KindUser)
	if _, err := pool.Exec(ctx, `
        INSERT INTO notifications (id, recipient_id, reason, urgency, source_type, source_id)
        VALUES ($1, $2, 'mention', 'high', 'post', $3)
    `, notifID, principalID, ids.New(ids.KindUser)); err != nil {
		t.Fatalf("insert notif: %v", err)
	}
	tgt := push.Target{RecipientID: principalID, NotificationID: notifID}
	if err := svc.Dispatch(ctx, tgt, "mention", "Title", "Body"); err != nil {
		t.Fatalf("dispatch: %v", err)
	}
	if prov.Count() != 2 {
		t.Errorf("expected 2 sends, got %d", prov.Count())
	}

	// Re-register the ios token (idempotent — no new row).
	if err := svc.Register(ctx, principalID, "tok-ios-1", "ios"); err != nil {
		t.Fatalf("re-register: %v", err)
	}
	var count int
	if err := pool.QueryRow(ctx,
		`SELECT count(*) FROM device_tokens WHERE principal_id = $1`, principalID).
		Scan(&count); err != nil {
		t.Fatalf("count: %v", err)
	}
	if count != 2 {
		t.Errorf("re-register should be idempotent, got %d rows", count)
	}

	// Unregister.
	if err := svc.Unregister(ctx, principalID, "tok-ios-1"); err != nil {
		t.Fatalf("unregister: %v", err)
	}
	if err := pool.QueryRow(ctx,
		`SELECT count(*) FROM device_tokens WHERE principal_id = $1`, principalID).
		Scan(&count); err != nil {
		t.Fatalf("count2: %v", err)
	}
	if count != 1 {
		t.Errorf("after unregister: got %d rows want 1", count)
	}
}

func TestRegisterRejectsBadPlatform(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &push.Service{DB: pool}
	if err := svc.Register(context.Background(), ids.New(ids.KindUser), "tok", "windows"); err == nil {
		t.Error("expected platform error")
	}
}

// Per-device filtering: device with push_enabled=false is skipped.
func TestDispatchSkipsDeviceWithPushDisabled(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()

	principal := seedPrincipalForPushTest(t, pool)
	prov := &recordingProvider{}
	svc := &push.Service{DB: pool, Provider: prov}
	if err := svc.Register(ctx, principal, "tok-phone", "ios"); err != nil {
		t.Fatalf("register phone: %v", err)
	}
	if err := svc.Register(ctx, principal, "tok-laptop", "web"); err != nil {
		t.Fatalf("register laptop: %v", err)
	}
	// Disable push on the phone device.
	if _, err := pool.Exec(ctx, `
        UPDATE device_tokens SET push_enabled = FALSE WHERE token = $1
    `, "tok-phone"); err != nil {
		t.Fatalf("disable: %v", err)
	}
	tgt := push.Target{RecipientID: principal, NotificationID: 0,
		SourceType: "post", SourceID: ids.New(ids.KindPost)}
	if err := svc.Dispatch(ctx, tgt, "mention", "T", "B"); err != nil {
		t.Fatalf("dispatch: %v", err)
	}
	if prov.Count() != 1 {
		t.Errorf("expected 1 send (laptop only), got %d", prov.Count())
	}
}

// Per-device filtering: push_filter[reason] = false on one device →
// only the other device fires for that reason.
func TestDispatchSkipsDeviceWithReasonFiltered(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()

	principal := seedPrincipalForPushTest(t, pool)
	prov := &recordingProvider{}
	svc := &push.Service{DB: pool, Provider: prov}
	if err := svc.Register(ctx, principal, "tok-phone", "ios"); err != nil {
		t.Fatalf("register phone: %v", err)
	}
	if err := svc.Register(ctx, principal, "tok-laptop", "web"); err != nil {
		t.Fatalf("register laptop: %v", err)
	}
	// Phone: dm=true, mention=false. Laptop: mention=true (default-on
	// because no key).
	if _, err := pool.Exec(ctx, `
        UPDATE device_tokens SET push_filter = '{"dm":true,"mention":false}'::jsonb
        WHERE token = $1
    `, "tok-phone"); err != nil {
		t.Fatalf("set phone filter: %v", err)
	}
	tgt := push.Target{RecipientID: principal,
		SourceType: "post", SourceID: ids.New(ids.KindPost)}
	if err := svc.Dispatch(ctx, tgt, "mention", "T", "B"); err != nil {
		t.Fatalf("dispatch mention: %v", err)
	}
	// Only laptop should have fired for mention.
	if prov.Count() != 1 {
		t.Fatalf("mention: expected 1 send, got %d", prov.Count())
	}
	if prov.sent[0].Token != "tok-laptop" {
		t.Errorf("mention target: got %s, want tok-laptop", prov.sent[0].Token)
	}

	// Now dispatch a DM — phone is enabled for DM, laptop has no filter
	// → both fire.
	prov.reset()
	if err := svc.Dispatch(ctx, tgt, "dm", "T", "B"); err != nil {
		t.Fatalf("dispatch dm: %v", err)
	}
	if prov.Count() != 2 {
		t.Errorf("dm: expected 2 sends, got %d", prov.Count())
	}
}

// Transient target (no notification_id) populates source-identifying
// fields in the payload data map.
func TestDispatchTransientPayloadShape(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()
	principal := seedPrincipalForPushTest(t, pool)
	prov := &recordingProvider{}
	svc := &push.Service{DB: pool, Provider: prov}
	if err := svc.Register(ctx, principal, "tok-phone", "ios"); err != nil {
		t.Fatalf("register: %v", err)
	}
	srcID := ids.New(ids.KindPost)
	actor := ids.New(ids.KindUser)
	tgt := push.Target{RecipientID: principal, NotificationID: 0,
		SourceType: "post", SourceID: srcID, ActorID: actor}
	if err := svc.Dispatch(ctx, tgt, "mention", "T", "B"); err != nil {
		t.Fatalf("dispatch: %v", err)
	}
	if prov.Count() != 1 {
		t.Fatalf("expected 1 send, got %d", prov.Count())
	}
	data := prov.sent[0].Data
	if data["transient"] != "true" {
		t.Errorf("transient discriminator missing; data=%v", data)
	}
	if data["source_type"] != "post" {
		t.Errorf("source_type missing; data=%v", data)
	}
	if _, ok := data["notification_id"]; ok {
		t.Errorf("notification_id should be absent for transient; data=%v", data)
	}
}

func seedPrincipalForPushTest(t *testing.T, pool *pgxpool.Pool) int64 {
	t.Helper()
	id := ids.New(ids.KindUser)
	if _, err := pool.Exec(context.Background(), `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email)
        VALUES ($1, 'user', 'active', $2, 'P', 'p@example.com')
    `, id, "local://principals/"+ids.FormatID(id)); err != nil {
		t.Fatalf("seed principal: %v", err)
	}
	return id
}
