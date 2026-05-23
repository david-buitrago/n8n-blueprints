# Conventions

## Folder contract
Each blueprint must include:
- `blueprint.json` — n8n export (workflow JSON)
- `blueprint.yaml` — manifest: purpose, inputs/outputs, idempotency, failure modes, replay
- `README.md` — setup + how to operate + how to debug

## Naming
- Workflows: `PAT-<pattern>-<short-name>` or `EX-<domain>-<short-name>`
- Nodes: prefix by concern:
  - `IN-` input
  - `NORM-` normalization
  - `GUARD-` guards (rate limit / idempotency)
  - `OUT-` side effects
  - `AUD-` audit
  - `ERR-` error/DLQ

## Error handling
- Every workflow must terminate failures into either:
  - `ERR-DLQ` (store payload + error + correlation id), or
  - `AUD-Event` + notification (if configured)

## Correlation ID
- A `correlation_id` must exist and be carried through:
  - Prefer inbound header `x-correlation-id`.
  - Else generate a UUID at the start.

## Idempotency
- If the workflow performs side effects, it must describe an idempotency strategy:
  - key definition
  - storage location
  - replay behavior

## Default demo storage

- Default storage for examples: **Postgres** (via `infra/postgres/`).
- You can swap it for Redis/SQLite, but the manifests assume Postgres by default.
