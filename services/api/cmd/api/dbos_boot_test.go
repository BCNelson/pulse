package main

import (
	"context"
	"encoding/json"
	"io"
	"log/slog"
	"testing"
	"time"

	"github.com/dbos-inc/dbos-transact-golang/dbos"

	pulsenotification "github.com/bcnelson/pulse/services/api/internal/notification"
	pulseoutbox "github.com/bcnelson/pulse/services/api/internal/outbox"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	pulseretention "github.com/bcnelson/pulse/services/api/internal/retention"
	pulseworkflows "github.com/bcnelson/pulse/services/api/internal/workflows"
)

// TestDBOSBootWiresWorkflowsAndDrainer exercises the wiring that --mode=worker
// uses: RegisterAll, dbos.Launch, and a Drainer with the returned dispatcher.
// Catches drift in workflow names or queue configuration that would slip past
// the per-package tests because they don't go through main's wiring shape.
func TestDBOSBootWiresWorkflowsAndDrainer(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 60*time.Second)
	defer cancel()

	pool, dsn := pgtest.PoolAndDSN(t)
	logger := slog.New(slog.NewTextHandler(io.Discard, nil))

	notifSvc := &pulsenotification.Service{DB: pool}
	retentionSvc := &pulseretention.Service{DB: pool, Logger: logger}

	dctx := pgtest.DBOSContextUnlaunched(t)
	registered, err := pulseworkflows.RegisterAll(dctx, pulseworkflows.Services{
		Notif:     notifSvc,
		Retention: retentionSvc,
	})
	if err != nil {
		t.Fatalf("RegisterAll: %v", err)
	}
	if err := dbos.Launch(dctx); err != nil {
		t.Fatalf("dbos.Launch: %v", err)
	}
	t.Cleanup(func() { dbos.Shutdown(dctx, 5*time.Second) })

	// Enqueue a notification.fanout row. ResolveRecipients will fail on
	// the invalid source_id, but that's fine — what we're verifying is
	// that the drainer claims the row, the dispatcher routes it to DBOS,
	// and DBOS starts the workflow (which we observe as the outbox row
	// being deleted).
	payload := map[string]any{
		"source_type": "post",
		"source_id":   "01ABCDEFGHJKMNPQRSTVWXYZ00",
		"actor_id":    "01ABCDEFGHJKMNPQRSTVWXYZ01",
		"event":       "created",
	}
	if err := pulseoutbox.Enqueue(ctx, pool, "notification.fanout", payload); err != nil {
		t.Fatalf("enqueue: %v", err)
	}

	drainer := &pulseoutbox.Drainer{
		DB:         pool,
		DSN:        dsn,
		Dispatcher: registered.Dispatcher,
		Logger:     logger,
	}
	n, err := drainer.RunOnce(ctx)
	if err != nil {
		t.Fatalf("Drainer.RunOnce: %v", err)
	}
	if n != 1 {
		t.Fatalf("processed: got %d want 1", n)
	}

	var remaining int
	if err := pool.QueryRow(ctx, `SELECT count(*) FROM dbos_outbox`).Scan(&remaining); err != nil {
		t.Fatalf("count: %v", err)
	}
	if remaining != 0 {
		t.Errorf("dbos_outbox should be empty after successful drain, got %d", remaining)
	}
}

func TestDBOSBootDispatcherRejectsUnknownWorkflow(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()

	pool := pgtest.Pool(t)
	logger := slog.New(slog.NewTextHandler(io.Discard, nil))

	notifSvc := &pulsenotification.Service{DB: pool}
	retentionSvc := &pulseretention.Service{DB: pool, Logger: logger}

	dctx := pgtest.DBOSContextUnlaunched(t)
	registered, err := pulseworkflows.RegisterAll(dctx, pulseworkflows.Services{
		Notif:     notifSvc,
		Retention: retentionSvc,
	})
	if err != nil {
		t.Fatalf("RegisterAll: %v", err)
	}
	if err := dbos.Launch(dctx); err != nil {
		t.Fatalf("dbos.Launch: %v", err)
	}
	t.Cleanup(func() { dbos.Shutdown(dctx, 5*time.Second) })

	if err := registered.Dispatcher.Dispatch(ctx, "not.a.registered.workflow", "outbox-1", json.RawMessage(`{}`)); err == nil {
		t.Fatal("expected error for unknown workflow")
	}
}
