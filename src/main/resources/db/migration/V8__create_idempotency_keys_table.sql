-- V8__create_idempotency_keys_table.sql

-- 1. Защита от повторного выполнения одного и того же шага Саги или HTTP-запроса
CREATE TABLE IF NOT EXISTS idempotency_keys (
    idempotency_key      VARCHAR(255) PRIMARY KEY,
    request_path         VARCHAR(255),
    request_payload_hash VARCHAR(64) NOT NULL,
    status               VARCHAR(20) NOT NULL CHECK (status IN ('STARTED', 'PROCESSING', 'COMPLETED', 'FAILED')),
    response_code        INT,
    response_body        TEXT,
    created_at           TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at           TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP + INTERVAL '24 hours')
);

CREATE INDEX IF NOT EXISTS idx_idempotency_expires_at ON idempotency_keys(expires_at);

