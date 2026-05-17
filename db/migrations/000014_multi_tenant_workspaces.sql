-- +goose Up
-- +goose StatementBegin

-- Multi-tenant workspaces. The "org" root tag concept is replaced by a
-- workspace tag that mirrors workspace_config. workspace_config grows from
-- singleton to multi-row. Principals gain a server_owner flag, and a new
-- memberships table tracks which workspaces a principal belongs to.
--
-- Pre-v1 with destructive migration allowed — workspace_config rows are
-- regenerated to take fresh gen_id_workspace() ids.

-- ------------------------------------------------------------------
-- workspace_config: singleton -> multi-row table
-- ------------------------------------------------------------------

ALTER TABLE workspace_config DROP CONSTRAINT IF EXISTS workspace_config_id_check;
ALTER TABLE workspace_config ALTER COLUMN id DROP DEFAULT;
ALTER TABLE workspace_config ALTER COLUMN id TYPE BIGINT;
ALTER TABLE workspace_config ALTER COLUMN id SET DEFAULT gen_id_workspace();

ALTER TABLE workspace_config ADD COLUMN root_tag_id BIGINT REFERENCES tags(id);
CREATE UNIQUE INDEX workspace_config_root_tag_idx ON workspace_config(root_tag_id);

-- ------------------------------------------------------------------
-- tags: rename root_kind 'org' -> 'workspace' and update CHECK constraints
-- ------------------------------------------------------------------

ALTER TABLE tags DROP CONSTRAINT IF EXISTS tags_root_kind_check;
ALTER TABLE tags DROP CONSTRAINT IF EXISTS tags_check;

UPDATE tags SET root_kind = 'workspace' WHERE root_kind = 'org';

ALTER TABLE tags ADD CONSTRAINT tags_root_kind_check
  CHECK (root_kind IN ('workspace', 'user'));

ALTER TABLE tags ADD CONSTRAINT tags_check CHECK (
  (parent_id IS NULL AND root_kind = 'user'      AND bound_principal IS NOT NULL) OR
  (parent_id IS NULL AND root_kind = 'workspace' AND bound_principal IS NULL)     OR
  (parent_id IS NOT NULL)
);

-- Workspace roots have a sentinel slug ('workspace'); identity is by id.
UPDATE tags SET slug = 'workspace'
WHERE parent_id IS NULL AND root_kind = 'workspace';

-- The old index made root slugs unique within root_kind. Multiple workspace
-- roots all share the sentinel slug now, so the index goes. User-roots still
-- need slug uniqueness (each user has a unique slug == username).
DROP INDEX IF EXISTS tags_root_kind_slug_idx;
CREATE UNIQUE INDEX tags_user_root_slug_idx ON tags(slug)
  WHERE parent_id IS NULL AND root_kind = 'user';

-- ------------------------------------------------------------------
-- Regenerate workspace_config rows with fresh gen_id_workspace() ids.
-- Preserve display_name (from the existing workspace root, if any) and
-- retention_window_days (from the placeholder row, if any).
-- ------------------------------------------------------------------

DO $$
DECLARE
  rt_id        BIGINT;
  rt_name      TEXT;
  ret_days     INT;
BEGIN
  SELECT retention_window_days INTO ret_days
  FROM workspace_config
  ORDER BY id
  LIMIT 1;
  IF ret_days IS NULL THEN
    ret_days := 365;
  END IF;

  SELECT id, display_name INTO rt_id, rt_name
  FROM tags
  WHERE parent_id IS NULL AND root_kind = 'workspace'
  LIMIT 1;

  DELETE FROM workspace_config;

  IF rt_id IS NOT NULL THEN
    INSERT INTO workspace_config (display_name, root_tag_id, retention_window_days)
    VALUES (rt_name, rt_id, ret_days);
  END IF;
END $$;

-- workspace_config rows are only created with a workspace root. The column
-- can be NOT NULL from here on. Fresh DBs (no bootstrap yet) have zero rows
-- in workspace_config until bootstrap runs.
ALTER TABLE workspace_config ALTER COLUMN root_tag_id SET NOT NULL;

-- ------------------------------------------------------------------
-- principals.server_owner: server-wide admin flag
-- ------------------------------------------------------------------

ALTER TABLE principals ADD COLUMN server_owner BOOLEAN NOT NULL DEFAULT FALSE;

-- Promote anyone currently holding OWNER on a workspace root to server owner.
UPDATE principals SET server_owner = TRUE
WHERE id IN (
  SELECT g.principal_id
  FROM tag_grants g
  JOIN tags t ON t.id = g.tag_id
  WHERE t.parent_id IS NULL
    AND t.root_kind = 'workspace'
    AND g.bundle = 'owner'
);

-- ------------------------------------------------------------------
-- principal_workspace_memberships: who belongs to which workspaces
-- ------------------------------------------------------------------

CREATE TABLE principal_workspace_memberships (
  principal_id BIGINT      NOT NULL REFERENCES principals(id)       ON DELETE CASCADE,
  workspace_id BIGINT      NOT NULL REFERENCES workspace_config(id) ON DELETE CASCADE,
  joined_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (principal_id, workspace_id)
);
CREATE INDEX principal_workspace_memberships_workspace_idx
  ON principal_workspace_memberships(workspace_id);

-- Backfill: every active user is a member of every existing workspace.
INSERT INTO principal_workspace_memberships (principal_id, workspace_id)
SELECT p.id, wc.id
FROM principals p
CROSS JOIN workspace_config wc
WHERE p.kind = 'user' AND p.status = 'active'
ON CONFLICT DO NOTHING;

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

DROP TABLE IF EXISTS principal_workspace_memberships;
ALTER TABLE principals DROP COLUMN IF EXISTS server_owner;

DROP INDEX IF EXISTS tags_user_root_slug_idx;
CREATE UNIQUE INDEX tags_root_kind_slug_idx
  ON tags (root_kind, slug)
  WHERE parent_id IS NULL;

ALTER TABLE workspace_config ALTER COLUMN root_tag_id DROP NOT NULL;
DROP INDEX IF EXISTS workspace_config_root_tag_idx;
ALTER TABLE workspace_config DROP COLUMN IF EXISTS root_tag_id;
ALTER TABLE workspace_config ALTER COLUMN id DROP DEFAULT;
ALTER TABLE workspace_config ALTER COLUMN id TYPE INT;
ALTER TABLE workspace_config ALTER COLUMN id SET DEFAULT 1;
ALTER TABLE workspace_config
  ADD CONSTRAINT workspace_config_id_check CHECK (id = 1);
INSERT INTO workspace_config (id) VALUES (1) ON CONFLICT DO NOTHING;

ALTER TABLE tags DROP CONSTRAINT IF EXISTS tags_check;
ALTER TABLE tags DROP CONSTRAINT IF EXISTS tags_root_kind_check;
UPDATE tags SET root_kind = 'org' WHERE root_kind = 'workspace';
ALTER TABLE tags ADD CONSTRAINT tags_root_kind_check
  CHECK (root_kind IN ('org', 'user'));
ALTER TABLE tags ADD CONSTRAINT tags_check CHECK (
  (parent_id IS NULL AND root_kind = 'user' AND bound_principal IS NOT NULL) OR
  (parent_id IS NULL AND root_kind = 'org'  AND bound_principal IS NULL)     OR
  (parent_id IS NOT NULL)
);
UPDATE tags SET slug = 'org' WHERE parent_id IS NULL AND root_kind = 'org';

-- +goose StatementEnd
