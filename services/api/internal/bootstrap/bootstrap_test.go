package bootstrap_test

import (
	"context"
	"testing"

	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/bootstrap"
	"github.com/bcnelson/pulse/services/api/internal/perm"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
)

func TestRunCreatesUserAndWorkspace(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()

	res, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email: "alice@example.com", DisplayName: "Alice",
		Password:      "alice-pw-123",
		WorkspaceName: "Acme",
	})
	if err != nil {
		t.Fatalf("bootstrap: %v", err)
	}
	if res.AlreadyDone {
		t.Fatal("expected fresh bootstrap, got AlreadyDone")
	}
	if res.PrincipalID == res.RootTagID {
		t.Errorf("principal and root-tag ids should differ")
	}
	if res.WorkspaceID == 0 {
		t.Errorf("workspace id should be non-zero")
	}

	// Login should now work.
	authSvc := &auth.Service{DB: pool}
	issued, principalID, err := authSvc.Login(ctx, "alice@example.com", "alice-pw-123", "test")
	if err != nil {
		t.Fatalf("login: %v", err)
	}
	if principalID != res.PrincipalID {
		t.Errorf("login principal: got %d want %d", principalID, res.PrincipalID)
	}
	if issued.Token == "" {
		t.Error("expected non-empty token")
	}

	// Bootstrap user is a server owner.
	permSvc := &perm.Service{DB: pool}
	owner, err := permSvc.IsServerOwner(ctx, res.PrincipalID)
	if err != nil {
		t.Fatalf("IsServerOwner: %v", err)
	}
	if !owner {
		t.Error("bootstrap user should be server_owner")
	}

	// And the bootstrap user should hold owner+cascade on the workspace root tag.
	bundle, _, err := permSvc.EffectiveOnTag(ctx, res.PrincipalID, res.RootTagID)
	if err != nil {
		t.Fatalf("effective: %v", err)
	}
	if bundle != perm.BundleOwner {
		t.Errorf("bundle: got %v want owner", bundle)
	}

	// A membership row exists for the bootstrap user in the workspace.
	var memberships int
	if err := pool.QueryRow(ctx, `
        SELECT count(*) FROM principal_workspace_memberships
         WHERE principal_id = $1 AND workspace_id = $2
    `, res.PrincipalID, res.WorkspaceID).Scan(&memberships); err != nil {
		t.Fatalf("count memberships: %v", err)
	}
	if memberships != 1 {
		t.Errorf("memberships: got %d want 1", memberships)
	}

	// workspace_config.display_name should match WorkspaceName, and the
	// root tag's display_name should match too.
	var wcName, tagName, tagSlug string
	if err := pool.QueryRow(ctx,
		`SELECT display_name FROM workspace_config WHERE id = $1`, res.WorkspaceID).Scan(&wcName); err != nil {
		t.Fatalf("read workspace_config: %v", err)
	}
	if err := pool.QueryRow(ctx,
		`SELECT slug, display_name FROM tags WHERE id = $1`, res.RootTagID).Scan(&tagSlug, &tagName); err != nil {
		t.Fatalf("read root tag: %v", err)
	}
	if wcName != "Acme" {
		t.Errorf("workspace_config display_name: got %q want Acme", wcName)
	}
	if tagName != "Acme" {
		t.Errorf("root tag display_name: got %q want Acme", tagName)
	}
	if tagSlug != "workspace" {
		t.Errorf("root tag slug: got %q want workspace", tagSlug)
	}
}

func TestRunIsIdempotent(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()
	in := bootstrap.Input{
		Email: "alice@example.com", DisplayName: "Alice",
		Password: "alice-pw-123", WorkspaceName: "Acme",
	}
	if _, err := bootstrap.Run(ctx, pool, in); err != nil {
		t.Fatalf("first run: %v", err)
	}
	// Second run with different inputs should still report AlreadyDone.
	res, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email: "bob@example.com", DisplayName: "Bob",
		Password: "bob-pw-123", WorkspaceName: "Beta",
	})
	if err != nil {
		t.Fatalf("second run: %v", err)
	}
	if !res.AlreadyDone {
		t.Errorf("expected AlreadyDone on second run")
	}

	// And bob should not have been created.
	var count int
	if err := pool.QueryRow(ctx,
		`SELECT count(*) FROM principals WHERE email = 'bob@example.com'`).Scan(&count); err != nil {
		t.Fatalf("count: %v", err)
	}
	if count != 0 {
		t.Errorf("bob got created on idempotent path")
	}
}

func TestRunValidatesInput(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()
	if _, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email: "", DisplayName: "Alice", Password: "x", WorkspaceName: "Acme",
	}); err == nil {
		t.Error("empty email should fail validation")
	}
	if _, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email: "alice@example.com", DisplayName: "Alice", Password: "x", WorkspaceName: "",
	}); err == nil {
		t.Error("empty workspace-name should fail validation")
	}
}
