// Bootstrap CLI: seeds the first user (server owner) and an initial
// workspace for a fresh deployment. Idempotent: a second run is a no-op
// if a user already exists.
//
// Usage:
//
//	pulse-bootstrap -email alice@example.com -name "Alice" -password 'sup3r-secret' -workspace-name "Acme"
//
// All values can also come from PULSE_BOOTSTRAP_* env vars; the flag
// takes precedence. Default workspace name is "My Workspace".
package main

import (
	"context"
	"flag"
	"fmt"
	"os"

	"github.com/bcnelson/pulse/services/api/internal/bootstrap"
	pulsedb "github.com/bcnelson/pulse/services/api/internal/db"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

func main() {
	email := flag.String("email", os.Getenv("PULSE_BOOTSTRAP_EMAIL"), "first user's email")
	name := flag.String("name", os.Getenv("PULSE_BOOTSTRAP_NAME"), "first user's display name")
	password := flag.String("password", os.Getenv("PULSE_BOOTSTRAP_PASSWORD"), "first user's password")
	workspaceName := flag.String("workspace-name", envOr("PULSE_BOOTSTRAP_WORKSPACE_NAME", "My Workspace"), "initial workspace display name")
	flag.Parse()

	dsn := envOr("DATABASE_URL", "postgres://pulse:pulse@127.0.0.1:5432/pulse?sslmode=disable")
	migrationsDir := envOr("GOOSE_MIGRATION_DIR", "db/migrations")

	ctx := context.Background()
	if err := pulsedb.Migrate(ctx, dsn, migrationsDir); err != nil {
		fmt.Fprintf(os.Stderr, "migrate: %v\n", err)
		os.Exit(1)
	}
	pool, err := pulsedb.NewPool(ctx, dsn)
	if err != nil {
		fmt.Fprintf(os.Stderr, "pool: %v\n", err)
		os.Exit(1)
	}
	defer pool.Close()

	res, err := bootstrap.Run(ctx, pool, bootstrap.Input{
		Email:         *email,
		DisplayName:   *name,
		Password:      *password,
		WorkspaceName: *workspaceName,
	})
	if err != nil {
		fmt.Fprintf(os.Stderr, "bootstrap: %v\n", err)
		os.Exit(1)
	}
	if res.AlreadyDone {
		fmt.Println("bootstrap: already done — server has at least one active user.")
		return
	}
	fmt.Printf("bootstrap: created server-owner principal %s, workspace %s, root tag %s\n",
		ids.FormatID(res.PrincipalID), ids.FormatID(res.WorkspaceID), ids.FormatID(res.RootTagID))
}

func envOr(key, fallback string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return fallback
}
