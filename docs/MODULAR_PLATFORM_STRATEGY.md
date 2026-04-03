# Modular Platform Strategy

## Goal

Build one system that can be reused for AI news first, then other verticals such as fashion, business, security, or any custom topic without rewriting the core pipeline.

## Reusable Core

The reusable engine should stay topic-agnostic and own these layers:

- source intake
- normalization
- deduplication
- fetch and parse
- primary evaluation and verification
- canonical story storage
- reader projection
- knowledge projection
- feedback ingestion

Everything above should work the same whether the vertical is `ai`, `fashion`, or `cybersecurity`.

## Vertical-Specific Layer

A vertical should only override configuration and policy, not the whole platform:

- source registry
- topic taxonomy
- inclusion and exclusion rules
- scoring weights
- extraction prompts
- entity dictionaries
- downstream delivery channels

That means the correct unit of reuse is:

- `core engine`
- `vertical package`

not:

- `one-off scraper per topic`

## Canonical Split Point

The correct split into two downstream flows is after a story becomes a canonical verified record.

Recommended split:

`intake -> normalize -> dedup -> fetch/parse -> primary evaluation/verification -> verified_story -> {reader_projection, knowledge_projection}`

This is the safest point because:

- duplicates have already been collapsed
- weak or unverifiable items have already been filtered
- both reader and knowledge flows start from the same audited object
- front-end feedback can update ranking and reprocessing policy without mutating raw evidence

## Two Downstream Projections

### Reader Projection

Optimized for human consumption:

- concise summary
- readable title and excerpt
- UI ranking
- clusters and related stories
- bias or source comparison when available
- Telegram/web/mobile delivery payloads

### Knowledge Projection

Optimized for durable machine-usable knowledge:

- claims
- entities
- evidence links
- relationships
- contradiction flags
- knowledge proposals for future skills and RAG stores

## Feedback Loop

Feedback from Telegram/web/mobile should not overwrite source truth directly.

It should be stored as an event stream:

- article rating
- relevance vote
- trust vote
- save/bookmark
- comment or correction suggestion
- hide or mute action

That feedback then affects:

- reader ranking
- source trust heuristics
- reprocessing priority
- knowledge proposal confidence

## Recommended Repository Direction

Current private repo is good as source-of-truth. Next modular step should move toward this layout:

```text
ai-news-system/
  app/                  # current FastAPI service
  runtime/              # current scanner/pipeline
  apps/
    web/                # Flutter web client
  docs/
  knowledge/
  integrations/
  agents/
  packages/
    shared_contracts/   # later: shared API/data contracts
    vertical_ai/        # later: AI topic rules
    vertical_fashion/   # later: fashion rules
```

## What This Means For Future Verticals

To launch a new topic later, the intended work should mostly be:

1. define a new vertical package
2. add sources and taxonomy
3. tune scoring and extraction rules
4. reuse the same reader and knowledge projections

If a new vertical requires rewriting ingestion or storage primitives, the architecture is not modular enough yet.
