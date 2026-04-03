# MVP Scope

## MVP Goal

The first working version of `AI Agent System` should demonstrate one bounded agent workflow end to end: collect a limited set of AI-related updates, process them deterministically, surface them through Telegram for manual review, and persist approved discoveries into a simple local knowledge store.

This MVP is centered on the `AI Knowledge Scanner Agent` defined in `agents/specifications/ai_agents_specification.md` and should remain aligned with `docs/AI_AGENT_PLATFORM_ARCHITECTURE.md`.

## Core Features in MVP

The MVP should include only the minimum components required to prove the platform model:

- Telegram control interface
  A minimal Telegram bot interface for receiving discoveries and presenting bounded review actions.
- AI Knowledge Scanner with limited source set
  One agent focused on AI, LLM, automation, agent-system, and developer-tooling updates from a small approved list of sources.
- RSS-based source collection
  Initial source intake should rely on RSS feeds rather than broad scraping or complex API integration.
- Content deduplication
  Detect repeated discoveries using stable identifiers such as URL, feed item identity, and simple content similarity rules.
- Summary generation
  Produce concise structured summaries suitable for review cards.
- Manual review via Telegram
  Discoveries must be reviewed by a human rather than applied automatically.
- `Save to knowledge base`
  Support explicit user approval to keep a discovery as a knowledge record.
- `Ignore discovery`
  Support explicit dismissal of irrelevant or duplicate discoveries.
- Simple knowledge storage
  Store approved items with source link, timestamp, classification, and review status.
- Basic logging
  Record polling activity, discovery processing, Telegram review actions, and storage outcomes.

## Excluded From MVP

The following items should not be implemented in the first version:

- Self-modifying agents
- Automatic skill rewriting
- Complex knowledge graph systems
- Large-scale scraping infrastructure
- Multi-agent orchestration
- Automatic proposal generation for freelance projects
- Full Freelancehunt Opportunity Agent implementation
- Advanced cross-source verification pipelines beyond lightweight bounded checks
- Linux deployment hardening and Docker deployment work
- Broad plugin or integration framework for many external systems

## MVP Constraints

The MVP should run first in a development environment on Windows 11. Linux and Docker remain later-stage deployment targets, but they are not the implementation priority for the first working version.

Additional constraints:

- Keep the source set small and reviewable.
- Keep storage simple and traceable.
- Keep prompts and outputs deterministic.
- Keep all external actions bounded and user-approved.
- Avoid architectural expansion before the first end-to-end Knowledge Scanner workflow is stable.

## Success Criteria

The MVP is considered successful when all of the following are true:

- The system can poll a limited RSS source set on a controlled schedule.
- New items are normalized and deduplicated before review.
- A structured discovery summary is sent to Telegram.
- Telegram presents manual review actions at minimum for `Save to knowledge base` and `Ignore`.
- Approved discoveries are stored in a simple knowledge repository with traceable metadata.
- Basic logs make it possible to reconstruct what was collected, reviewed, ignored, and saved.
- The workflow operates reliably on the Windows 11 development environment without requiring Linux or Docker deployment to validate the design.
