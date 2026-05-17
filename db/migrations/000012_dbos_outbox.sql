-- +goose Up
-- +goose StatementBegin

-- Transactional outbox for DBOS workflows. Producers insert here inside
-- the same pgx transaction as the triggering domain write, so the enqueue
-- is atomic with the state change. A drainer goroutine reads in batches
-- and calls dbos.RunWorkflow for each row, using the row id as the
-- workflow id so a crash between RunWorkflow and DELETE is safe (DBOS
-- dedupes on workflow id).
CREATE TABLE dbos_outbox (
  id            BIGSERIAL PRIMARY KEY,
  workflow_name TEXT NOT NULL,
  input         JSONB NOT NULL,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX dbos_outbox_id_idx ON dbos_outbox (id);

-- AFTER INSERT trigger emits a NOTIFY so the drainer wakes immediately.
-- The drainer treats this as a hint only and always re-queries — NOTIFY
-- can fire before the inserting tx commits in some setups, so the
-- payload is empty and the drainer never trusts it standalone.
-- +goose StatementEnd

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION dbos_outbox_notify() RETURNS trigger AS $$
BEGIN
  PERFORM pg_notify('dbos_outbox', '');
  RETURN NULL;
END;
$$ LANGUAGE plpgsql;
-- +goose StatementEnd

-- +goose StatementBegin
CREATE TRIGGER dbos_outbox_notify_trg
  AFTER INSERT ON dbos_outbox
  FOR EACH STATEMENT
  EXECUTE FUNCTION dbos_outbox_notify();
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP TRIGGER IF EXISTS dbos_outbox_notify_trg ON dbos_outbox;
DROP FUNCTION IF EXISTS dbos_outbox_notify();
DROP TABLE IF EXISTS dbos_outbox;
-- +goose StatementEnd
