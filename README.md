# AI News System

Curated public portfolio snapshot of the AI News System project.

This repository is intentionally limited. It shows:

- the product direction
- the public-safe FastAPI demo layer
- selected architecture and MVP documents
- a small public-safe test suite

It does not include the full private ingestion, verification, ranking, knowledge, and deployment implementation.

## What This Public Repository Shows

- `app/`
  Small FastAPI demo for article ingestion and lightweight retrieval.
- `tests/`
  Public-safe tests for the demo layer.
- `docs/`
  Selected architecture, MVP, and visibility-boundary documents.
- `agents/specifications/`
  Product and agent specifications safe to share publicly.
- `data/examples/`
  Synthetic example payloads.

## What Stays Private

- full ingestion runtime
- full verification and ranking logic
- accumulated runtime data
- full knowledge base contents
- private deployment and operational details

## Demo Endpoints

- `POST /articles`
- `POST /ask`
- `GET /articles/{article_id}`
- `GET /health`

## Run

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

## Render

This repository includes a small `render.yaml` for the demo FastAPI service.

The main production-oriented repository is maintained privately.
