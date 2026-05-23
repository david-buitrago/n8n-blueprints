# n8n-blueprints

Production-grade n8n workflow blueprints.

**What this is:** a curated library of real automation patterns you can run, operate, and debug.

## Why it exists
Most automation examples are demos. This repo focuses on *operability*:
- Idempotency
- Retries + backoff
- Approval flows (human-in-the-loop)
- Audit logs
- Dead-letter queue (DLQ) + replay

## Repo structure
- `blueprints/` — workflows, patterns, and examples
- `docs/` — conventions, operations, troubleshooting
- `scripts/` — export + lint helpers

## Conventions (non-negotiable)
Every blueprint folder must include:
- `blueprint.json` (n8n export)
- `blueprint.yaml` (manifest: purpose, inputs/outputs, idempotency strategy, failure modes)
- `README.md` (how to use + how to operate)

## Quickstart
1) Pick an example under `blueprints/examples/`
2) Import `blueprint.json` into n8n
3) Follow the blueprint README for env vars + credentials

## License
MIT.
