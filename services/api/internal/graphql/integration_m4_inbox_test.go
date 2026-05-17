package graphql_test

import (
	"context"
	"encoding/json"
	"testing"
	"time"

	"github.com/dbos-inc/dbos-transact-golang/dbos"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/chat"
	"github.com/bcnelson/pulse/services/api/internal/comment"
	"github.com/bcnelson/pulse/services/api/internal/notification"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/post"
	"github.com/bcnelson/pulse/services/api/internal/retention"
	"github.com/bcnelson/pulse/services/api/internal/tag"
	"github.com/bcnelson/pulse/services/api/internal/workflows"
)

// TestNotificationFanout_Post asserts that post.Service.Create enqueues a
// notification.fanout job and the worker produces a mention notification
// for the mentioned recipient.
func TestNotificationFanout_Post(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}

	alice := mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw-123")
	bob := mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw-123")

	tags := &tag.Service{DB: pool}
	rootID, err := tags.Create(context.Background(), tag.CreateInput{
		Slug: "workspace", DisplayName: "Workspace", RootKind: tag.RootKindWorkspace,
	})
	if err != nil {
		t.Fatalf("create root: %v", err)
	}
	mustGrant(t, pool, rootID, alice, "owner", true)
	mustGrant(t, pool, rootID, bob, "contributor", true)

	postSvc := &post.Service{DB: pool}
	notifSvc := &notification.Service{DB: pool}

	if _, err := postSvc.Create(context.Background(), post.CreateInput{
		AuthorID: alice,
		Title:    "Migrate elephants",
		Body:     "Heads up @Bob — pre-flight checklist before prod",
		Tags:     []post.TagAttachment{{TagID: rootID, ViewRole: true, InteractRole: true, ModerateRole: true}},
		Mentions: []int64{bob},
	}); err != nil {
		t.Fatalf("create post: %v", err)
	}

	runWorker(t, pool, notifSvc)

	inbox, err := notifSvc.Inbox(context.Background(), bob, false, 50)
	if err != nil {
		t.Fatalf("inbox: %v", err)
	}
	if !containsNotification(inbox, "post", notification.ReasonMention) {
		t.Fatalf("bob should have a mention notification with source_type=post; got %+v", inbox)
	}
}

// TestNotificationFanout_Comment asserts that comment.Service.Create
// enqueues a fan-out job and produces a mention notification on the
// comment's recipient.
func TestNotificationFanout_Comment(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}

	alice := mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw-123")
	bob := mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw-123")

	tags := &tag.Service{DB: pool}
	rootID, err := tags.Create(context.Background(), tag.CreateInput{
		Slug: "workspace", DisplayName: "Workspace", RootKind: tag.RootKindWorkspace,
	})
	if err != nil {
		t.Fatalf("create root: %v", err)
	}
	mustGrant(t, pool, rootID, alice, "owner", true)
	mustGrant(t, pool, rootID, bob, "contributor", true)

	postSvc := &post.Service{DB: pool}
	commentSvc := &comment.Service{DB: pool}
	notifSvc := &notification.Service{DB: pool}

	postID, err := postSvc.Create(context.Background(), post.CreateInput{
		AuthorID: alice,
		Title:    "Question for bob",
		Body:     "what do you think?",
		Tags:     []post.TagAttachment{{TagID: rootID, ViewRole: true, InteractRole: true, ModerateRole: true}},
	})
	if err != nil {
		t.Fatalf("create post: %v", err)
	}
	// Drain the post-create fan-out so the only remaining inbox entry
	// after the comment is the comment's notification.
	runWorker(t, pool, notifSvc)

	if _, err := commentSvc.Create(context.Background(), comment.CreateInput{
		PostID:   postID,
		AuthorID: alice,
		Body:     "@Bob ping",
		Mentions: []int64{bob},
	}); err != nil {
		t.Fatalf("create comment: %v", err)
	}

	runWorker(t, pool, notifSvc)

	inbox, err := notifSvc.Inbox(context.Background(), bob, false, 50)
	if err != nil {
		t.Fatalf("inbox: %v", err)
	}
	if !containsNotification(inbox, "comment", notification.ReasonMention) {
		t.Fatalf("bob should have a mention notification with source_type=comment; got %+v", inbox)
	}
}

// TestNotificationFanout_Message asserts that chat.Service.SendMessage
// enqueues a fan-out job. In a DM room with two user participants,
// is_dm=true and the non-author participant gets a reason=dm notification.
func TestNotificationFanout_Message(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}

	alice := mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw-123")
	bob := mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw-123")

	postSvc := &post.Service{DB: pool}
	chatSvc := &chat.Service{DB: pool, Posts: postSvc}
	notifSvc := &notification.Service{DB: pool}

	roomID, err := chatSvc.CreateRoom(context.Background(), chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{
			{PrincipalID: alice, Role: "member"},
			{PrincipalID: bob, Role: "member"},
		},
	})
	if err != nil {
		t.Fatalf("create room: %v", err)
	}

	if _, err := chatSvc.SendMessage(context.Background(), chat.SendInput{
		RoomID:   roomID,
		AuthorID: alice,
		Body:     "hey bob",
	}); err != nil {
		t.Fatalf("send message: %v", err)
	}

	runWorker(t, pool, notifSvc)

	inbox, err := notifSvc.Inbox(context.Background(), bob, false, 50)
	if err != nil {
		t.Fatalf("inbox: %v", err)
	}
	if !containsNotification(inbox, "message", notification.ReasonDM) {
		t.Fatalf("bob should have a DM notification with source_type=message; got %+v", inbox)
	}
}

// runWorker drains all dbos_outbox rows by running each row's workflow
// inline (no queue) so the test can synchronously read the resulting
// notifications. Production routes workflows through a DBOS queue with
// async execution; here we want determinism, not throughput.
func runWorker(t *testing.T, pool *pgxpool.Pool, notifSvc *notification.Service) {
	t.Helper()
	retentionSvc := &retention.Service{DB: pool}

	dctx := pgtest.DBOSContextUnlaunched(t)
	registered, err := workflows.RegisterAll(dctx, workflows.Services{
		Notif:     notifSvc,
		Retention: retentionSvc,
	})
	if err != nil {
		t.Fatalf("workflows.RegisterAll: %v", err)
	}
	if err := dbos.Launch(dctx); err != nil {
		t.Fatalf("dbos.Launch: %v", err)
	}
	t.Cleanup(func() { dbos.Shutdown(dctx, 5*time.Second) })

	ctx := context.Background()
	rows, err := pool.Query(ctx, `SELECT id, workflow_name, input FROM dbos_outbox ORDER BY id`)
	if err != nil {
		t.Fatalf("query outbox: %v", err)
	}
	type entry struct {
		id    int64
		name  string
		input json.RawMessage
	}
	var entries []entry
	for rows.Next() {
		var e entry
		if err := rows.Scan(&e.id, &e.name, &e.input); err != nil {
			rows.Close()
			t.Fatalf("scan outbox: %v", err)
		}
		entries = append(entries, e)
	}
	rows.Close()

	for _, e := range entries {
		if e.name != notification.FanoutWorkflowName {
			t.Fatalf("unexpected outbox workflow %q in test", e.name)
		}
		var p notification.FanoutPayload
		if err := json.Unmarshal(e.input, &p); err != nil {
			t.Fatalf("unmarshal fanout payload: %v", err)
		}
		handle, err := dbos.RunWorkflow(dctx, registered.NotificationWF, p)
		if err != nil {
			t.Fatalf("run workflow: %v", err)
		}
		if _, err := handle.GetResult(); err != nil {
			t.Fatalf("workflow result: %v", err)
		}
	}

	if _, err := pool.Exec(ctx, `DELETE FROM dbos_outbox`); err != nil {
		t.Fatalf("clear outbox: %v", err)
	}
}

func containsNotification(ns []*notification.Notification, sourceType, reason string) bool {
	for _, n := range ns {
		if n.SourceType == sourceType && n.Reason == reason {
			return true
		}
	}
	return false
}
