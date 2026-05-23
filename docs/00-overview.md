# Overview

This repository is **vendor-neutral**.

Workflows are expressed as n8n blueprints, but the patterns intentionally avoid hard dependencies on any single SaaS.

## Goals
- Operability-first automation patterns
- Clear failure modes + recovery
- Reproducible exports + manifests

## What “vendor-neutral” means here
- Use **generic triggers** (Webhook, Cron)
- Use **generic transports** (HTTP Request)
- Prefer **simple storage interfaces** (KV / DB / object store) abstracted in the manifest
- Ship a **demo mode**: mocked endpoints + sample payloads, no external credentials required
