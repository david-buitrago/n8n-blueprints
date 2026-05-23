-- Minimal schema to support idempotency + DLQ + audit patterns.

CREATE TABLE IF NOT EXISTS idempotency_keys (
  key TEXT PRIMARY KEY,
  first_seen_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  last_seen_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  status TEXT NOT NULL DEFAULT 'seen',
  correlation_id TEXT,
  workflow TEXT,
  payload_hash TEXT
);

CREATE TABLE IF NOT EXISTS audit_events (
  id BIGSERIAL PRIMARY KEY,
  ts TIMESTAMPTZ NOT NULL DEFAULT now(),
  correlation_id TEXT NOT NULL,
  workflow TEXT NOT NULL,
  step TEXT NOT NULL,
  status TEXT NOT NULL,
  duration_ms INTEGER,
  error_class TEXT,
  error_message TEXT
);

CREATE TABLE IF NOT EXISTS dlq_events (
  id BIGSERIAL PRIMARY KEY,
  ts TIMESTAMPTZ NOT NULL DEFAULT now(),
  correlation_id TEXT NOT NULL,
  workflow TEXT NOT NULL,
  reason TEXT NOT NULL,
  payload JSONB NOT NULL,
  error JSONB,
  replayed_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_audit_corr ON audit_events (correlation_id);
CREATE INDEX IF NOT EXISTS idx_dlq_corr ON dlq_events (correlation_id);
