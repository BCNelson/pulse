package graphql_test

import (
	"context"
	"net/http/httptest"
	"testing"
	"time"

	"github.com/bcnelson/pulse/services/api/internal/audit"
	"github.com/bcnelson/pulse/services/api/internal/auth"
	pulsegraphql "github.com/bcnelson/pulse/services/api/internal/graphql"
	"github.com/bcnelson/pulse/services/api/internal/notification"
	"github.com/bcnelson/pulse/services/api/internal/notifprefs"
	"github.com/bcnelson/pulse/services/api/internal/perm"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/push"
	"github.com/bcnelson/pulse/services/api/internal/tag"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// TestNotificationPreferencesEndToEnd round-trips the new query +
// mutations through the GraphQL handler against a real Postgres.
func TestNotificationPreferencesEndToEnd(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}

	alice := mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw-123")
	tags := &tag.Service{DB: pool}
	root, err := tags.Create(context.Background(), tag.CreateInput{
		Slug: "workspace", DisplayName: "Workspace", RootKind: tag.RootKindWorkspace,
	})
	if err != nil {
		t.Fatalf("create root: %v", err)
	}
	mustGrant(t, pool, root, alice, "owner", true)

	prefsSvc := &notifprefs.Service{DB: pool}
	resolver := &pulsegraphql.Resolver{
		DB:            pool,
		Auth:          authSvc,
		Perm:          &perm.Service{DB: pool},
		Tags:          tags,
		Audit:         &audit.Service{DB: pool},
		Notifications: &notification.Service{DB: pool},
		NotifPrefs:    prefsSvc,
		Push:          &push.Service{DB: pool},
	}
	ts := httptest.NewServer(buildM2Server(resolver, authSvc))
	t.Cleanup(ts.Close)
	tok := loginAs(t, ts.URL, "alice@example.com", "alice-pw-123")

	// 1) Defaults: everything on, no quiet hours, no snooze.
	resp := gqlPost(t, ts.URL, tok, `
        query {
          myNotificationPreferences {
            reasons { mention { inbox realtime push email } }
            quietHours { startMinuteOfDay endMinuteOfDay timezone mode }
            snoozedUntil
          }
        }`, nil)
	assertNoErrors(t, resp)
	if got := resp.path("data", "myNotificationPreferences", "reasons", "mention", "push"); got != true {
		t.Errorf("default mention.push: got %v want true", got)
	}
	if got := resp.path("data", "myNotificationPreferences", "quietHours"); got != nil {
		t.Errorf("default quietHours should be null, got %v", got)
	}

	// 2) Set mention.push=false → confirm it sticks; defaults remain on
	// for unstated cells.
	setResp := gqlPost(t, ts.URL, tok, `
        mutation {
          setNotificationPreferences(input:{
            reasons:{ mention:{ push:false } }
          }) {
            reasons { mention { inbox realtime push email } dm { push } }
          }
        }`, nil)
	assertNoErrors(t, setResp)
	if got := setResp.path("data", "setNotificationPreferences", "reasons", "mention", "push"); got != false {
		t.Errorf("after set, mention.push: got %v want false", got)
	}
	if got := setResp.path("data", "setNotificationPreferences", "reasons", "mention", "realtime"); got != true {
		t.Errorf("after sparse set, mention.realtime should remain on: got %v", got)
	}
	if got := setResp.path("data", "setNotificationPreferences", "reasons", "dm", "push"); got != true {
		t.Errorf("dm.push (untouched) should remain on: got %v", got)
	}

	// 3) Email writes rejected.
	emailResp := gqlPost(t, ts.URL, tok, `
        mutation {
          setNotificationPreferences(input:{
            reasons:{ mention:{ email:true } }
          }) {
            reasons { mention { email } }
          }
        }`, nil)
	if errs, _ := emailResp.path("errors").([]any); len(errs) == 0 {
		t.Errorf("expected error rejecting email write, got nil")
	}

	// 4) Snooze round-trip.
	until := time.Now().Add(2 * time.Hour).UTC().Format(time.RFC3339Nano)
	snoozeResp := gqlPost(t, ts.URL, tok, `
        mutation($u: Time!){
          snoozeNotifications(until:$u) { snoozedUntil }
        }`, map[string]any{"u": until})
	assertNoErrors(t, snoozeResp)
	if got := snoozeResp.path("data", "snoozeNotifications", "snoozedUntil"); got == nil {
		t.Errorf("snoozedUntil should be set, got nil")
	}

	cancelResp := gqlPost(t, ts.URL, tok, `
        mutation { cancelSnooze { snoozedUntil } }`, nil)
	assertNoErrors(t, cancelResp)
	if got := cancelResp.path("data", "cancelSnooze", "snoozedUntil"); got != nil {
		t.Errorf("after cancel, snoozedUntil should be null, got %v", got)
	}

	// 5) Tag override round-trip + cascade/force_mute/bypass_dnd.
	setOverride := gqlPost(t, ts.URL, tok, `
        mutation($t:ID!){
          setTagNotificationOverride(input:{
            tagId:$t,
            cascade:true,
            forceMute:false,
            bypassDnd:true,
            reasons:{ mention:{ push:false } }
          }) {
            tag { id }
            cascade forceMute bypassDnd
            reasons { mention { push } }
          }
        }`, map[string]any{"t": ids.FormatID(root)})
	assertNoErrors(t, setOverride)
	if got := setOverride.path("data", "setTagNotificationOverride", "bypassDnd"); got != true {
		t.Errorf("bypassDnd: got %v want true", got)
	}

	listResp := gqlPost(t, ts.URL, tok, `
        query { myTagNotificationOverrides { tag{ id } cascade } }`, nil)
	assertNoErrors(t, listResp)
	if edges, _ := listResp.path("data", "myTagNotificationOverrides").([]any); len(edges) != 1 {
		t.Errorf("expected 1 override row, got %d", len(edges))
	}

	clearResp := gqlPost(t, ts.URL, tok, `
        mutation($t:ID!){ clearTagNotificationOverride(tagId:$t) }`,
		map[string]any{"t": ids.FormatID(root)})
	assertNoErrors(t, clearResp)
	if got := clearResp.path("data", "clearTagNotificationOverride"); got != true {
		t.Errorf("clear should return true, got %v", got)
	}

	// 6) Devices: register two via the existing mutation, then verify
	// myDevices, setDevicePushPrefs round-trip, rename, and unregister.
	regResp := gqlPost(t, ts.URL, tok, `
        mutation { registerDeviceToken(token:"tok-phone", platform:IOS) }`, nil)
	assertNoErrors(t, regResp)
	regResp2 := gqlPost(t, ts.URL, tok, `
        mutation { registerDeviceToken(token:"tok-laptop", platform:WEB) }`, nil)
	assertNoErrors(t, regResp2)

	devResp := gqlPost(t, ts.URL, tok, `
        query { myDevices { id displayName platform pushEnabled pushFilter { mention dm } } }`, nil)
	assertNoErrors(t, devResp)
	devices, _ := devResp.path("data", "myDevices").([]any)
	if len(devices) != 2 {
		t.Fatalf("expected 2 devices, got %d", len(devices))
	}
	first, _ := devices[0].(map[string]any)
	deviceID := first["id"].(string)

	prefResp := gqlPost(t, ts.URL, tok, `
        mutation($d:ID!){
          setDevicePushPrefs(input:{ deviceId:$d, pushFilter:{ mention:false } }) {
            pushFilter { mention dm }
          }
        }`, map[string]any{"d": deviceID})
	assertNoErrors(t, prefResp)
	if got := prefResp.path("data", "setDevicePushPrefs", "pushFilter", "mention"); got != false {
		t.Errorf("mention filter: got %v want false", got)
	}
	if got := prefResp.path("data", "setDevicePushPrefs", "pushFilter", "dm"); got != true {
		t.Errorf("dm filter (untouched) should default true: got %v", got)
	}

	renameResp := gqlPost(t, ts.URL, tok, `
        mutation($d:ID!){ renameDevice(deviceId:$d, displayName:"Brad's iPhone"){ displayName } }`,
		map[string]any{"d": deviceID})
	assertNoErrors(t, renameResp)
	if got := renameResp.path("data", "renameDevice", "displayName"); got != "Brad's iPhone" {
		t.Errorf("rename: got %v", got)
	}

	unregResp := gqlPost(t, ts.URL, tok, `
        mutation($d:ID!){ unregisterDevice(deviceId:$d) }`,
		map[string]any{"d": deviceID})
	assertNoErrors(t, unregResp)
	if got := unregResp.path("data", "unregisterDevice"); got != true {
		t.Errorf("unregister: got %v want true", got)
	}

	postUnreg := gqlPost(t, ts.URL, tok, `query { myDevices { id } }`, nil)
	assertNoErrors(t, postUnreg)
	if devs, _ := postUnreg.path("data", "myDevices").([]any); len(devs) != 1 {
		t.Errorf("after unregister: expected 1 device, got %d", len(devs))
	}
}

// TestNotificationPreferencesIsolation confirms one user cannot read or
// write another user's prefs.
func TestNotificationPreferencesIsolation(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}
	prefsSvc := &notifprefs.Service{DB: pool}

	_ = mustSeedUser(t, pool, authSvc, "alice@example.com", "Alice", "alice-pw-123")
	_ = mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw-123")

	resolver := &pulsegraphql.Resolver{
		DB:         pool,
		Auth:       authSvc,
		Perm:       &perm.Service{DB: pool},
		Tags:       &tag.Service{DB: pool},
		Audit:      &audit.Service{DB: pool},
		NotifPrefs: prefsSvc,
		Push:       &push.Service{DB: pool},
	}
	ts := httptest.NewServer(buildM2Server(resolver, authSvc))
	t.Cleanup(ts.Close)
	aliceTok := loginAs(t, ts.URL, "alice@example.com", "alice-pw-123")
	bobTok := loginAs(t, ts.URL, "bob@example.com", "bob-pw-123")

	// Alice sets a pref.
	_ = gqlPost(t, ts.URL, aliceTok, `
        mutation { setNotificationPreferences(input:{ reasons:{ mention:{ push:false } } }) { reasons { mention { push } } } }`,
		nil)
	// Bob sees his own defaults — Alice's pref didn't leak.
	bobResp := gqlPost(t, ts.URL, bobTok, `
        query { myNotificationPreferences { reasons { mention { push } } } }`, nil)
	assertNoErrors(t, bobResp)
	if got := bobResp.path("data", "myNotificationPreferences", "reasons", "mention", "push"); got != true {
		t.Errorf("Bob's mention.push should still be default-on; got %v", got)
	}
}
