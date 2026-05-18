package notifprefs_test

import (
	"context"
	"encoding/json"
	"sync"
	"testing"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/notifprefs"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// ---------- fixtures ----------

func newPrincipal(t *testing.T, pool *pgxpool.Pool) int64 {
	t.Helper()
	id := ids.New(ids.KindUser)
	if _, err := pool.Exec(context.Background(), `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email)
        VALUES ($1, 'user', 'active', $2, $3, $3)
    `, id, "local://principals/"+ids.FormatID(id), "p"+ids.FormatID(id)); err != nil {
		t.Fatalf("seed principal: %v", err)
	}
	return id
}

// newTag creates a tag (workspace root if parent is 0, else child) and
// extends tag_closure transactively.
func newTag(t *testing.T, pool *pgxpool.Pool, slug string, parent int64) int64 {
	t.Helper()
	ctx := context.Background()
	id := ids.New(ids.KindTag)
	if parent == 0 {
		if _, err := pool.Exec(ctx, `
            INSERT INTO tags (id, parent_id, slug, display_name, root_kind, defaults)
            VALUES ($1, NULL, $2, $2, 'workspace', '{}')
        `, id, slug); err != nil {
			t.Fatalf("seed root tag: %v", err)
		}
		if _, err := pool.Exec(ctx,
			`INSERT INTO tag_closure (ancestor_id, descendant_id, depth) VALUES ($1, $1, 0)`,
			id); err != nil {
			t.Fatalf("seed tag self-closure: %v", err)
		}
		return id
	}
	if _, err := pool.Exec(ctx, `
        INSERT INTO tags (id, parent_id, slug, display_name, root_kind, defaults)
        VALUES ($1, $2, $3, $3, 'workspace', '{}')
    `, id, parent, slug); err != nil {
		t.Fatalf("seed child tag: %v", err)
	}
	// Closure = self + (every ancestor of parent extended to self).
	if _, err := pool.Exec(ctx, `
        INSERT INTO tag_closure (ancestor_id, descendant_id, depth)
        SELECT ancestor_id, $1::BIGINT, depth + 1 FROM tag_closure WHERE descendant_id = $2::BIGINT
        UNION ALL SELECT $1::BIGINT, $1::BIGINT, 0
    `, id, parent); err != nil {
		t.Fatalf("seed tag closure: %v", err)
	}
	return id
}

// newPost inserts a minimal post row + post_tags rows so the resolver
// can walk from it. Returns the post id.
func newPost(t *testing.T, pool *pgxpool.Pool, author int64, tags ...int64) int64 {
	t.Helper()
	ctx := context.Background()
	postID := ids.New(ids.KindPost)
	if _, err := pool.Exec(ctx, `
        INSERT INTO posts (id, title, body, author_id) VALUES ($1, 'p', 'b', $2)
    `, postID, author); err != nil {
		t.Fatalf("seed post: %v", err)
	}
	for _, tagID := range tags {
		if _, err := pool.Exec(ctx, `
            INSERT INTO post_tags (post_id, tag_id) VALUES ($1, $2)
        `, postID, tagID); err != nil {
			t.Fatalf("seed post_tags: %v", err)
		}
	}
	return postID
}

func setTagOverride(t *testing.T, svc *notifprefs.Service, principal, tag int64, patch notifprefs.TagPatch) {
	t.Helper()
	if _, err := svc.SetTagOverride(context.Background(), principal, tag, patch); err != nil {
		t.Fatalf("SetTagOverride(%d,%d): %v", principal, tag, err)
	}
}

func setGlobal(t *testing.T, svc *notifprefs.Service, principal int64, patch notifprefs.PrefsPatch) {
	t.Helper()
	if _, err := svc.Set(context.Background(), principal, patch); err != nil {
		t.Fatalf("Set(%d): %v", principal, err)
	}
}

func ptrBool(b bool) *bool           { return &b }
func ptrTime(t time.Time) *time.Time { return &t }
func decide(t *testing.T, svc *notifprefs.Service, principal int64, reason string, sourceType string, sourceID int64, at time.Time) notifprefs.ChannelDecision {
	t.Helper()
	dec, err := svc.Decide(context.Background(), principal, reason, sourceType, sourceID, at)
	if err != nil {
		t.Fatalf("Decide: %v", err)
	}
	return dec
}

// ---------- tests ----------

func TestDecideDefaultAllOn(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, time.Now())
	want := notifprefs.ChannelDecision{Inbox: true, Realtime: true, Push: true}
	if got != want {
		t.Errorf("default: got %+v, want %+v", got, want)
	}
}

func TestDecideGlobalChannelOff(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelRealtime: {notifprefs.ReasonMention: false},
		},
	})
	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, time.Now())
	if got.Realtime {
		t.Errorf("realtime should be off, got %+v", got)
	}
	if !got.Inbox || !got.Push {
		t.Errorf("inbox+push should remain on (defaults), got %+v", got)
	}
}

func TestDecideTagOverridePushOff(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	setTagOverride(t, svc, recipient, tag, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: false},
		},
	})
	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, time.Now())
	if got.Push {
		t.Errorf("push should be off, got %+v", got)
	}
	if !got.Inbox || !got.Realtime {
		t.Errorf("inbox+realtime should remain on (defaults), got %+v", got)
	}
}

func TestDecideClosestAncestorWins(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	eng := newTag(t, pool, "eng", 0)
	oncall := newTag(t, pool, "oncall", eng)
	p1 := newTag(t, pool, "p1", oncall)
	post := newPost(t, pool, author, p1)

	// #eng: push=off, cascade=true (covers descendants by default)
	setTagOverride(t, svc, recipient, eng, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: false},
		},
	})
	// #eng/oncall: push=true, cascade=true (overrides eng)
	setTagOverride(t, svc, recipient, oncall, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: true},
		},
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, time.Now())
	if !got.Push {
		t.Errorf("closest-ancestor (oncall) push=on should win; got %+v", got)
	}
}

func TestDecideCascadeFalseDoesNotInherit(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	eng := newTag(t, pool, "eng", 0)
	oncall := newTag(t, pool, "oncall", eng)
	post := newPost(t, pool, author, oncall)

	// #eng: push=off, cascade=false → does NOT apply to #eng/oncall
	setTagOverride(t, svc, recipient, eng, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: false},
		},
		Cascade: ptrBool(false),
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, time.Now())
	if !got.Push {
		t.Errorf("cascade=false on ancestor should not reach descendant; got %+v", got)
	}
}

func TestDecideMultiTagPermissiveUnion(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	design := newTag(t, pool, "design", 0)
	urgent := newTag(t, pool, "urgent", 0)
	post := newPost(t, pool, author, design, urgent)

	// design says push=off, urgent says push=on. Permissive union → on.
	setTagOverride(t, svc, recipient, design, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: false},
		},
	})
	setTagOverride(t, svc, recipient, urgent, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: true},
		},
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, time.Now())
	if !got.Push {
		t.Errorf("permissive union should turn push on; got %+v", got)
	}
}

func TestDecideForceMuteOverridesPermissive(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	social := newTag(t, pool, "social", 0)
	urgent := newTag(t, pool, "urgent", 0)
	post := newPost(t, pool, author, social, urgent)

	// social: force_mute=true
	setTagOverride(t, svc, recipient, social, notifprefs.TagPatch{
		ForceMute: ptrBool(true),
	})
	// urgent: push=on
	setTagOverride(t, svc, recipient, urgent, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonTagSubscription: true},
		},
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, time.Now())
	if !got.AllOff() {
		t.Errorf("force_mute should suppress all channels; got %+v", got)
	}
}

func TestDecideQuietHoursSuppressInterrupts(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	// Quiet hours all day, UTC.
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		QuietHours: &notifprefs.QuietHours{
			StartMinute: 0, EndMinute: 60 * 23, Timezone: "UTC",
		},
	})
	at := time.Date(2026, 5, 17, 12, 0, 0, 0, time.UTC)
	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, at)
	if got.Realtime || got.Push {
		t.Errorf("DND should suppress realtime+push; got %+v", got)
	}
	if !got.Inbox {
		t.Errorf("inbox should still be on during DND; got %+v", got)
	}
}

func TestDecideQuietHoursWrapAround(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	// 22:00 → 06:00 wrap-around
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		QuietHours: &notifprefs.QuietHours{
			StartMinute: 22 * 60, EndMinute: 6 * 60, Timezone: "UTC",
		},
	})
	atInside := time.Date(2026, 5, 17, 1, 0, 0, 0, time.UTC)   // 01:00 UTC → DND
	atOutside := time.Date(2026, 5, 17, 12, 0, 0, 0, time.UTC) // 12:00 UTC → no DND
	in := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, atInside)
	out := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, atOutside)
	if in.Push || in.Realtime {
		t.Errorf("01:00 inside wrap window should suppress interrupts; got %+v", in)
	}
	if !out.Push || !out.Realtime {
		t.Errorf("12:00 outside window should allow interrupts; got %+v", out)
	}
}

func TestDecideQuietHoursDSTSpringForward(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	// Quiet hours 09:00 → 17:00 LA local. On spring-forward Sunday
	// (2026-03-08), 02:00 jumps to 03:00. We pick a UTC instant that
	// lands at 10:00 PT after the jump → inside the window.
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		QuietHours: &notifprefs.QuietHours{
			StartMinute: 9 * 60, EndMinute: 17 * 60, Timezone: "America/Los_Angeles",
		},
	})
	// 10:00 PDT = 17:00 UTC on 2026-03-08
	at := time.Date(2026, 3, 8, 17, 0, 0, 0, time.UTC)
	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, at)
	if got.Push || got.Realtime {
		t.Errorf("DST spring-forward 10:00 PT should be inside window; got %+v", got)
	}
}

func TestDecideSnoozeSuppressInterrupts(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	at := time.Date(2026, 5, 17, 12, 0, 0, 0, time.UTC)
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		SnoozedUntil: ptrTime(at.Add(time.Hour)),
	})
	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, at)
	if got.Push || got.Realtime {
		t.Errorf("active snooze should suppress interrupts; got %+v", got)
	}
	if !got.Inbox {
		t.Errorf("inbox should remain on during snooze; got %+v", got)
	}

	// After snooze expires, interrupts come back.
	got = decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, at.Add(2*time.Hour))
	if !got.Push || !got.Realtime {
		t.Errorf("after snooze expiry, interrupts return; got %+v", got)
	}
}

func TestDecideBypassDndDuringQuietHours(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	incidents := newTag(t, pool, "incidents", 0)
	post := newPost(t, pool, author, incidents)

	at := time.Date(2026, 5, 17, 3, 0, 0, 0, time.UTC) // inside 22→06 window
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		QuietHours: &notifprefs.QuietHours{
			StartMinute: 22 * 60, EndMinute: 6 * 60, Timezone: "UTC",
		},
	})
	setTagOverride(t, svc, recipient, incidents, notifprefs.TagPatch{
		BypassDND: ptrBool(true),
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, at)
	if !got.Push || !got.Realtime {
		t.Errorf("bypass_dnd should let interrupts through during quiet hours; got %+v", got)
	}
}

func TestDecideBypassDndCascadesToDescendants(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	incidents := newTag(t, pool, "incidents", 0)
	severe := newTag(t, pool, "severe", incidents)
	post := newPost(t, pool, author, severe)

	at := time.Date(2026, 5, 17, 3, 0, 0, 0, time.UTC)
	setGlobal(t, svc, recipient, notifprefs.PrefsPatch{
		QuietHours: &notifprefs.QuietHours{
			StartMinute: 22 * 60, EndMinute: 6 * 60, Timezone: "UTC",
		},
	})
	// bypass_dnd on parent with cascade=true (default).
	setTagOverride(t, svc, recipient, incidents, notifprefs.TagPatch{
		BypassDND: ptrBool(true),
	})

	got := decide(t, svc, recipient, notifprefs.ReasonTagSubscription, "post", post, at)
	if !got.Push || !got.Realtime {
		t.Errorf("bypass_dnd should cascade to descendant; got %+v", got)
	}
}

func TestDecideDMResolvesViaParticipantDmTag(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	alice := newPrincipal(t, pool)
	bob := newPrincipal(t, pool)
	aliceDM := newTag(t, pool, "alice-dm", 0)
	bobDM := newTag(t, pool, "bob-dm", 0)

	// Create a DM chat room tagged with both parties' DM tags.
	ctx := context.Background()
	roomID := ids.New(ids.KindRoom)
	if _, err := pool.Exec(ctx, `
        INSERT INTO chat_rooms (id, is_dm) VALUES ($1, TRUE)
    `, roomID); err != nil {
		t.Fatalf("seed chat_room: %v", err)
	}
	_ = alice // not used as created_by; participants table tracks membership
	if _, err := pool.Exec(ctx, `
        INSERT INTO chat_room_tags (chat_room_id, tag_id) VALUES ($1, $2), ($1, $3)
    `, roomID, aliceDM, bobDM); err != nil {
		t.Fatalf("seed chat_room_tags: %v", err)
	}
	msgID := ids.New(ids.KindMessage)
	if _, err := pool.Exec(ctx, `
        INSERT INTO messages (id, chat_room_id, author_id, body)
        VALUES ($1, $2, $3, 'hi')
    `, msgID, roomID, bob); err != nil {
		t.Fatalf("seed message: %v", err)
	}

	// Alice mutes push on her own DM tag → the resolver should pick this up.
	setTagOverride(t, svc, alice, aliceDM, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonDM: false},
		},
	})
	got := decide(t, svc, alice, notifprefs.ReasonDM, "message", msgID, time.Now())
	if got.Push {
		t.Errorf("Alice's DM-tag override should suppress push for DM; got %+v", got)
	}
}

func TestSetConcurrentWritesSerialize(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	principal := newPrincipal(t, pool)

	// Seed an initial row so both writers contend on it.
	setGlobal(t, svc, principal, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{},
	})

	var wg sync.WaitGroup
	wg.Add(2)
	go func() {
		defer wg.Done()
		_, err := svc.Set(context.Background(), principal, notifprefs.PrefsPatch{
			Channels: notifprefs.ChannelMatrix{
				notifprefs.ChannelPush: {notifprefs.ReasonMention: false},
			},
		})
		if err != nil {
			t.Errorf("writer 1: %v", err)
		}
	}()
	go func() {
		defer wg.Done()
		_, err := svc.Set(context.Background(), principal, notifprefs.PrefsPatch{
			Channels: notifprefs.ChannelMatrix{
				notifprefs.ChannelRealtime: {notifprefs.ReasonDM: false},
			},
		})
		if err != nil {
			t.Errorf("writer 2: %v", err)
		}
	}()
	wg.Wait()

	got, err := svc.Get(context.Background(), principal)
	if err != nil {
		t.Fatalf("Get: %v", err)
	}
	pushMention, ok := got.Channels.Get(notifprefs.ChannelPush, notifprefs.ReasonMention)
	if !ok || pushMention {
		t.Errorf("writer-1 change lost: push.mention got (%v,%v)", pushMention, ok)
	}
	rtDM, ok := got.Channels.Get(notifprefs.ChannelRealtime, notifprefs.ReasonDM)
	if !ok || rtDM {
		t.Errorf("writer-2 change lost: realtime.dm got (%v,%v)", rtDM, ok)
	}
}

func TestEmailWriteRejected(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}
	principal := newPrincipal(t, pool)
	_, err := svc.Set(context.Background(), principal, notifprefs.PrefsPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelEmail: {notifprefs.ReasonMention: true},
		},
	})
	if err == nil {
		t.Fatal("expected email-write rejected, got nil")
	}
}

func TestClearTagOverrideRestoresDefaults(t *testing.T) {
	pool := pgtest.Pool(t)
	svc := &notifprefs.Service{DB: pool}

	author := newPrincipal(t, pool)
	recipient := newPrincipal(t, pool)
	tag := newTag(t, pool, "eng", 0)
	post := newPost(t, pool, author, tag)

	setTagOverride(t, svc, recipient, tag, notifprefs.TagPatch{
		Channels: notifprefs.ChannelMatrix{
			notifprefs.ChannelPush: {notifprefs.ReasonMention: false},
		},
	})
	got := decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, time.Now())
	if got.Push {
		t.Fatalf("setup: push should be off after override; got %+v", got)
	}

	if err := svc.ClearTagOverride(context.Background(), recipient, tag); err != nil {
		t.Fatalf("ClearTagOverride: %v", err)
	}
	got = decide(t, svc, recipient, notifprefs.ReasonMention, "post", post, time.Now())
	if !got.Push {
		t.Errorf("after clear, push should default back on; got %+v", got)
	}
}

// Sanity-check that an empty matrix encodes to compact JSON, not "null".
func TestEncodeMatrixEmpty(t *testing.T) {
	bs, _ := json.Marshal(map[string]map[string]bool{})
	if string(bs) != "{}" {
		t.Errorf("empty matrix json: got %q, want {}", string(bs))
	}
}
