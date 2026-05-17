-- +goose Up
-- +goose StatementBegin

-- The hand-rolled jobs runner has been replaced by DBOS workflows fed via
-- dbos_outbox (migration 000012). The old jobs table and its partial
-- indexes are no longer read or written by any code path. Drop them.
DROP TABLE IF EXISTS jobs;

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

-- Mirrors the original schema from 000006_tasks_notifications_jobs.sql
-- so a rollback returns the table in the exact shape the old runner
-- expected.
CREATE TABLE jobs (
  id           BIGSERIAL PRIMARY KEY,
  kind         TEXT NOT NULL,
  payload      JSONB NOT NULL,
  run_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
  attempts     INT NOT NULL DEFAULT 0,
  max_attempts INT NOT NULL DEFAULT 5,
  locked_at    TIMESTAMPTZ,
  locked_by    TEXT,
  status       TEXT NOT NULL DEFAULT 'pending'
                CHECK (status IN ('pending','running','done','failed')),
  last_error   TEXT,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX jobs_pending_idx ON jobs (run_at) WHERE status = 'pending';
CREATE INDEX jobs_running_idx ON jobs (locked_at) WHERE status = 'running';

-- +goose StatementEnd
