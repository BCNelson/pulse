// Workspace-related helpers used by the schema resolvers. Mutation
// bodies live in schema.resolvers.go (gqlgen owns that file); helpers
// stay here so regeneration doesn't shuffle them around.
package graphql

import (
	"context"
	"errors"
	"fmt"

	"github.com/jackc/pgx/v5"

	"github.com/bcnelson/pulse/services/api/internal/auth"
	"github.com/bcnelson/pulse/services/api/internal/graphql/model"
	"github.com/bcnelson/pulse/services/api/internal/perm"
	"github.com/bcnelson/pulse/services/api/internal/workspace"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

// workspaceRow mirrors the workspace_config table columns we render.
type workspaceRow struct {
	id                  int64
	displayName         string
	retentionWindowDays int
	rootTagID           int64
}

// loadWorkspace fetches a workspace by id and shapes the model. The
// rootTag field is loaded via loadTagShallow so children/perms are
// resolved lazily. Returns nil, nil if the viewer cannot see the
// workspace (no membership AND not a server owner).
func (r *Resolver) loadWorkspace(ctx context.Context, id int64) (*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, nil
	}

	row, err := r.fetchWorkspaceRow(ctx, id)
	if err != nil {
		return nil, err
	}
	if row == nil {
		return nil, nil
	}

	// Visibility: viewer must be a member OR a server owner.
	visible, err := r.canSeeWorkspace(ctx, identity.EffectiveID, id)
	if err != nil {
		return nil, err
	}
	if !visible {
		return nil, nil
	}

	return r.shapeWorkspace(ctx, row)
}

// fetchWorkspaceRow reads workspace_config without visibility check.
// Returns nil, nil for ErrNoRows so callers can decide how to respond.
func (r *Resolver) fetchWorkspaceRow(ctx context.Context, id int64) (*workspaceRow, error) {
	var row workspaceRow
	err := r.DB.QueryRow(ctx, `
        SELECT id, display_name, retention_window_days, root_tag_id
          FROM workspace_config WHERE id = $1
    `, id).Scan(&row.id, &row.displayName, &row.retentionWindowDays, &row.rootTagID)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, nil
	}
	if err != nil {
		return nil, fmt.Errorf("load workspace: %w", err)
	}
	return &row, nil
}

// canSeeWorkspace reports whether principal can read this workspace's
// metadata. Membership OR server-owner status is sufficient.
func (r *Resolver) canSeeWorkspace(ctx context.Context, principal, workspaceID int64) (bool, error) {
	member, err := r.Workspaces.IsMember(ctx, principal, workspaceID)
	if err != nil {
		return false, err
	}
	if member {
		return true, nil
	}
	return r.Perm.IsServerOwner(ctx, principal)
}

// shapeWorkspace builds a model.Workspace from a fetched row. The
// rootTag is loaded with loadTagShallow; nil rootTag aborts (a workspace
// without a root tag is a schema violation).
func (r *Resolver) shapeWorkspace(ctx context.Context, row *workspaceRow) (*model.Workspace, error) {
	rt, err := r.loadTagShallow(ctx, row.rootTagID)
	if err != nil {
		return nil, err
	}
	if rt == nil {
		return nil, fmt.Errorf("workspace %d has no visible root tag", row.id)
	}
	return &model.Workspace{
		ID:                  ids.FormatID(row.id),
		DisplayName:         row.displayName,
		RetentionWindowDays: row.retentionWindowDays,
		RootTag:             rt,
	}, nil
}

// workspaceForTag returns the workspace that contains tagID by walking
// the closure to its workspace-root ancestor. Returns nil, nil if the
// tag's root is a user-root (or any non-workspace root).
func (r *Resolver) workspaceForTag(ctx context.Context, tagID int64) (*model.Workspace, error) {
	var wsID int64
	err := r.DB.QueryRow(ctx, `
        SELECT wc.id
          FROM tag_closure c
          JOIN tags t ON t.id = c.ancestor_id
          JOIN workspace_config wc ON wc.root_tag_id = t.id
         WHERE c.descendant_id = $1
         LIMIT 1
    `, tagID).Scan(&wsID)
	if errors.Is(err, pgx.ErrNoRows) {
		return nil, nil
	}
	if err != nil {
		return nil, fmt.Errorf("resolve workspace for tag: %w", err)
	}
	return r.loadWorkspace(ctx, wsID)
}

// viewerWorkspaceMyAccess returns the viewer's bundle on the workspace's
// root tag with cascade applied. Used by Workspace.myAccess.
func (r *Resolver) viewerWorkspaceMyAccess(ctx context.Context, ws *model.Workspace) (*model.PermissionBundle, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, nil
	}
	wsID, err := ids.ParseAs(ids.KindWorkspace, ws.ID)
	if err != nil {
		return nil, fmt.Errorf("invalid workspace id: %w", err)
	}
	row, err := r.fetchWorkspaceRow(ctx, wsID)
	if err != nil || row == nil {
		return nil, err
	}
	bundle, _, err := r.Perm.EffectiveOnTag(ctx, identity.EffectiveID, row.rootTagID)
	if err != nil {
		return nil, err
	}
	if bundle == perm.BundleNone {
		return nil, nil
	}
	out := mapBundleDBToGQL(bundle)
	return &out, nil
}

// workspaceMembers returns the workspace's members as Principal models.
// Non-members see an empty list (the resolver layer enforces visibility).
func (r *Resolver) workspaceMembers(ctx context.Context, ws *model.Workspace) ([]model.Principal, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, nil
	}
	wsID, err := ids.ParseAs(ids.KindWorkspace, ws.ID)
	if err != nil {
		return nil, fmt.Errorf("invalid workspace id: %w", err)
	}
	visible, err := r.canSeeWorkspace(ctx, identity.EffectiveID, wsID)
	if err != nil {
		return nil, err
	}
	if !visible {
		return []model.Principal{}, nil
	}
	ids64, err := r.Workspaces.MembersOf(ctx, wsID)
	if err != nil {
		return nil, err
	}
	out := make([]model.Principal, 0, len(ids64))
	for _, id := range ids64 {
		p, err := r.loadPrincipalIface(ctx, id)
		if err != nil {
			return nil, err
		}
		if p != nil {
			out = append(out, p)
		}
	}
	return out, nil
}

// viewerWorkspaces returns every workspace the viewer belongs to. Used
// by User.workspaces; the resolver only exposes the value when the
// queried User is the viewer (other users' memberships are private).
func (r *Resolver) viewerWorkspaces(ctx context.Context, userID int64) ([]*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, nil
	}
	if identity.EffectiveID != userID {
		// Members of foreign principals are private.
		return []*model.Workspace{}, nil
	}
	rows, err := r.Workspaces.ListForPrincipal(ctx, userID)
	if err != nil {
		return nil, err
	}
	out := make([]*model.Workspace, 0, len(rows))
	for _, w := range rows {
		ws, err := r.shapeWorkspace(ctx, &workspaceRow{
			id:                  w.ID,
			displayName:         w.DisplayName,
			retentionWindowDays: w.RetentionWindowDays,
			rootTagID:           w.RootTagID,
		})
		if err != nil {
			return nil, err
		}
		out = append(out, ws)
	}
	return out, nil
}

// viewerIsServerOwner reports whether userID is a server owner — but
// only when the viewer is asking about themselves. For any other user
// the field returns false (the flag is private).
func (r *Resolver) viewerIsServerOwner(ctx context.Context, userID int64) (bool, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return false, nil
	}
	if identity.EffectiveID != userID {
		return false, nil
	}
	return r.Perm.IsServerOwner(ctx, userID)
}

// createWorkspace runs the workspace.Service.Create flow on behalf of
// the caller and returns the shaped model. Authorization (server-owner
// only) is enforced by the service.
func (r *Resolver) createWorkspace(ctx context.Context, displayName string) (*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, errors.New("createWorkspace: not authenticated")
	}
	ws, err := r.Workspaces.Create(ctx, identity.EffectiveID, displayName)
	if err != nil {
		return nil, mapWorkspaceErr(err)
	}
	return r.shapeWorkspace(ctx, &workspaceRow{
		id:                  ws.ID,
		displayName:         ws.DisplayName,
		retentionWindowDays: ws.RetentionWindowDays,
		rootTagID:           ws.RootTagID,
	})
}

// updateWorkspace updates one workspace's metadata. Authorization
// (server-owner OR workspace-owner) is enforced inside the service.
func (r *Resolver) updateWorkspace(ctx context.Context, input model.UpdateWorkspaceInput) (*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, errors.New("updateWorkspace: not authenticated")
	}
	wsID, err := ids.ParseAs(ids.KindWorkspace, input.ID)
	if err != nil {
		return nil, fmt.Errorf("invalid workspace id: %w", err)
	}
	ws, err := r.Workspaces.Update(ctx, identity.EffectiveID, wsID, input.DisplayName, input.RetentionWindowDays)
	if err != nil {
		return nil, mapWorkspaceErr(err)
	}
	return r.shapeWorkspace(ctx, &workspaceRow{
		id:                  ws.ID,
		displayName:         ws.DisplayName,
		retentionWindowDays: ws.RetentionWindowDays,
		rootTagID:           ws.RootTagID,
	})
}

// addWorkspaceMember adds principalID to workspaceID's membership.
func (r *Resolver) addWorkspaceMember(ctx context.Context, input model.WorkspaceMembershipInput) (*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, errors.New("addWorkspaceMember: not authenticated")
	}
	wsID, err := ids.ParseAs(ids.KindWorkspace, input.WorkspaceID)
	if err != nil {
		return nil, fmt.Errorf("invalid workspace id: %w", err)
	}
	pID, err := ids.ParseAs(ids.KindUser, input.PrincipalID)
	if err != nil {
		return nil, fmt.Errorf("invalid principal id: %w", err)
	}
	if err := r.Workspaces.AddMember(ctx, identity.EffectiveID, wsID, pID); err != nil {
		return nil, mapWorkspaceErr(err)
	}
	return r.loadWorkspace(ctx, wsID)
}

// removeWorkspaceMember removes principalID from workspaceID's membership.
func (r *Resolver) removeWorkspaceMember(ctx context.Context, input model.WorkspaceMembershipInput) (*model.Workspace, error) {
	identity := auth.FromContext(ctx)
	if identity.IsAnonymous() {
		return nil, errors.New("removeWorkspaceMember: not authenticated")
	}
	wsID, err := ids.ParseAs(ids.KindWorkspace, input.WorkspaceID)
	if err != nil {
		return nil, fmt.Errorf("invalid workspace id: %w", err)
	}
	pID, err := ids.ParseAs(ids.KindUser, input.PrincipalID)
	if err != nil {
		return nil, fmt.Errorf("invalid principal id: %w", err)
	}
	if err := r.Workspaces.RemoveMember(ctx, identity.EffectiveID, wsID, pID); err != nil {
		return nil, mapWorkspaceErr(err)
	}
	return r.loadWorkspace(ctx, wsID)
}

// mapWorkspaceErr translates workspace.Service errors into GraphQL-
// safe error values. Authorization failures become a single sentinel
// so clients don't need to distinguish workspace-vs-server-owner cases.
func mapWorkspaceErr(err error) error {
	switch {
	case errors.Is(err, workspace.ErrNotAuthorized):
		return errors.New("not authorized")
	case errors.Is(err, workspace.ErrNotFound):
		return errors.New("workspace not found")
	case errors.Is(err, workspace.ErrInvalidInput):
		return errors.New("invalid workspace input")
	default:
		return err
	}
}
