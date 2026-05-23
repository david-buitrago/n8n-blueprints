# Demo infra (Postgres)

Default storage for this repo's examples is **Postgres**.

## Start Postgres locally

```bash
cd infra/postgres
docker compose up -d
```

Postgres will be available at:
- Host: `127.0.0.1`
- Port: `55432`
- DB: `n8n_blueprints`
- User: `n8n`
- Pass: `n8n`

## What gets created
The init scripts create three minimal tables:
- `idempotency_keys`
- `audit_events`
- `dlq_events`

These are intentionally simple so you can run the patterns without committing to any specific data model.

## Reset
```bash
docker compose down -v
```
