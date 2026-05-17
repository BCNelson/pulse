package graphql_test

import (
	"context"
	"net/http/httptest"
	"testing"

	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/bootstrap"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// TestMultiTenantWorkspaceGraphQL exercises createWorkspace, the
// server-owner gate, Viewer.workspaces, Tag.workspace, and the
// computePath strip rule end-to-end.
func TestMultiTenantWorkspaceGraphQL(t *testing.T) {
	pool := pgtest.Pool(t)
	authSvc := &auth.Service{DB: pool}
	ctx := context.Background()

	// Bootstrap the server owner + first workspace (Acme).
	bootRes, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email:         "owner@example.com",
		DisplayName:   "Owner",
		Password:      "owner-pw-12345",
		WorkspaceName: "Acme",
	})
	if err != nil {
		t.Fatalf("bootstrap: %v", err)
	}

	server := buildServer(pool, authSvc)
	ts := httptest.NewServer(server)
	t.Cleanup(ts.Close)

	ownerTok := loginAs(t, ts.URL, "owner@example.com", "owner-pw-12345")

	// Viewer.workspaces should list exactly the Acme membership.
	resp := gqlPost(t, ts.URL, ownerTok, `
        query {
          viewer { id workspaces { id displayName myAccess } isServerOwner }
        }`, nil)
	assertNoErrors(t, resp)
	wss := resp.path("data", "viewer", "workspaces").([]any)
	if len(wss) != 1 {
		t.Fatalf("viewer.workspaces: got %d want 1", len(wss))
	}
	ws := wss[0].(map[string]any)
	if got, want := ws["displayName"].(string), "Acme"; got != want {
		t.Errorf("workspace[0].displayName: got %q want %q", got, want)
	}
	if got, want := ws["myAccess"].(string), "OWNER"; got != want {
		t.Errorf("workspace[0].myAccess: got %q want %q", got, want)
	}
	if !resp.path("data", "viewer", "isServerOwner").(bool) {
		t.Error("bootstrap user should be server_owner")
	}

	// Seed a non-server-owner member (bob). Members are not implicitly
	// added to any workspace — must be enrolled explicitly.
	bobID := mustSeedUser(t, pool, authSvc, "bob@example.com", "Bob", "bob-pw-12345")
	bobTok := loginAs(t, ts.URL, "bob@example.com", "bob-pw-12345")

	// Bob is not a server owner; createWorkspace must fail.
	resp = gqlPost(t, ts.URL, bobTok, `
        mutation { createWorkspace(input:{displayName:"Beta"}) { id displayName } }`, nil)
	if errs := resp.body["errors"]; errs == nil {
		t.Error("bob (non-server-owner) should not be able to createWorkspace")
	}

	// Owner creates Beta.
	resp = gqlPost(t, ts.URL, ownerTok, `
        mutation { createWorkspace(input:{displayName:"Beta"}) {
          id displayName rootTag { id slug }
        } }`, nil)
	assertNoErrors(t, resp)
	betaID := resp.path("data", "createWorkspace", "id").(string)
	if got, want := resp.path("data", "createWorkspace", "displayName").(string), "Beta"; got != want {
		t.Errorf("createWorkspace.displayName: got %q want %q", got, want)
	}
	if got, want := resp.path("data", "createWorkspace", "rootTag", "slug").(string), "workspace"; got != want {
		t.Errorf("createWorkspace.rootTag.slug: got %q want %q (sentinel)", got, want)
	}

	// Owner now has TWO workspaces (Acme from bootstrap + Beta from
	// createWorkspace, which auto-enrolls the creator).
	resp = gqlPost(t, ts.URL, ownerTok, `query { viewer { workspaces { displayName } } }`, nil)
	assertNoErrors(t, resp)
	if got := len(resp.path("data", "viewer", "workspaces").([]any)); got != 2 {
		t.Errorf("owner workspaces: got %d want 2", got)
	}

	// Bob has no workspaces until explicitly added.
	resp = gqlPost(t, ts.URL, bobTok, `query { viewer { workspaces { displayName } } }`, nil)
	assertNoErrors(t, resp)
	if got := len(resp.path("data", "viewer", "workspaces").([]any)); got != 0 {
		t.Errorf("bob workspaces before add: got %d want 0", got)
	}

	// Owner adds Bob to Beta.
	resp = gqlPost(t, ts.URL, ownerTok, `
        mutation($w:ID!,$p:ID!){ addWorkspaceMember(input:{workspaceId:$w, principalId:$p}) {
          id members { id displayName }
        } }`, map[string]any{"w": betaID, "p": ids.FormatID(bobID)})
	assertNoErrors(t, resp)

	// Bob now sees exactly Beta.
	resp = gqlPost(t, ts.URL, bobTok, `query { viewer { workspaces { displayName } } }`, nil)
	assertNoErrors(t, resp)
	bobWss := resp.path("data", "viewer", "workspaces").([]any)
	if len(bobWss) != 1 {
		t.Errorf("bob workspaces after add: got %d want 1", len(bobWss))
	} else if got, want := bobWss[0].(map[string]any)["displayName"].(string), "Beta"; got != want {
		t.Errorf("bob workspace[0].displayName: got %q want %q", got, want)
	}

	// updateWorkspace by owner.
	resp = gqlPost(t, ts.URL, ownerTok, `
        mutation($id:ID!){ updateWorkspace(input:{id:$id, displayName:"Beta Inc"}) {
          displayName retentionWindowDays
        } }`, map[string]any{"id": betaID})
	assertNoErrors(t, resp)
	if got, want := resp.path("data", "updateWorkspace", "displayName").(string), "Beta Inc"; got != want {
		t.Errorf("updateWorkspace.displayName: got %q want %q", got, want)
	}

	// updateWorkspace by non-admin bob fails (only a member, not an owner).
	resp = gqlPost(t, ts.URL, bobTok, `
        mutation($id:ID!){ updateWorkspace(input:{id:$id, displayName:"Hacked"}) { displayName } }
    `, map[string]any{"id": betaID})
	if resp.body["errors"] == nil {
		t.Error("bob should not be able to updateWorkspace")
	}

	// computePath strip: Tag.path on the workspace root returns empty
	// string (the only segment is the workspace-root sentinel, which is
	// elided).
	rootIDStr := ids.FormatID(bootRes.RootTagID)
	resp = gqlPost(t, ts.URL, ownerTok, `query($id:ID!){ tag(id:$id) { path rootKind } }`,
		map[string]any{"id": rootIDStr})
	assertNoErrors(t, resp)
	if got := resp.path("data", "tag", "path").(string); got != "" {
		t.Errorf("workspace root Tag.path: got %q want empty (stripped)", got)
	}
	if got, want := resp.path("data", "tag", "rootKind").(string), "WORKSPACE"; got != want {
		t.Errorf("workspace root rootKind: got %q want %q", got, want)
	}
}
