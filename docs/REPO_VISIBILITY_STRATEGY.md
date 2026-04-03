# Repo Visibility Strategy

Review date: 2026-04-03.

## Purpose

This document defines how the AI News System should be split between:

- the private main repository
- the public portfolio repository

## Private Repository

The private repository is the engineering source of truth and deployment source.

It should contain:

- `app/`
- `runtime/`
- `config/`
- `integrations/`
- `agents/specifications/`
- project-local `agents/skills/`
- `knowledge/`
- deployment files such as `render.yaml`
- private implementation notes

It may contain durable knowledge artifacts if they are intentionally versioned.

It should not version transient runtime state such as:

- `data/`
- `logs/`
- local `.env`

## Public Repository

The public repository is a curated portfolio mirror.

It should contain only what is safe and useful to show:

- a small demo backend
- selected architecture docs
- API examples
- synthetic fixtures
- screenshots or demo assets
- public-safe tests

It should not contain:

- the full ingestion pipeline
- private deployment details
- internal review artifacts
- accumulated runtime data
- full knowledge base contents

## Operational Rule

Private is the source of truth.

Public is a curated snapshot, not the master repository.
