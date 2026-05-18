package graphql_test

import (
	"context"
	"log/slog"
	"os"
	"testing"
	"time"

	"github.com/bcnelson/pulse/services/api/internal/audit"
	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/chat"
	"github.com/bcnelson/pulse/services/api/internal/comment"
	pulsegraphql "github.com/bcnelson/pulse/services/api/internal/graphql"
	"github.com/bcnelson/pulse/services/api/internal/graphql/model"
	"github.com/bcnelson/pulse/services/api/internal/perm"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/post"
	"github.com/bcnelson/pulse/services/api/internal/realtime"
	"github.com/bcnelson/pulse/services/api/internal/search"
	"github.com/bcnelson/pulse/services/api/internal/tag"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// myChatRoomsTestRig wires the resolver dependencies the chat-list tests
// need. Kept narrow — these tests don't touch posts/tags beyond what
// chat needs to materialize a room.
type myChatRoomsTestRig struct {
	resolver *pulsegraphql.Resolver
	chat     *chat.Service
	alice    int64
	bob      int64
	carol    int64
}

func newMyChatRoomsRig(t *testing.T) (*myChatRoomsTestRig, context.Context, context.CancelFunc) {
	t.Helper()
	pool, dsn := pgtest.PoolAndDSN(t)
	authSvc := &auth.Service{DB: pool}
	postSvc := &post.Service{DB: pool}
	chatSvc := &chat.Service{DB: pool, Posts: postSvc}

	ctx, cancel := context.WithCancel(context.Background())
	dispatcher, err := realtime.New(ctx, dsn, slog.New(slog.NewTextHandler(os.Stderr, nil)))
	if err != nil {
		cancel()
		t.Fatalf("realtime: %v", err)
	}

	resolver := &pulsegraphql.Resolver{
		DB:       pool,
		Auth:     authSvc,
		Perm:     &perm.Service{DB: pool},
		Tags:     &tag.Service{DB: pool},
		Audit:    &audit.Service{DB: pool},
		Posts:    postSvc,
		Comments: &comment.Service{DB: pool},
		Search:   &search.Service{DB: pool},
		Chat:     chatSvc,
		Realtime: dispatcher,
	}
	alice := mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw")
	bob := mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw")
	carol := mustSeedUser(t, pool, authSvc, "carol@example.com", "Carol", "carol-pw")

	return &myChatRoomsTestRig{
		resolver: resolver, chat: chatSvc,
		alice: alice, bob: bob, carol: carol,
	}, ctx, cancel
}

// TestMyChatRoomsOrdersByLastMessage: two rooms, second send wins.
func TestMyChatRoomsOrdersByLastMessage(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob := rig.alice, rig.bob

	roomA, _ := rig.chat.CreateRoom(ctx, chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{{PrincipalID: alice}, {PrincipalID: bob}},
	})
	roomB, _ := rig.chat.CreateRoom(ctx, chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{{PrincipalID: alice}, {PrincipalID: bob}},
	})
	if _, err := rig.chat.SendMessage(ctx, chat.SendInput{
		RoomID: roomA, AuthorID: alice, Body: "first",
	}); err != nil {
		t.Fatalf("send A: %v", err)
	}
	// Force monotonic ordering — last_message_at is now() and the test
	// can be too fast for distinct timestamps.
	time.Sleep(5 * time.Millisecond)
	if _, err := rig.chat.SendMessage(ctx, chat.SendInput{
		RoomID: roomB, AuthorID: alice, Body: "second",
	}); err != nil {
		t.Fatalf("send B: %v", err)
	}

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	conn, err := rig.resolver.Query().MyChatRooms(aliceCtx, nil, nil)
	if err != nil {
		t.Fatalf("MyChatRooms: %v", err)
	}
	if len(conn.Edges) != 2 {
		t.Fatalf("expected 2 rooms, got %d", len(conn.Edges))
	}
	// roomB had the more recent send — should sort first.
	wantFirst := roomB
	wantSecond := roomA
	gotFirst := conn.Edges[0].Node.ID
	gotSecond := conn.Edges[1].Node.ID
	if gotFirst != ids.FormatID(wantFirst) || gotSecond != ids.FormatID(wantSecond) {
		t.Errorf("order mismatch: got [%s, %s], want [%d, %d]",
			gotFirst, gotSecond, wantFirst, wantSecond)
	}
}

// TestMyChatRoomsVisibility: bob's DM with carol should not appear in
// alice's list.
func TestMyChatRoomsVisibility(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob, carol := rig.alice, rig.bob, rig.carol

	// Alice+Bob DM.
	aliceBob, _ := rig.chat.CreateRoom(ctx, chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{{PrincipalID: alice}, {PrincipalID: bob}},
	})
	// Bob+Carol DM — alice not in it.
	_, _ = rig.chat.CreateRoom(ctx, chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{{PrincipalID: bob}, {PrincipalID: carol}},
	})

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	conn, err := rig.resolver.Query().MyChatRooms(aliceCtx, nil, nil)
	if err != nil {
		t.Fatalf("MyChatRooms: %v", err)
	}
	if len(conn.Edges) != 1 {
		t.Fatalf("expected 1 visible room, got %d", len(conn.Edges))
	}
	if conn.Edges[0].Node.ID != ids.FormatID(aliceBob) {
		t.Errorf("expected only aliceBob room, got %s", conn.Edges[0].Node.ID)
	}
}

// TestRoomChangedDeliversMessageAdded: alice subscribes; bob sends in
// shared room; alice receives a MESSAGE_ADDED event.
func TestRoomChangedDeliversMessageAdded(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob := rig.alice, rig.bob

	roomID, _ := rig.chat.CreateRoom(ctx, chat.CreateRoomInput{
		Participants: []chat.ParticipantInput{{PrincipalID: alice}, {PrincipalID: bob}},
	})

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	sub, err := rig.resolver.Subscription().RoomChanged(aliceCtx)
	if err != nil {
		t.Fatalf("RoomChanged: %v", err)
	}

	// Drain the initial ROOM_CREATED event that may already be in flight —
	// the room was created before the subscription opened, so this should
	// not fire. We just kick a SendMessage and expect MESSAGE_ADDED.
	if _, err := rig.chat.SendMessage(ctx, chat.SendInput{
		RoomID: roomID, AuthorID: bob, Body: "ping",
	}); err != nil {
		t.Fatalf("send: %v", err)
	}

	deadline := time.After(3 * time.Second)
	for {
		select {
		case ev, ok := <-sub:
			if !ok {
				t.Fatal("subscription closed early")
			}
			if ev == nil || ev.Room == nil {
				continue
			}
			if ev.Room.ID != ids.FormatID(roomID) {
				continue
			}
			if ev.Kind == model.ChatRoomChangeKindMessageAdded {
				return // success
			}
		case <-deadline:
			t.Fatal("did not receive MESSAGE_ADDED in time")
		}
	}
}

// TestRoomChangedDeliversRoomCreated: alice opens subscription; bob
// creates a DM with alice; alice receives a ROOM_CREATED event.
func TestRoomChangedDeliversRoomCreated(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob := rig.alice, rig.bob

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	sub, err := rig.resolver.Subscription().RoomChanged(aliceCtx)
	if err != nil {
		t.Fatalf("RoomChanged: %v", err)
	}

	// Bob initiates — alice is a participant, so the NOTIFY fans out to
	// alice's user channel.
	roomID, err := rig.chat.CreateOrFindDM(ctx, bob, []int64{alice})
	if err != nil {
		t.Fatalf("create dm: %v", err)
	}

	deadline := time.After(3 * time.Second)
	for {
		select {
		case ev, ok := <-sub:
			if !ok {
				t.Fatal("subscription closed early")
			}
			if ev == nil || ev.Room == nil {
				continue
			}
			if ev.Room.ID != ids.FormatID(roomID) {
				continue
			}
			if ev.Kind == model.ChatRoomChangeKindRoomCreated {
				return // success
			}
		case <-deadline:
			t.Fatal("did not receive ROOM_CREATED in time")
		}
	}
}

// TestCreateDMIdempotent: createDM twice with the same set returns the
// same room id.
func TestCreateDMIdempotent(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob := rig.alice, rig.bob

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	first, err := rig.resolver.Mutation().CreateDm(aliceCtx, model.CreateDMInput{
		ParticipantIds: []string{ids.FormatID(bob)},
	})
	if err != nil {
		t.Fatalf("first createDM: %v", err)
	}
	second, err := rig.resolver.Mutation().CreateDm(aliceCtx, model.CreateDMInput{
		ParticipantIds: []string{ids.FormatID(bob)},
	})
	if err != nil {
		t.Fatalf("second createDM: %v", err)
	}
	if first.ID != second.ID {
		t.Errorf("expected idempotent room id, got %s then %s", first.ID, second.ID)
	}
}

// TestCreateDMDistinctByParticipantSet: ab and abc are different rooms.
func TestCreateDMDistinctByParticipantSet(t *testing.T) {
	rig, ctx, cancel := newMyChatRoomsRig(t)
	defer cancel()

	alice, bob, carol := rig.alice, rig.bob, rig.carol

	aliceCtx := perm.WithRequestCache(auth.WithIdentity(ctx, auth.Identity{
		ActingID: alice, EffectiveID: alice,
	}))
	ab, err := rig.resolver.Mutation().CreateDm(aliceCtx, model.CreateDMInput{
		ParticipantIds: []string{ids.FormatID(bob)},
	})
	if err != nil {
		t.Fatalf("createDM ab: %v", err)
	}
	abc, err := rig.resolver.Mutation().CreateDm(aliceCtx, model.CreateDMInput{
		ParticipantIds: []string{ids.FormatID(bob), ids.FormatID(carol)},
	})
	if err != nil {
		t.Fatalf("createDM abc: %v", err)
	}
	if ab.ID == abc.ID {
		t.Errorf("expected distinct rooms for different sets, both = %s", ab.ID)
	}
}
