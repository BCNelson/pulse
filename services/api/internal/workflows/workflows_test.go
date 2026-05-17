package workflows_test

import (
	"context"
	"encoding/json"
	"testing"
	"time"

	"github.com/dbos-inc/dbos-transact-golang/dbos"

	"github.com/bcnelson/pulse/services/api/internal/notification"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/retention"
	"github.com/bcnelson/pulse/services/api/internal/workflows"
)

func newRegistered(t *testing.T) *workflows.Registered {
	t.Helper()
	pool := pgtest.Pool(t)
	notifSvc := &notification.Service{DB: pool}
	retSvc := &retention.Service{DB: pool}
	dctx := pgtest.DBOSContextUnlaunched(t)
	reg, err := workflows.RegisterAll(dctx, workflows.Services{
		Notif:     notifSvc,
		Retention: retSvc,
	})
	if err != nil {
		t.Fatalf("RegisterAll: %v", err)
	}
	if err := dbos.Launch(dctx); err != nil {
		t.Fatalf("dbos.Launch: %v", err)
	}
	t.Cleanup(func() { dbos.Shutdown(dctx, 5*time.Second) })
	return reg
}

func TestRegisterAllLaunchesCleanly(t *testing.T) {
	reg := newRegistered(t)
	if reg.Dispatcher == nil {
		t.Fatal("Dispatcher should be non-nil")
	}
	if reg.NotificationWF == nil {
		t.Fatal("NotificationWF should be non-nil")
	}
	if reg.RetentionSweepWF == nil {
		t.Fatal("RetentionSweepWF should be non-nil")
	}
}

func TestDispatcherRejectsUnknownWorkflow(t *testing.T) {
	reg := newRegistered(t)
	err := reg.Dispatcher.Dispatch(context.Background(), "does.not.exist", "outbox-1", json.RawMessage(`{}`))
	if err == nil {
		t.Fatal("expected error for unknown workflow")
	}
}

func TestDispatcherRejectsBadPayload(t *testing.T) {
	reg := newRegistered(t)
	err := reg.Dispatcher.Dispatch(context.Background(), notification.FanoutWorkflowName, "outbox-1", json.RawMessage(`{not json`))
	if err == nil {
		t.Fatal("expected error for malformed payload")
	}
}
