-- V9__create_outbox_events_table.sql

-- Гарантированная отправка ответов Саги и событий платежей в Kafka
CREATE TABLE IF NOT EXISTS outbox_events (
    id              UUID PRIMARY KEY,
    aggregate_type  VARCHAR(50) NOT NULL,
    aggregate_id    VARCHAR(255) NOT NULL,
    correlation_id  VARCHAR(64),
    event_type      VARCHAR(100) NOT NULL,
    payload         TEXT NOT NULL,
    created_at      TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    processed       BOOLEAN NOT NULL DEFAULT FALSE,
    processed_at    TIMESTAMP(6)
);

CREATE INDEX IF NOT EXISTS idx_outbox_unprocessed ON outbox_events(created_at) WHERE processed = FALSE;

