package outbox_test

import (
	"context"
	"encoding/json"
	"errors"
	"log/slog"
	"os"
	"strconv"
	"sync"
	"testing"

	"github.com/bcnelson/pulse/services/api/internal/outbox"
	"github.com/bcnelson/pulse/services/api/internal/pgtest"
)

// stubDispatcher records every Dispatch call. An optional fail map causes
// the named workflow to error so we can verify partial-failure semantics.
type stubDispatcher struct {
	mu    sync.Mutex
	calls []dispatchCall
	fail  map[string]error
}

type dispatchCall struct {
	name  string
	wfid  string
	input json.RawMessage
}

func (s *stubDispatcher) Dispatch(_ context.Context, name, wfid string, input json.RawMessage) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.calls = append(s.calls, dispatchCall{name: name, wfid: wfid, input: input})
	if err, ok := s.fail[name]; ok {
		return err
	}
	return nil
}

func (s *stubDispatcher) snapshot() []dispatchCall {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := make([]dispatchCall, len(s.calls))
	copy(out, s.calls)
	return out
}

func newDrainer(t *testing.T, disp outbox.Dispatcher) *outbox.Drainer {
	t.Helper()
	pool, dsn := pgtest.PoolAndDSN(t)
	return &outbox.Drainer{
		DB:         pool,
		DSN:        dsn,
		Dispatcher: disp,
		Logger:     slog.New(slog.NewTextHandler(os.Stderr, nil)),
		BatchSize:  4,
	}
}

func TestEnqueueDispatchesWorkflow(t *testing.T) {
	disp := &stubDispatcher{}
	d := newDrainer(t, disp)

	if err := outbox.Enqueue(context.Background(), d.DB, "notification.fanout", map[string]any{"k": "v"}); err != nil {
		t.Fatalf("enqueue: %v", err)
	}
	if err := outbox.Enqueue(context.Background(), d.DB, "notification.fanout", map[string]any{"k": "w"}); err != nil {
		t.Fatalf("enqueue: %v", err)
	}

	processed, err := d.RunOnce(context.Background())
	if err != nil {
		t.Fatalf("run: %v", err)
	}
	if processed != 2 {
		t.Errorf("processed: got %d want 2", processed)
	}
	calls := disp.snapshot()
	if len(calls) != 2 {
		t.Fatalf("calls: got %d want 2", len(calls))
	}
	if calls[0].wfid == "" || calls[1].wfid == "" || calls[0].wfid == calls[1].wfid {
		t.Errorf("expected two distinct non-empty workflow ids; got %q, %q", calls[0].wfid, calls[1].wfid)
	}

	var left int
	if err := d.DB.QueryRow(context.Background(), `SELECT count(*) FROM dbos_outbox`).Scan(&left); err != nil {
		t.Fatalf("count: %v", err)
	}
	if left != 0 {
		t.Errorf("expected 0 rows remaining, got %d", left)
	}
}

func TestDispatchFailureLeavesRowForRetry(t *testing.T) {
	disp := &stubDispatcher{fail: map[string]error{"flaky": errors.New("boom")}}
	d := newDrainer(t, disp)

	if err := outbox.Enqueue(context.Background(), d.DB, "flaky", nil); err != nil {
		t.Fatalf("enqueue: %v", err)
	}
	if err := outbox.Enqueue(context.Background(), d.DB, "ok", nil); err != nil {
		t.Fatalf("enqueue: %v", err)
	}

	processed, err := d.RunOnce(context.Background())
	if err != nil {
		t.Fatalf("run: %v", err)
	}
	if processed != 1 {
		t.Errorf("processed: got %d want 1 (only 'ok' succeeds)", processed)
	}

	var remaining int
	if err := d.DB.QueryRow(context.Background(),
		`SELECT count(*) FROM dbos_outbox WHERE workflow_name = 'flaky'`).Scan(&remaining); err != nil {
		t.Fatalf("count: %v", err)
	}
	if remaining != 1 {
		t.Errorf("flaky row should remain: got %d want 1", remaining)
	}

	// Clearing the failure lets the next drain succeed.
	disp.fail = nil
	processed, err = d.RunOnce(context.Background())
	if err != nil {
		t.Fatalf("run2: %v", err)
	}
	if processed != 1 {
		t.Errorf("processed (retry): got %d want 1", processed)
	}
}

func TestWorkflowIDIsStablePerRow(t *testing.T) {
	disp := &stubDispatcher{}
	d := newDrainer(t, disp)

	if err := outbox.Enqueue(context.Background(), d.DB, "x", nil); err != nil {
		t.Fatalf("enqueue: %v", err)
	}

	// Read the inserted row id; the dispatcher should see "outbox-<id>".
	var id int64
	if err := d.DB.QueryRow(context.Background(),
		`SELECT id FROM dbos_outbox WHERE workflow_name = 'x'`).Scan(&id); err != nil {
		t.Fatalf("read id: %v", err)
	}

	if _, err := d.RunOnce(context.Background()); err != nil {
		t.Fatalf("run: %v", err)
	}
	calls := disp.snapshot()
	if len(calls) != 1 {
		t.Fatalf("expected 1 dispatch, got %d", len(calls))
	}
	want := "outbox-" + strconv.FormatInt(id, 10)
	if calls[0].wfid != want {
		t.Errorf("workflow id: got %q want %q", calls[0].wfid, want)
	}
}

func TestEmptyOutboxIsNoOp(t *testing.T) {
	disp := &stubDispatcher{}
	d := newDrainer(t, disp)

	processed, err := d.RunOnce(context.Background())
	if err != nil {
		t.Fatalf("run: %v", err)
	}
	if processed != 0 {
		t.Errorf("processed: got %d want 0", processed)
	}
	if got := disp.snapshot(); len(got) != 0 {
		t.Errorf("dispatcher should not be called on empty drain, got %d calls", len(got))
	}
}

func TestEnqueueInTransactionAtomicity(t *testing.T) {
	// Verify a producer rolling back its tx also rolls back the outbox row.
	disp := &stubDispatcher{}
	d := newDrainer(t, disp)

	tx, err := d.DB.Begin(context.Background())
	if err != nil {
		t.Fatalf("begin: %v", err)
	}
	if err := outbox.Enqueue(context.Background(), tx, "should-not-survive", nil); err != nil {
		t.Fatalf("enqueue: %v", err)
	}
	if err := tx.Rollback(context.Background()); err != nil {
		t.Fatalf("rollback: %v", err)
	}

	processed, err := d.RunOnce(context.Background())
	if err != nil {
		t.Fatalf("run: %v", err)
	}
	if processed != 0 {
		t.Errorf("rolled-back enqueue must not be dispatched, got %d", processed)
	}
	if got := disp.snapshot(); len(got) != 0 {
		t.Errorf("expected 0 dispatches, got %d", len(got))
	}
}
