// Package outbox is the transactional bridge between the app DB and DBOS
// workflows. Producers call Enqueue(ctx, tx, name, input) inside the same
// pgx transaction as the triggering domain write — the row lands in the
// dbos_outbox table atomically with the state change. A Drainer reads
// rows in batches and starts DBOS workflows, using each row's id as the
// workflow id so a crash between RunWorkflow and DELETE is safe: DBOS
// dedupes on workflow id and treats the re-enqueue as a no-op.
//
// The migration 000012_dbos_outbox installs an AFTER INSERT trigger that
// emits pg_notify('dbos_outbox',”), letting the drainer wake immediately
// after commit. The drainer also polls on a timer as a fallback, never
// trusting the notify payload (which is empty by design and may fire on
// some pg setups before the inserting tx is visible).
package outbox

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"strconv"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Channel is the Postgres channel the migration trigger publishes to.
const Channel = "dbos_outbox"

// Querier accepts both *pgxpool.Pool and pgx.Tx so producers can enqueue
// inside their write transaction.
type Querier interface {
	Exec(ctx context.Context, sql string, args ...any) (pgconn.CommandTag, error)
}

// Enqueue inserts a row into dbos_outbox. Pass a tx for atomicity with
// the surrounding write; pass the pool for a fire-and-forget enqueue.
func Enqueue(ctx context.Context, q Querier, workflowName string, input any) error {
	bs, err := json.Marshal(input)
	if err != nil {
		return fmt.Errorf("marshal outbox input: %w", err)
	}
	if _, err := q.Exec(ctx, `
        INSERT INTO dbos_outbox (workflow_name, input) VALUES ($1, $2)
    `, workflowName, bs); err != nil {
		return fmt.Errorf("insert outbox: %w", err)
	}
	return nil
}

// Dispatcher starts a DBOS workflow keyed by name with the given JSON
// input. The drainer derives a stable workflowID from the outbox row id;
// implementations should pass it to dbos.RunWorkflow via WithWorkflowID
// so DBOS dedupes a re-enqueue.
type Dispatcher interface {
	Dispatch(ctx context.Context, workflowName, workflowID string, input json.RawMessage) error
}

// Drainer reads outbox rows in batches and dispatches each to DBOS.
// Runs in --mode=worker|both only. Cancel ctx to stop.
type Drainer struct {
	DB         *pgxpool.Pool
	DSN        string // for the separate LISTEN connection
	Dispatcher Dispatcher
	Logger     *slog.Logger

	// BatchSize is the max rows claimed per drain. Default 16.
	BatchSize int

	// PollInterval is the timer fallback when no NOTIFY arrives. Default 1s.
	PollInterval time.Duration
}

func (d *Drainer) Run(ctx context.Context) error {
	if d.Dispatcher == nil {
		return errors.New("outbox: Drainer.Dispatcher is required")
	}
	if d.Logger == nil {
		d.Logger = slog.Default()
	}
	if d.BatchSize == 0 {
		d.BatchSize = 16
	}
	if d.PollInterval == 0 {
		d.PollInterval = time.Second
	}

	listenConn, err := pgx.Connect(ctx, d.DSN)
	if err != nil {
		return fmt.Errorf("outbox listen connect: %w", err)
	}
	defer func() { _ = listenConn.Close(context.Background()) }()
	if _, err := listenConn.Exec(ctx, `LISTEN `+Channel); err != nil {
		return fmt.Errorf("outbox LISTEN: %w", err)
	}

	d.Logger.Info("outbox drainer started", "batch", d.BatchSize, "poll", d.PollInterval)
	for {
		// Drain to empty on every wake so a NOTIFY storm collapses to one pass.
		for {
			n, err := d.drain(ctx)
			if err != nil {
				if ctx.Err() != nil {
					return nil
				}
				d.Logger.Error("outbox drain", "err", err)
				break
			}
			if n == 0 {
				break
			}
		}
		if ctx.Err() != nil {
			d.Logger.Info("outbox drainer shutting down")
			return nil
		}
		waitCtx, cancel := context.WithTimeout(ctx, d.PollInterval)
		_, _ = listenConn.WaitForNotification(waitCtx)
		cancel()
	}
}

// RunOnce drains the outbox to empty and returns. Useful in tests.
func (d *Drainer) RunOnce(ctx context.Context) (int, error) {
	if d.Dispatcher == nil {
		return 0, errors.New("outbox: Drainer.Dispatcher is required")
	}
	if d.Logger == nil {
		d.Logger = slog.Default()
	}
	if d.BatchSize == 0 {
		d.BatchSize = 16
	}
	total := 0
	for {
		n, err := d.drain(ctx)
		if err != nil {
			return total, err
		}
		total += n
		if n == 0 {
			return total, nil
		}
	}
}

type outboxRow struct {
	id    int64
	name  string
	input json.RawMessage
}

func (d *Drainer) drain(ctx context.Context) (int, error) {
	tx, err := d.DB.Begin(ctx)
	if err != nil {
		return 0, fmt.Errorf("begin: %w", err)
	}
	committed := false
	defer func() {
		if !committed {
			_ = tx.Rollback(ctx)
		}
	}()

	rows, err := tx.Query(ctx, `
        SELECT id, workflow_name, input
          FROM dbos_outbox
         ORDER BY id
         FOR UPDATE SKIP LOCKED
         LIMIT $1
    `, d.BatchSize)
	if err != nil {
		return 0, fmt.Errorf("claim: %w", err)
	}

	var batch []outboxRow
	for rows.Next() {
		var r outboxRow
		if err := rows.Scan(&r.id, &r.name, &r.input); err != nil {
			rows.Close()
			return 0, fmt.Errorf("scan: %w", err)
		}
		batch = append(batch, r)
	}
	rows.Close()
	if err := rows.Err(); err != nil {
		return 0, err
	}
	if len(batch) == 0 {
		return 0, nil
	}

	// Dispatch each row; collect ids of successful dispatches. Failed ones
	// stay in the table and get retried next drain.
	deleteIDs := make([]int64, 0, len(batch))
	for _, r := range batch {
		wfid := "outbox-" + strconv.FormatInt(r.id, 10)
		if err := d.Dispatcher.Dispatch(ctx, r.name, wfid, r.input); err != nil {
			d.Logger.Error("outbox dispatch", "id", r.id, "workflow", r.name, "err", err)
			continue
		}
		deleteIDs = append(deleteIDs, r.id)
	}

	if len(deleteIDs) > 0 {
		if _, err := tx.Exec(ctx, `DELETE FROM dbos_outbox WHERE id = ANY($1)`, deleteIDs); err != nil {
			return 0, fmt.Errorf("delete: %w", err)
		}
	}
	if err := tx.Commit(ctx); err != nil {
		return 0, fmt.Errorf("commit: %w", err)
	}
	committed = true
	return len(deleteIDs), nil
}
