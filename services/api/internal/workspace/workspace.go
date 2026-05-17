// Package workspace owns multi-tenant workspace CRUD. A workspace is a
// row in workspace_config paired with a sentinel-slug root tag in the
// tags table; the two are linked by workspace_config.root_tag_id and kept
// in sync (display_name mirrors between them).
//
// Workspaces are created by server owners. Members are added by server
// owners or by workspace owners (OWNER+cascade grant on the root tag).
// All other tag operations within a workspace go through the existing
// tag.Service and perm.Service paths — workspace_config is metadata, not
// a new permission surface.
package workspace

import (
	"context"
	"errors"
	"fmt"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/bcnelson/pulse/services/api/internal/perm"
	"github.com/bcnelson/pulse/services/api/internal/tag"
)

var (
	ErrNotFound      = errors.New("workspace: not found")
	ErrInvalidInput  = errors.New("workspace: invalid input")
	ErrNotAuthorized = errors.New("workspace: not authorized")
	ErrAlreadyMember = errors.New("workspace: principal already a member")
	ErrNotMember     = errors.New("workspace: principal is not a member")
)

// Service exposes workspace CRUD plus membership management.
type Service struct {
	DB   *pgxpool.Pool
	Perm *perm.Service
}

// Workspace is a single row in workspace_config plus its root-tag id.
type Workspace struct {
	ID                  int64
	DisplayName         string
	RetentionWindowDays int
	RootTagID           int64
}

// Create issues a new workspace on behalf of caller. Caller must be a
// server owner. Atomically: insert workspace_config row, insert the
// root tag, insert closure self-edge, grant caller OWNER+cascade, and
// insert a membership row.
func (s *Service) Create(ctx context.Context, caller int64, displayName string) (*Workspace, error) {
	displayName = strings.TrimSpace(displayName)
	if displayName == "" {
		return nil, ErrInvalidInput
	}
	ok, err := s.Perm.IsServerOwner(ctx, caller)
	if err != nil {
		return nil, err
	}
	if !ok {
		return nil, ErrNotAuthorized
	}

	var ws Workspace
	err = s.runInTx(ctx, func(tx pgx.Tx) error {
		row := tx.QueryRow(ctx, `
            INSERT INTO tags (parent_id, slug, display_name, root_kind, defaults)
            VALUES (NULL, 'workspace', $1, $2, '{}')
            RETURNING id
        `, displayName, tag.RootKindWorkspace)
		if err := row.Scan(&ws.RootTagID); err != nil {
			return fmt.Errorf("insert root tag: %w", err)
		}
		if _, err := tx.Exec(ctx,
			`INSERT INTO tag_closure (ancestor_id, descendant_id, depth) VALUES ($1, $1, 0)`,
			ws.RootTagID); err != nil {
			return fmt.Errorf("insert closure self-edge: %w", err)
		}
		row = tx.QueryRow(ctx, `
            INSERT INTO workspace_config (display_name, root_tag_id)
            VALUES ($1, $2)
            RETURNING id, retention_window_days
        `, displayName, ws.RootTagID)
		if err := row.Scan(&ws.ID, &ws.RetentionWindowDays); err != nil {
			return fmt.Errorf("insert workspace_config: %w", err)
		}
		if _, err := tx.Exec(ctx, `
            INSERT INTO tag_grants (tag_id, principal_id, bundle, cascade, granted_by)
            VALUES ($1, $2, 'owner', TRUE, $2)
        `, ws.RootTagID, caller); err != nil {
			return fmt.Errorf("insert owner grant: %w", err)
		}
		if _, err := tx.Exec(ctx, `
            INSERT INTO principal_workspace_memberships (principal_id, workspace_id)
            VALUES ($1, $2)
        `, caller, ws.ID); err != nil {
			return fmt.Errorf("insert membership: %w", err)
		}
		ws.DisplayName = displayName
		return nil
	})
	if err != nil {
		return nil, err
	}
	return &ws, nil
}

// Update mutates an existing workspace's display_name and/or retention.
// Caller must be a server owner or hold OWNER on the workspace root tag.
// When display_name changes, the root tag's display_name is mirrored.
func (s *Service) Update(ctx context.Context, caller, workspaceID int64, displayName *string, retentionDays *int) (*Workspace, error) {
	if displayName == nil && retentionDays == nil {
		return s.Get(ctx, workspaceID)
	}
	if displayName != nil {
		trimmed := strings.TrimSpace(*displayName)
		if trimmed == "" {
			return nil, ErrInvalidInput
		}
		displayName = &trimmed
	}

	var rootTagID int64
	if err := s.DB.QueryRow(ctx,
		`SELECT root_tag_id FROM workspace_config WHERE id = $1`, workspaceID).Scan(&rootTagID); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil, ErrNotFound
		}
		return nil, fmt.Errorf("load workspace: %w", err)
	}
	if err := s.requireAdmin(ctx, caller, rootTagID); err != nil {
		return nil, err
	}

	err := s.runInTx(ctx, func(tx pgx.Tx) error {
		if displayName != nil && retentionDays != nil {
			if _, err := tx.Exec(ctx, `
                UPDATE workspace_config
                   SET display_name = $1, retention_window_days = $2, updated_at = now()
                 WHERE id = $3
            `, *displayName, *retentionDays, workspaceID); err != nil {
				return err
			}
		} else if displayName != nil {
			if _, err := tx.Exec(ctx, `
                UPDATE workspace_config SET display_name = $1, updated_at = now() WHERE id = $2
            `, *displayName, workspaceID); err != nil {
				return err
			}
		} else {
			if _, err := tx.Exec(ctx, `
                UPDATE workspace_config SET retention_window_days = $1, updated_at = now() WHERE id = $2
            `, *retentionDays, workspaceID); err != nil {
				return err
			}
		}
		if displayName != nil {
			if _, err := tx.Exec(ctx, `
                UPDATE tags SET display_name = $1 WHERE id = $2
            `, *displayName, rootTagID); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		return nil, fmt.Errorf("update workspace: %w", err)
	}
	return s.Get(ctx, workspaceID)
}

// Get returns the workspace by id. No permission check — caller-side
// authorization is via membership / tag visibility.
func (s *Service) Get(ctx context.Context, workspaceID int64) (*Workspace, error) {
	var ws Workspace
	err := s.DB.QueryRow(ctx, `
        SELECT id, display_name, retention_window_days, root_tag_id
          FROM workspace_config WHERE id = $1
    `, workspaceID).Scan(&ws.ID, &ws.DisplayName, &ws.RetentionWindowDays, &ws.RootTagID)
	if err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil, ErrNotFound
		}
		return nil, fmt.Errorf("load workspace: %w", err)
	}
	return &ws, nil
}

// ListForPrincipal returns every workspace the principal is a member of,
// ordered by joined_at ascending.
func (s *Service) ListForPrincipal(ctx context.Context, principal int64) ([]Workspace, error) {
	rows, err := s.DB.Query(ctx, `
        SELECT wc.id, wc.display_name, wc.retention_window_days, wc.root_tag_id
          FROM workspace_config wc
          JOIN principal_workspace_memberships m ON m.workspace_id = wc.id
         WHERE m.principal_id = $1
         ORDER BY m.joined_at ASC
    `, principal)
	if err != nil {
		return nil, fmt.Errorf("list workspaces: %w", err)
	}
	defer rows.Close()

	var out []Workspace
	for rows.Next() {
		var ws Workspace
		if err := rows.Scan(&ws.ID, &ws.DisplayName, &ws.RetentionWindowDays, &ws.RootTagID); err != nil {
			return nil, fmt.Errorf("scan workspace: %w", err)
		}
		out = append(out, ws)
	}
	return out, rows.Err()
}

// MembersOf returns the principals currently a member of workspaceID.
func (s *Service) MembersOf(ctx context.Context, workspaceID int64) ([]int64, error) {
	rows, err := s.DB.Query(ctx, `
        SELECT principal_id FROM principal_workspace_memberships
         WHERE workspace_id = $1 ORDER BY joined_at ASC
    `, workspaceID)
	if err != nil {
		return nil, fmt.Errorf("list members: %w", err)
	}
	defer rows.Close()
	var out []int64
	for rows.Next() {
		var id int64
		if err := rows.Scan(&id); err != nil {
			return nil, err
		}
		out = append(out, id)
	}
	return out, rows.Err()
}

// AddMember inserts a membership row. Caller must be server owner or
// workspace owner.
func (s *Service) AddMember(ctx context.Context, caller, workspaceID, principal int64) error {
	rootTagID, err := s.rootTagID(ctx, workspaceID)
	if err != nil {
		return err
	}
	if err := s.requireAdmin(ctx, caller, rootTagID); err != nil {
		return err
	}
	tag, err := s.DB.Exec(ctx, `
        INSERT INTO principal_workspace_memberships (principal_id, workspace_id)
        VALUES ($1, $2) ON CONFLICT DO NOTHING
    `, principal, workspaceID)
	if err != nil {
		return fmt.Errorf("insert membership: %w", err)
	}
	if tag.RowsAffected() == 0 {
		return ErrAlreadyMember
	}
	return nil
}

// RemoveMember deletes a membership row. Caller must be server owner or
// workspace owner. Does not remove tag_grants — those expire naturally
// when the user loses tag access, but a caller may want to revoke them
// explicitly via the perm service.
func (s *Service) RemoveMember(ctx context.Context, caller, workspaceID, principal int64) error {
	rootTagID, err := s.rootTagID(ctx, workspaceID)
	if err != nil {
		return err
	}
	if err := s.requireAdmin(ctx, caller, rootTagID); err != nil {
		return err
	}
	tag, err := s.DB.Exec(ctx, `
        DELETE FROM principal_workspace_memberships
         WHERE principal_id = $1 AND workspace_id = $2
    `, principal, workspaceID)
	if err != nil {
		return fmt.Errorf("delete membership: %w", err)
	}
	if tag.RowsAffected() == 0 {
		return ErrNotMember
	}
	return nil
}

// IsMember reports whether principal currently belongs to workspaceID.
func (s *Service) IsMember(ctx context.Context, principal, workspaceID int64) (bool, error) {
	var ok bool
	err := s.DB.QueryRow(ctx, `
        SELECT EXISTS (
          SELECT 1 FROM principal_workspace_memberships
           WHERE principal_id = $1 AND workspace_id = $2
        )
    `, principal, workspaceID).Scan(&ok)
	if err != nil {
		return false, fmt.Errorf("query membership: %w", err)
	}
	return ok, nil
}

func (s *Service) rootTagID(ctx context.Context, workspaceID int64) (int64, error) {
	var id int64
	err := s.DB.QueryRow(ctx,
		`SELECT root_tag_id FROM workspace_config WHERE id = $1`, workspaceID).Scan(&id)
	if err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return 0, ErrNotFound
		}
		return 0, fmt.Errorf("load workspace root: %w", err)
	}
	return id, nil
}

// requireAdmin returns nil iff caller is a server owner OR holds OWNER on
// rootTagID. Used by mutations that manage workspace metadata or members.
func (s *Service) requireAdmin(ctx context.Context, caller, rootTagID int64) error {
	owner, err := s.Perm.IsServerOwner(ctx, caller)
	if err != nil {
		return err
	}
	if owner {
		return nil
	}
	bundle, _, err := s.Perm.EffectiveOnTag(ctx, caller, rootTagID)
	if err != nil {
		return err
	}
	if bundle == perm.BundleOwner {
		return nil
	}
	return ErrNotAuthorized
}

func (s *Service) runInTx(ctx context.Context, fn func(pgx.Tx) error) error {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return fmt.Errorf("begin: %w", err)
	}
	defer func() { _ = tx.Rollback(ctx) }()
	if err := fn(tx); err != nil {
		return err
	}
	return tx.Commit(ctx)
}
