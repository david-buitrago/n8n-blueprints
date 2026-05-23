# EX-webhook-intake-normalize-route

Webhook intake → normalize → route with idempotency + audit log

## What it demonstrates
- Correlation IDs
- Structured audit events
- Failure capture (DLQ) or explicit recovery path

## Inputs / Outputs
- Inputs: webhook_event
- Outputs: normalized_event, route_result

## Setup
1) Import `blueprint.json` into n8n.
2) Configure the **demo endpoints** (see `demo/`).
3) Run a test payload from `demo/payloads/`.

## Operations
- How to debug: follow `correlation_id` in logs and DLQ.
- Replay: see `blueprint.yaml` → `operations.replay`.

## Failure modes
Documented in `blueprint.yaml` under `failure_modes`.
