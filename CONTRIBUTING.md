# Contributing

Contributions are welcome, but this repo is opinionated.

## What we accept
- Blueprints that include a manifest + runbook (not just exports)
- Patterns that improve operability (idempotency, retries, audit, DLQ)

## What we don't accept
- One-off demos with missing failure modes
- Workflows that require undocumented secrets/credentials

## PR checklist
- [ ] `blueprint.json` included
- [ ] `blueprint.yaml` manifest included
- [ ] README includes: setup, inputs/outputs, failure modes, replay strategy
