package notification_test

import (
	"context"
	"encoding/json"
	"sync"
	"testing"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/notification"
	"github.com/bcnelson/pulse/services/api/internal/notifprefs"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/push"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

func TestInboxAndMarkReadRoundTrip(t *testing.T) {
	ctx := context.Background()
	pool := pgtest.Pool(t)

	recipient := seedPrincipal(t, pool, "recipient@example.com", "R")
	source := seedPrincipal(t, pool, "source@example.com", "S")

	// Insert two notifications directly against the schema — the fan-out
	// handler is exercised elsewhere; here we're testing Inbox/MarkRead
	// behavior in isolation.
	id1 := insertNotif(t, pool, recipient, "post", source, notification.ReasonMention, notification.UrgencyHigh)
	id2 := insertNotif(t, pool, recipient, "post", source, notification.ReasonTagSubscription, notification.UrgencyNormal)

	svc := &notification.Service{DB: pool}

	all, err := svc.Inbox(ctx, recipient, false, 50)
	if err != nil {
		t.Fatalf("inbox all: %v", err)
	}
	if len(all) != 2 {
		t.Fatalf("inbox all: got %d, want 2", len(all))
	}

	unread, err := svc.Inbox(ctx, recipient, true, 50)
	if err != nil {
		t.Fatalf("inbox unread: %v", err)
	}
	if len(unread) != 2 {
		t.Fatalf("inbox unread before MarkRead: got %d, want 2", len(unread))
	}

	if err := svc.MarkRead(ctx, recipient, []int64{id1}); err != nil {
		t.Fatalf("mark read: %v", err)
	}

	unread, err = svc.Inbox(ctx, recipient, true, 50)
	if err != nil {
		t.Fatalf("inbox unread after MarkRead: %v", err)
	}
	if len(unread) != 1 {
		t.Fatalf("inbox unread after MarkRead: got %d, want 1", len(unread))
	}
	if unread[0].ID != id2 {
		t.Errorf("remaining unread id: got %d, want %d", unread[0].ID, id2)
	}

	if err := svc.MarkAllRead(ctx, recipient); err != nil {
		t.Fatalf("mark all read: %v", err)
	}
	unread, err = svc.Inbox(ctx, recipient, true, 50)
	if err != nil {
		t.Fatalf("inbox unread after MarkAllRead: %v", err)
	}
	if len(unread) != 0 {
		t.Errorf("inbox unread after MarkAllRead: got %d, want 0", len(unread))
	}
}

func TestGetReturnsNotFoundForMissingID(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notification.Service{DB: pool}

	_, err := svc.Get(context.Background(), 999999)
	if err == nil {
		t.Fatal("expected ErrNotFound, got nil")
	}
	if err != notification.ErrNotFound {
		t.Errorf("err: got %v, want %v", err, notification.ErrNotFound)
	}
}

func seedPrincipal(t *testing.T, pool *pgxpool.Pool, email, name string) int64 {
	t.Helper()
	id := ids.New(ids.KindUser)
	if _, err := pool.Exec(context.Background(), `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email)
        VALUES ($1, 'user', 'active', $2, $3, $4)
    `, id, "local://principals/"+ids.FormatID(id), name, email); err != nil {
		t.Fatalf("seed principal: %v", err)
	}
	return id
}

func insertNotif(t *testing.T, pool *pgxpool.Pool, recipient int64, sourceType string, sourceID int64, reason, urgency string) int64 {
	t.Helper()
	var id int64
	if err := pool.QueryRow(context.Background(), `
        INSERT INTO notifications (recipient_id, reason, urgency, source_type, source_id)
        VALUES ($1, $2, $3, $4, $5)
        RETURNING id
    `, recipient, reason, urgency, sourceType, sourceID).Scan(&id); err != nil {
		t.Fatalf("insert notification: %v", err)
	}
	return id
}

// ---------- WriteAndNotify + notifprefs integration ----------

type fakePusher struct {
	mu    sync.Mutex
	calls []pushCall
}
type pushCall struct {
	target push.Target
	reason string
}

func (f *fakePusher) Dispatch(_ context.Context, target push.Target, reason, _, _ string) error {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.calls = append(f.calls, pushCall{target: target, reason: reason})
	return nil
}
func (f *fakePusher) count() int { f.mu.Lock(); defer f.mu.Unlock(); return len(f.calls) }

func seedPost(t *testing.T, pool *pgxpool.Pool, author int64, tagID int64) int64 {
	t.Helper()
	ctx := context.Background()
	pid := ids.New(ids.KindPost)
	if _, err := pool.Exec(ctx, `INSERT INTO posts (id, title, body, author_id) VALUES ($1, 't', 'b', $2)`, pid, author); err != nil {
		t.Fatalf("post insert: %v", err)
	}
	if _, err := pool.Exec(ctx, `INSERT INTO post_tags (post_id, tag_id) VALUES ($1, $2)`, pid, tagID); err != nil {
		t.Fatalf("post_tags: %v", err)
	}
	return pid
}

func seedTag(t *testing.T, pool *pgxpool.Pool, slug string) int64 {
	t.Helper()
	ctx := context.Background()
	tid := ids.New(ids.KindTag)
	if _, err := pool.Exec(ctx, `
        INSERT INTO tags (id, parent_id, slug, display_name, root_kind, defaults)
        VALUES ($1, NULL, $2, $2, 'workspace', '{}')
    `, tid, slug); err != nil {
		t.Fatalf("tag insert: %v", err)
	}
	if _, err := pool.Exec(ctx,
		`INSERT INTO tag_closure (ancestor_id, descendant_id, depth) VALUES ($1, $1, 0)`, tid); err != nil {
		t.Fatalf("tag_closure: %v", err)
	}
	return tid
}

// notifCount returns how many rows exist in `notifications` for the
// given recipient.
func notifCount(t *testing.T, pool *pgxpool.Pool, recipient int64) int {
	t.Helper()
	var n int
	if err := pool.QueryRow(context.Background(),
		`SELECT count(*) FROM notifications WHERE recipient_id = $1`, recipient).Scan(&n); err != nil {
		t.Fatalf("count: %v", err)
	}
	return n
}

// drainNotifies opens a LISTEN connection, executes f, and collects
// every pulse_events payload that arrives during a brief window.
func drainNotifies(t *testing.T, dsn string, f func()) []map[string]any {
	t.Helper()
	ctx := context.Background()
	conn, err := pgx.Connect(ctx, dsn)
	if err != nil {
		t.Fatalf("listen connect: %v", err)
	}
	defer func() { _ = conn.Close(context.Background()) }()
	if _, err := conn.Exec(ctx, "LISTEN pulse_events"); err != nil {
		t.Fatalf("LISTEN: %v", err)
	}
	f()
	deadline := time.Now().Add(500 * time.Millisecond)
	out := []map[string]any{}
	for time.Now().Before(deadline) {
		c2, cancel := context.WithTimeout(ctx, time.Until(deadline))
		notif, err := conn.WaitForNotification(c2)
		cancel()
		if err != nil {
			break
		}
		if notif.Channel != "pulse_events" {
			continue
		}
		var envelope struct {
			Topic string          `json:"topic"`
			Data  json.RawMessage `json:"data"`
		}
		if err := json.Unmarshal([]byte(notif.Payload), &envelope); err != nil {
			t.Fatalf("envelope unmarshal: %v", err)
		}
		var data map[string]any
		if err := json.Unmarshal(envelope.Data, &data); err != nil {
			t.Fatalf("data unmarshal: %v", err)
		}
		data["__topic"] = envelope.Topic
		out = append(out, data)
	}
	return out
}

func TestWriteAndNotifyAllChannelsOffSkipsEntirely(t *testing.T) {
	ctx := context.Background()
	pool, dsn := pgtest.PoolAndDSN(t)
	prefs := &notifprefs.Service{DB: pool}
	pusher := &fakePusher{}
	svc := &notification.Service{DB: pool, Push: pusher, Prefs: prefs}

	author := seedPrincipal(t, pool, "a@example.com", "A")
	recipient := seedPrincipal(t, pool, "r@example.com", "R")
	tag := seedTag(t, pool, "eng")
	post := seedPost(t, pool, author, tag)

	if _, err := prefs.SetTagOverride(ctx, recipient, tag, notifprefs.TagPatch{
		ForceMute: ptr(true),
	}); err != nil {
		t.Fatalf("force_mute: %v", err)
	}

	notifies := drainNotifies(t, dsn, func() {
		if err := svc.WriteAndNotify(ctx, "post", post, []notification.Recipient{{
			PrincipalID: recipient,
			Reason:      notification.ReasonTagSubscription,
			Urgency:     notification.UrgencyHigh,
			SourceTagID: &tag,
		}}); err != nil {
			t.Fatalf("WriteAndNotify: %v", err)
		}
	})

	if n := notifCount(t, pool, recipient); n != 0 {
		t.Errorf("inbox row written despite force_mute; got %d", n)
	}
	if pusher.count() != 0 {
		t.Errorf("push fired despite force_mute; got %d", pusher.count())
	}
	if len(notifies) != 0 {
		t.Errorf("realtime fired despite force_mute; got %d events", len(notifies))
	}
}

func TestWriteAndNotifySkipsPushWhenChannelOff(t *testing.T) {
	ctx := context.Background()
	pool, dsn := pgtest.PoolAndDSN(t)
	prefs := &notifprefs.Service{DB: pool}
	pusher := &fakePusher{}
	svc := &notification.Service{DB: pool, Push: pusher, Prefs: prefs}

	author := seedPrincipal(t, pool, "a@example.com", "A")
	recipient := seedPrincipal(t, pool, "r@example.com", "R")
	tag := seedTag(t, pool, "eng")
	post := seedPost(t, pool, author, tag)

	if _, err := prefs.Set(ctx, recipient, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonMention: false},
		},
	}); err != nil {
		t.Fatalf("set prefs: %v", err)
	}

	notifies := drainNotifies(t, dsn, func() {
		if err := svc.WriteAndNotify(ctx, "post", post, []notification.Recipient{{
			PrincipalID: recipient,
			Reason:      notification.ReasonMention,
			Urgency:     notification.UrgencyHigh,
		}}); err != nil {
			t.Fatalf("WriteAndNotify: %v", err)
		}
	})

	if n := notifCount(t, pool, recipient); n != 1 {
		t.Errorf("expected 1 inbox row, got %d", n)
	}
	if pusher.count() != 0 {
		t.Errorf("expected no push, got %d", pusher.count())
	}
	if len(notifies) != 1 {
		t.Errorf("expected 1 realtime, got %d", len(notifies))
	}
}

func TestWriteAndNotifySkipsRealtimeWhenChannelOff(t *testing.T) {
	ctx := context.Background()
	pool, dsn := pgtest.PoolAndDSN(t)
	prefs := &notifprefs.Service{DB: pool}
	pusher := &fakePusher{}
	svc := &notification.Service{DB: pool, Push: pusher, Prefs: prefs}

	author := seedPrincipal(t, pool, "a@example.com", "A")
	recipient := seedPrincipal(t, pool, "r@example.com", "R")
	tag := seedTag(t, pool, "eng")
	post := seedPost(t, pool, author, tag)

	if _, err := prefs.Set(ctx, recipient, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelRealtime: {notifprefs.ReasonMention: false},
		},
	}); err != nil {
		t.Fatalf("set prefs: %v", err)
	}

	notifies := drainNotifies(t, dsn, func() {
		if err := svc.WriteAndNotify(ctx, "post", post, []notification.Recipient{{
			PrincipalID: recipient,
			Reason:      notification.ReasonMention,
			Urgency:     notification.UrgencyHigh,
		}}); err != nil {
			t.Fatalf("WriteAndNotify: %v", err)
		}
	})

	if n := notifCount(t, pool, recipient); n != 1 {
		t.Errorf("expected 1 inbox row (realtime off shouldn't drop row), got %d", n)
	}
	if len(notifies) != 0 {
		t.Errorf("realtime should be suppressed; got %d events", len(notifies))
	}
	if pusher.count() != 1 {
		t.Errorf("push should still fire (default on); got %d", pusher.count())
	}
}

func TestWriteAndNotifySkipsInboxWhenChannelOff(t *testing.T) {
	ctx := context.Background()
	pool, dsn := pgtest.PoolAndDSN(t)
	prefs := &notifprefs.Service{DB: pool}
	pusher := &fakePusher{}
	svc := &notification.Service{DB: pool, Push: pusher, Prefs: prefs}

	author := seedPrincipal(t, pool, "a@example.com", "A")
	recipient := seedPrincipal(t, pool, "r@example.com", "R")
	tag := seedTag(t, pool, "eng")
	post := seedPost(t, pool, author, tag)

	if _, err := prefs.Set(ctx, recipient, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelInbox: {notifprefs.ReasonMention: false},
		},
	}); err != nil {
		t.Fatalf("set prefs: %v", err)
	}

	notifies := drainNotifies(t, dsn, func() {
		if err := svc.WriteAndNotify(ctx, "post", post, []notification.Recipient{{
			PrincipalID: recipient,
			Reason:      notification.ReasonMention,
			Urgency:     notification.UrgencyHigh,
		}}); err != nil {
			t.Fatalf("WriteAndNotify: %v", err)
		}
	})

	if n := notifCount(t, pool, recipient); n != 0 {
		t.Errorf("no inbox row should be written; got %d", n)
	}
	if len(notifies) != 1 {
		t.Errorf("realtime should still fire (transient); got %d", len(notifies))
	} else {
		if notifies[0]["transient"] != true {
			t.Errorf("expected transient:true, got %v", notifies[0])
		}
		if _, ok := notifies[0]["notification_id"]; ok {
			t.Errorf("transient payload shouldn't carry notification_id; got %v", notifies[0])
		}
	}
	if pusher.count() != 1 {
		t.Errorf("push should still fire (default on); got %d", pusher.count())
	}
	if len(pusher.calls) > 0 {
		if pusher.calls[0].target.NotificationID != 0 {
			t.Errorf("push target should be transient (NotificationID=0); got %d", pusher.calls[0].target.NotificationID)
		}
	}
}

func ptr[T any](v T) *T { return &v }
