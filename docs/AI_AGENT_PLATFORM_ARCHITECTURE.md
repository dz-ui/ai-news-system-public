# AI Agent Platform Architecture

## 1. Platform Purpose

The AI agent platform is a separate engineering system that inherits LM-platform discipline for modular skills, structured prompts, deterministic documentation, and controlled governance. It is not part of BOT_LM runtime. Its purpose is to run bounded agents that collect information, transform it into structured review artifacts, and support human-approved actions without becoming an autonomous decision system.

## 2. Core Agent Layer

The initial core agent layer contains two operational agents:

- `AI Knowledge Scanner Agent` for monitoring AI, LLM, automation, agent-system, and developer-tooling information.
- `Freelancehunt Opportunity Agent` for monitoring freelance opportunities, scoring relevance, and supporting proposal workflows.

These agents run as bounded components with explicit inputs, processing pipelines, output schemas, and approval checkpoints. Documentation and proposal support are provided through reusable skills and prompt modules rather than as unrestricted background automation.

## 3. Shared Core Components

All agents depend on a shared platform core with the following responsibilities:

- Raw archive readers for preserved practical experience sources such as `Freelance/` and `Documents/`
- Source adapters for RSS, APIs, website retrieval where permitted, and Telegram messaging.
- Input normalization for converting raw source data into stable internal records.
- Deduplication and comparison services for detecting overlap, repeated items, and knowledge conflicts.
- Rule-based analysis services for scoring, classification, and risk labeling.
- Prompt execution services for structured LLM tasks with versioned templates and constrained output formats.
- Review queue management for items awaiting user action.
- Persistent storage for knowledge records, cached source identifiers, audit logs, and generated artifacts.
- Configuration management for source lists, polling intervals, scoring rules, and approval thresholds.

## 4. Skill System

The platform uses modular skills as reusable behavior units. A skill is a versioned specification containing trigger metadata, task instructions, and optional bundled references or scripts. Skills are used to keep agent behavior composable and context-efficient.

Skill system rules:

- Treat prompts as executable engineering specifications.
- Keep trigger metadata, detailed instructions, and optional resources separated.
- Prefer revision of existing skills over uncontrolled duplication.
- Allow agents to call only the skills explicitly attached to their role or task stage.
- Record which skill version influenced each generated output.

## 5. Knowledge Base

The knowledge base is a controlled repository of structured records, not a passive note dump. It stores confirmed knowledge items, pending proposals, source references, revision history, comparison results, and review decisions.

Knowledge base rules:

- Preserve raw experience archives such as `Freelance/` and `Documents/` separately from normalized knowledge records.
- Store each knowledge item with source links, timestamps, classification tags, and verification status.
- Separate confirmed entries from proposed updates and unresolved conflicts.
- Preserve revision history instead of overwriting prior states without trace.
- Support comparison between new findings and existing entries before any update is applied.
- Reject silent background mutation of important records.

## 6. Self-Update Governance

The platform follows a `proposal -> review -> apply` model for self-update. Self-update in this context means changing prompts, skills, source configurations, scoring logic, knowledge records, or operational rules. It does not mean uncontrolled self-modifying runtime behavior.

Governance rules:

- Generate a proposal artifact describing the intended change, supporting evidence, and expected impact.
- Route the proposal to a review stage with structured diff or comparison output.
- Require human approval for important changes, including skill changes, knowledge base updates with operational impact, source-list changes, policy changes, and agent-behavior changes.
- Apply only approved changes and record the approval event.
- Preserve rollback capability by keeping prior versions of prompts, skills, and knowledge records.

## 7. Runtime and Scheduler Model

The platform is Linux server oriented and runs in Dockerized form. Runtime responsibilities are separated so that polling, agent execution, review delivery, and storage operations are independently observable and restartable.

Runtime model:

- A scheduler triggers controlled polling and periodic maintenance jobs.
- Worker containers execute bounded agent pipelines.
- A control service manages review queues, action dispatch, and platform configuration.
- A prompt execution service handles structured LLM calls with versioned templates.
- Persistent storage services keep knowledge records, caches, and logs outside ephemeral containers.

The scheduler must enforce conservative polling intervals, retry limits, and backoff policies to preserve deterministic behavior and avoid unnecessary source load.

## 8. Telegram Control Layer

Telegram is the primary human control interface for review and action handling. It is a control layer, not the system of record.

Telegram responsibilities:

- Deliver structured review cards generated by agents.
- Present action buttons tied to explicit platform operations.
- Capture user decisions with timestamps and operator identity.
- Return selected actions to the control service for execution.
- Surface verification requests, deferred items, and status updates.

Agent actions exposed through Telegram must map to bounded backend operations such as `save`, `ignore`, `request verification`, `compare`, `open project`, `generate proposal`, or `save for later`.

## 9. Deployment Architecture

The default deployment target is a Linux server running Docker containers on a private internal network with persistent mounted storage. The architecture should support small initial deployments without preventing later separation of services.

Deployment structure:

- One container group for agent workers and scheduled jobs.
- One container group for control and Telegram integration.
- One persistent storage layer for structured records, caches, artifacts, and logs.
- One configuration layer for versioned prompts, skills, source definitions, and operational rules.

The platform must survive container restarts without losing knowledge records, cached IDs, or audit history.

## 10. Safety and Governance Rules

Safety is enforced through explicit operating constraints:

- Do not treat agents as autonomous decision makers.
- Do not allow silent external actions such as proposal submission or irreversible knowledge mutation.
- Do not accept unsupported claims without clear source attribution.
- Mark unresolved uncertainty explicitly.
- Keep human approval in the loop for important changes and externally visible actions.
- Preserve deterministic output structures so reviews remain auditable.
- Separate evidence, inference, scoring, and recommendation in every review artifact.

## 11. Observability

Observability must support diagnosis, audit, and operational review rather than only runtime health.

Required observability outputs:

- Job execution logs with timestamps, agent identity, and source scope.
- Polling history, rate-control events, retries, and failures.
- Prompt version, skill version, and output artifact identifiers for each generated result.
- Review actions and approval history.
- Deduplication and comparison decisions.
- Knowledge base update history and rollback references.

Logs and artifacts must be persisted so that operator decisions and agent behavior can be reconstructed later.

## 12. Extensibility Model

The platform must allow new agents to be added without reworking the full runtime. Extensibility is achieved by keeping agents bounded and moving reusable logic into shared platform services and modular skills.

Extensibility rules:

- Define each new agent through a clear purpose, source set, processing pipeline, output schema, and user action model.
- Reuse shared components for scheduling, prompt execution, logging, comparison, storage, and Telegram delivery.
- Keep skill modules independent so multiple agents can reuse the same documentation, analysis, or proposal-support behavior.
- Version prompts, skills, and output schemas so new agents do not break existing review workflows.
- Require the same proposal -> review -> apply governance path for significant extensions.
