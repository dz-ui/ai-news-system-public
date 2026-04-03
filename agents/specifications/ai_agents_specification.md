# AI Agents Specification

This document defines two bounded engineering agents for the AI agent platform. Both agents are structured tools, not autonomous decision makers. Their outputs must remain deterministic, reviewable, and suitable for human approval.

## 1. AI Knowledge Scanner Agent

### Purpose

Monitor information related to AI, LLM systems, automation, agent platforms, and developer tooling. Detect relevant updates, compare them against the knowledge base, and prepare structured review items for human action.

### Information Sources

- RSS feeds from vendors, research labs, standards bodies, and engineering publications
- Official APIs when available
- Official documentation changelogs and release notes
- Official blogs and product update feeds
- Secondary sources only as supplemental context, not as the primary source of record

### Processing Pipeline

1. Poll configured RSS feeds and APIs on a controlled schedule.
2. Normalize incoming items into a common schema with source, title, date, URL, topic tags, and summary.
3. Deduplicate by URL, canonical identifier, title similarity, and content fingerprint.
4. Classify items by domain such as AI models, agent systems, automation, developer tooling, governance, or platform operations.
5. Cross-check important items against additional independent sources when available.
6. Compare the item against the existing knowledge base to determine whether it is new, conflicting, overlapping, or already captured.
7. Generate a structured review card with confidence, evidence links, and recommended user actions.

### Data Verification Approach

- Prefer official sources over commentary or reposts.
- Require multi-source confirmation for high-impact claims when multiple sources exist.
- Mark single-source items explicitly when corroboration is not available.
- Preserve source links and publication dates for traceability.
- Separate confirmed facts from inferred implications.
- If verification is incomplete, state: `I don't know based on the given context.`

### Output Format

- Structured update card
- Topic classification
- Source list
- Change summary
- Comparison with existing knowledge
- Verification status
- Recommended action set

### User Interaction Model

Present each review card through Telegram with the following actions:

- `Save to knowledge base`
- `Ignore`
- `Request verification`
- `Compare with existing knowledge`

The agent does not update knowledge silently. It prepares reviewable items and waits for user action.

## 2. Freelancehunt Opportunity Agent

### Purpose

Monitor freelance opportunities relevant to the platform operator, analyze project fit, and prepare scored recommendations for manual review and proposal support.

### Information Sources

- Freelancehunt project listings
- Project detail pages
- Search or category result pages relevant to target services
- I don't know based on the given context whether an official Freelancehunt API suitable for this workflow is available.

### Processing Pipeline

1. Poll target listing sources on a controlled schedule with conservative request frequency.
2. Cache seen project IDs and timestamps to avoid duplicate processing and unnecessary repeated retrieval.
3. Extract project title, budget, posting date, client signals, requirements, and project text.
4. Normalize the project data into a common opportunity schema.
5. Score the opportunity across fit, complexity, expected value, urgency, and delivery risk.
6. Generate a recommendation tier such as high priority, selective, or low priority.
7. Produce a structured review card for Telegram and optional proposal-drafting follow-up.

### Data Verification Approach

- Use project IDs as the primary deduplication key.
- Recheck project availability before surfacing time-sensitive recommendations.
- Preserve the original project URL and captured timestamp.
- Distinguish extracted facts from interpretation such as fit or risk scoring.
- Mark ambiguous budgets, unclear scope, or missing technical constraints explicitly.
- Avoid hidden assumptions about client intent, stack, or timeline.

### Output Format

- Structured opportunity card
- Project summary
- Budget and timing snapshot
- Fit score
- Complexity score
- Value assessment
- Risk notes
- Recommendation tier

### User Interaction Model

Present each opportunity through Telegram with the following actions:

- `Open project`
- `Generate proposal`
- `Ignore`
- `Save for later`

The agent supports review and drafting workflows. It does not submit proposals or take external actions without direct user approval.

## 3. Shared Operating Constraints

- Both agents are bounded engineering components with explicit inputs, processing steps, and outputs.
- Both agents must produce structured records that can be audited later.
- Both agents must separate source evidence from scoring, inference, or recommendation.
- Both agents must support deduplication and traceable review history.
- Both agents must favor deterministic processing over open-ended interpretation.
