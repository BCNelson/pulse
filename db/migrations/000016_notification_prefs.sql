-- +goose Up
-- +goose StatementBegin

-- Per-principal notification preferences. Sparse: row exists only when
-- the user has saved at least once. Missing row → all defaults on, no
-- quiet hours, no snooze. The `channels` JSONB encodes a 3-channel ×
-- 5-reason matrix; a missing key means "no opinion" and resolves to TRUE
-- at decision time. Each channel is independent — INBOX off + REALTIME
-- on yields a transient in-app toast without writing a notifications row.
CREATE TABLE notification_prefs (
  principal_id          BIGINT PRIMARY KEY REFERENCES principals(id) ON DELETE CASCADE,
  -- Shape: { "inbox":    {"mention": true|false, ...},
  --          "realtime": {...},
  --          "push":     {...} }
  channels              JSONB NOT NULL DEFAULT '{}'::JSONB,
  -- Quiet hours: NULL trio = none. Minutes-of-day in `quiet_hours_tz`
  -- (IANA). start > end wraps around midnight.
  quiet_hours_start_min INT,
  quiet_hours_end_min   INT,
  quiet_hours_tz        TEXT,
  -- One-click "pause everything" until this timestamp. Treated as part
  -- of the user's Do Not Disturb state alongside quiet hours.
  snoozed_until         TIMESTAMPTZ,
  version               INT NOT NULL DEFAULT 1,
  updated_at            TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (
    (quiet_hours_start_min IS NULL AND quiet_hours_end_min IS NULL AND quiet_hours_tz IS NULL)
    OR
    (quiet_hours_start_min BETWEEN 0 AND 1439
     AND quiet_hours_end_min BETWEEN 0 AND 1439
     AND quiet_hours_tz IS NOT NULL)
  )
);

-- Reshape subscriptions for the new model. Pre-release: no backfill;
-- dev data is regenerated via `seed -fresh` / `reset-db`. reason_filter
-- is gone (replaced by per-channel/per-reason cells in `channels`);
-- 'mute' is removed from the urgency CHECK (channels-all-off is the new
-- mute, with force_mute being the cross-tag-rescue-proof variant).
ALTER TABLE subscriptions
  ADD COLUMN channels   JSONB   NOT NULL DEFAULT '{}'::JSONB,
  ADD COLUMN force_mute BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN bypass_dnd BOOLEAN NOT NULL DEFAULT FALSE,
  DROP COLUMN reason_filter,
  DROP CONSTRAINT IF EXISTS subscriptions_urgency_check,
  ADD CONSTRAINT subscriptions_urgency_check
    CHECK (urgency IN ('high','normal','low'));

-- Per-device push routing. push_enabled is a master switch; push_filter
-- is a per-reason JSONB override. Missing key = "no opinion" (defer to
-- the principal-level decision). An explicit FALSE blocks push for that
-- reason on this device even if the principal-level decision said push.
-- An explicit TRUE is informational only — it cannot override a
-- principal-level FALSE.
ALTER TABLE device_tokens
  ADD COLUMN display_name TEXT,
  ADD COLUMN push_enabled BOOLEAN NOT NULL DEFAULT TRUE,
  ADD COLUMN push_filter  JSONB   NOT NULL DEFAULT '{}'::JSONB,
  ADD COLUMN updated_at   TIMESTAMPTZ NOT NULL DEFAULT now();

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

ALTER TABLE device_tokens
  DROP COLUMN IF EXISTS updated_at,
  DROP COLUMN IF EXISTS push_filter,
  DROP COLUMN IF EXISTS push_enabled,
  DROP COLUMN IF EXISTS display_name;

ALTER TABLE subscriptions
  DROP CONSTRAINT IF EXISTS subscriptions_urgency_check,
  ADD CONSTRAINT subscriptions_urgency_check
    CHECK (urgency IN ('high','normal','low','mute')),
  ADD COLUMN reason_filter TEXT[] NOT NULL DEFAULT '{}',
  DROP COLUMN IF EXISTS bypass_dnd,
  DROP COLUMN IF EXISTS force_mute,
  DROP COLUMN IF EXISTS channels;

DROP TABLE IF EXISTS notification_prefs;

-- +goose StatementEnd
