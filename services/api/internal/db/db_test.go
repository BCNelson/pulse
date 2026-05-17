package db_test

import (
	"context"
	"path/filepath"
	"runtime"
	"testing"

	"github.com/bcnelson/pulse/services/api/internal/db"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
)

// repoMigrationsDir returns the absolute path to db/migrations, mirroring
// internal/pgtest's approach so this test works regardless of the cwd
// the test runner picks.
func repoMigrationsDir(t *testing.T) string {
	t.Helper()
	_, file, _, _ := runtime.Caller(0)
	// file is .../services/api/internal/db/db_test.go
	return filepath.Join(file, "..", "..", "..", "..", "..", "db", "migrations")
}

func TestNewPoolPingsAndQueriesMigratedSchema(t *testing.T) {
	ctx := context.Background()
	dsn := pgtest.DSN(t)

	pool, err := db.NewPool(ctx, dsn)
	if err != nil {
		t.Fatalf("NewPool: %v", err)
	}
	t.Cleanup(pool.Close)

	// workspace_config exists (and has expected columns) — confirms goose
	// has run successfully against this DSN. Multi-tenant: the table may
	// be empty until bootstrap runs, so we don't assert on row count.
	var hasRootTagCol bool
	if err := pool.QueryRow(ctx, `
        SELECT EXISTS (
          SELECT 1 FROM information_schema.columns
           WHERE table_name = 'workspace_config' AND column_name = 'root_tag_id'
        )
    `).Scan(&hasRootTagCol); err != nil {
		t.Fatalf("query workspace_config schema: %v", err)
	}
	if !hasRootTagCol {
		t.Error("workspace_config.root_tag_id should exist after migrations")
	}
}

func TestMigrateIsIdempotent(t *testing.T) {
	// pgtest already runs goose to set up the DSN. Calling Migrate again
	// must be a no-op — guards against a future change that re-runs
	// already-applied versions on startup.
	dsn := pgtest.DSN(t)
	migrationsDir := repoMigrationsDir(t)

	if err := db.Migrate(context.Background(), dsn, migrationsDir); err != nil {
		t.Fatalf("re-Migrate: %v", err)
	}
}
