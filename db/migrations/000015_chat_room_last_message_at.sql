-- +goose Up
-- +goose StatementBegin

-- Denormalized recency column on chat_rooms. Bumped in the same tx as
-- the triggering write (SendMessage, CreateRoom, AddParticipant,
-- AddTag, etc.) so the room list query can `ORDER BY last_message_at`
-- in a single index scan instead of a per-room MAX(messages.created_at)
-- subquery.
ALTER TABLE chat_rooms ADD COLUMN last_message_at TIMESTAMPTZ NOT NULL DEFAULT now();

-- Backfill from existing messages, falling back to created_at when the
-- room has no messages yet.
UPDATE chat_rooms r SET last_message_at = COALESCE(
  (SELECT MAX(created_at) FROM messages WHERE chat_room_id = r.id AND deleted_at IS NULL),
  r.created_at
);

CREATE INDEX chat_rooms_last_message_at_idx ON chat_rooms (last_message_at DESC);

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP INDEX IF EXISTS chat_rooms_last_message_at_idx;
ALTER TABLE chat_rooms DROP COLUMN IF EXISTS last_message_at;
-- +goose StatementEnd
