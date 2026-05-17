// Package bootstrap creates the server's first user (server owner) and
// an initial workspace. Run once on a fresh deployment. Idempotent: if
// any active user already exists, the call is a no-op (so startup hooks
// can call it safely).
//
// This solves the chicken-and-egg problem in the GraphQL surface: the
// only way to create a principal or workspace is through grants from an
// authenticated caller, but there's no caller until someone exists. We
// sidestep GraphQL and write directly, then exit — the resulting user
// logs in normally and uses the GraphQL surface from there.
package bootstrap

import (
	"context"
	"errors"
	"fmt"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/tag"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// Input describes the seed. All fields are required.
type Input struct {
	Email         string
	DisplayName   string
	Password      string
	WorkspaceName string // display name for the initial workspace
}

// Result reports what was created. All ids are zero on the no-op path
// (when bootstrap was already done).
type Result struct {
	PrincipalID int64
	WorkspaceID int64
	RootTagID   int64
	AlreadyDone bool
}

var ErrInvalidInput = errors.New("bootstrap: missing required fields")

// Run seeds the server. Idempotent: if any active user already exists
// the call returns AlreadyDone=true without modifying state.
func Run(ctx context.Context, pool *pgxpool.Pool, in Input) (*Result, error) {
	if err := validate(in); err != nil {
		return nil, err
	}

	var existing int
	if err := pool.QueryRow(ctx,
		`SELECT count(*) FROM principals WHERE kind = 'user' AND status = 'active'`).
		Scan(&existing); err != nil {
		return nil, fmt.Errorf("count users: %w", err)
	}
	if existing > 0 {
		return &Result{AlreadyDone: true}, nil
	}

	hash, err := auth.HashPassword(in.Password)
	if err != nil {
		return nil, fmt.Errorf("hash password: %w", err)
	}

	tx, err := pool.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return nil, fmt.Errorf("begin: %w", err)
	}
	defer func() { _ = tx.Rollback(ctx) }()

	principalID := ids.New(ids.KindUser)
	uri := "local://principals/" + ids.FormatID(principalID)
	if _, err := tx.Exec(ctx, `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email, server_owner)
        VALUES ($1, 'user', 'active', $2, $3, $4, TRUE)
    `, principalID, uri, in.DisplayName, strings.ToLower(in.Email)); err != nil {
		return nil, fmt.Errorf("insert principal: %w", err)
	}
	if _, err := tx.Exec(ctx, `
        INSERT INTO user_credentials (principal_id, password_hash) VALUES ($1, $2)
    `, principalID, hash); err != nil {
		return nil, fmt.Errorf("insert credential: %w", err)
	}

	// Workspace root tag. Sentinel slug 'workspace' — the workspace's
	// real name lives in display_name and workspace_config.display_name.
	rootTagID := ids.New(ids.KindTag)
	if _, err := tx.Exec(ctx, `
        INSERT INTO tags (id, parent_id, slug, display_name, root_kind, defaults)
        VALUES ($1, NULL, 'workspace', $2, $3, '{}')
    `, rootTagID, in.WorkspaceName, tag.RootKindWorkspace); err != nil {
		return nil, fmt.Errorf("insert workspace root tag: %w", err)
	}
	// Self-edge at depth 0 (mirrors tag.Service.Create).
	if _, err := tx.Exec(ctx,
		`INSERT INTO tag_closure (ancestor_id, descendant_id, depth) VALUES ($1, $1, 0)`,
		rootTagID); err != nil {
		return nil, fmt.Errorf("insert closure: %w", err)
	}

	// workspace_config row pointing at the root tag.
	var workspaceID int64
	if err := tx.QueryRow(ctx, `
        INSERT INTO workspace_config (display_name, root_tag_id)
        VALUES ($1, $2)
        RETURNING id
    `, in.WorkspaceName, rootTagID).Scan(&workspaceID); err != nil {
		return nil, fmt.Errorf("insert workspace_config: %w", err)
	}

	// Grant the bootstrap user OWNER on the workspace root with cascade.
	if _, err := tx.Exec(ctx, `
        INSERT INTO tag_grants (tag_id, principal_id, bundle, cascade, granted_by)
        VALUES ($1, $2, 'owner', TRUE, $2)
    `, rootTagID, principalID); err != nil {
		return nil, fmt.Errorf("insert grant: %w", err)
	}

	// Membership.
	if _, err := tx.Exec(ctx, `
        INSERT INTO principal_workspace_memberships (principal_id, workspace_id)
        VALUES ($1, $2)
    `, principalID, workspaceID); err != nil {
		return nil, fmt.Errorf("insert membership: %w", err)
	}

	// Audit the action — acting and effective both equal the new principal
	// since they're the only one on the server.
	if _, err := tx.Exec(ctx, `
        INSERT INTO audit_events (acting_id, effective_id, action, target_type, target_id, reason)
        VALUES ($1, $1, 'workspace.bootstrap', 'principal', $1, 'first-user bootstrap')
    `, principalID); err != nil {
		return nil, fmt.Errorf("audit: %w", err)
	}

	if err := tx.Commit(ctx); err != nil {
		return nil, fmt.Errorf("commit: %w", err)
	}
	return &Result{
		PrincipalID: principalID,
		WorkspaceID: workspaceID,
		RootTagID:   rootTagID,
	}, nil
}

func validate(in Input) error {
	if strings.TrimSpace(in.Email) == "" ||
		strings.TrimSpace(in.DisplayName) == "" ||
		strings.TrimSpace(in.Password) == "" ||
		strings.TrimSpace(in.WorkspaceName) == "" {
		return ErrInvalidInput
	}
	return nil
}
