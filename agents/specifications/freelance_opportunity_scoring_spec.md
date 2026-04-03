# Freelance Opportunity Scoring Specification

## 1. Purpose

This document defines how a future Freelance Opportunity Agent should evaluate freelance projects in a consistent, explainable, engineering-oriented way. The scoring model is intended to support project review, ranking, and recommendation, while keeping the reasoning visible and bounded by repository knowledge rather than unsupported assumptions.

## 2. Scope

This scoring model is intended for freelance opportunities that are at least partially relevant to the current practical skill profile.

Primary target categories:

- automation tasks
- parser and scraping tasks
- browser automation where technically feasible
- API integrations
- Google Sheets and Apps Script work
- small backend utilities
- data processing tasks
- Excel, CSV, JSON, XML, and mixed-format transformation work
- marketplace import preparation, QA, and synchronization tasks
- internal business tools
- light website support tasks when scope is narrow and clearly defined

The model is not intended for broad product-delivery authority, undefined enterprise contracts, or full-stack or infrastructure-heavy engagements that exceed the current evidence-backed fit profile.

## 3. Inputs

The future agent should score a project using only available, attributable inputs.

Primary project inputs:

- project title
- project description
- platform category or subcategory if available
- budget or visible compensation range
- deadline or timing expectations if available
- required technologies explicitly mentioned
- requested deliverables
- stated scope limits or lack of them
- visible client messages or clarifications if available

Repository-backed context inputs:

- `agents/skills/freelance_persona.md`
- `agents/skills/freelance_skills_consolidated.md`
- `knowledge/freelance/project_fit_rules.md`
- `knowledge/freelance/risk_patterns.md`
- `knowledge/freelance/score_weights.md`
- `knowledge/freelance/technologies.md`
- `knowledge/freelance/problem_types.md`
- `knowledge/freelance/workflows.md`
- `knowledge/freelance/tools.md`
- similarity signals from the `Freelance/` archive when a project resembles previously analyzed work

Derived analysis inputs:

- extracted problem type
- extracted required tools or technologies
- inferred scope breadth
- visible risk signals
- strategic usefulness for skill growth or portfolio value

If a required fact is missing, the agent should treat it as uncertainty rather than inventing it.

## 4. Analysis Pipeline

The future agent should evaluate each project through the following sequence:

1. Ingest the project record.
2. Normalize the text into a reviewable project summary.
3. Classify the likely problem type.
4. Extract mentioned technologies, deliverables, budget signals, and deadline signals.
5. Compare the project category and implied scope against `project_fit_rules.md`.
6. Compare required technologies and workflows against the consolidated freelance skill profile and archived practical evidence.
7. Evaluate known risks using `risk_patterns.md`.
8. Apply the scoring dimensions and weighting policy from `score_weights.md`.
9. Apply explicit risk penalties.
10. Produce a total score, recommendation band, and short explanation.
11. Mark uncertainty where key facts remain unresolved.

The output should remain deterministic and reviewable. Similar project inputs should produce similar reasoning and similar score patterns.

## 5. Scoring Dimensions

The scoring model must use the repository knowledge layer, especially the fit rules, risk patterns, and score weights policy.

### Skill Match

- Measures: How closely the project aligns with the strongest current skill areas.
- Increases when: The project centers on automation, parsers, integrations, Google Sheets or Apps Script workflows, data pipelines, marketplace QA, or small backend utilities.
- Decreases when: The project mainly depends on unfamiliar or weakly supported delivery areas.

### Experience Match

- Measures: How strongly the project resembles practical work already supported by repository evidence.
- Increases when: Similar work appears in the `Freelance/` archive or consolidated skill summaries.
- Decreases when: The stack or project type is only theoretically familiar or appears only once in a weak way.

### Complexity Fit

- Measures: Whether the project complexity is appropriate for the current delivery profile.
- Increases when: The project is bounded, staged, and decomposable into MVP, audit, validation, or pilot steps.
- Decreases when: The project implies platform-wide ownership, undefined architecture depth, or mixed multi-system scope.

### Requirement Clarity

- Measures: How clearly the project defines scope, outputs, dependencies, and acceptance conditions.
- Increases when: Inputs, outputs, technologies, and constraints are explicit.
- Decreases when: The brief is vague, contradictory, or hides major scope behind small-task wording.

### Budget Adequacy

- Measures: Whether the probable compensation matches the implied effort and risk.
- Increases when: The budget is realistic relative to the technical workload.
- Decreases when: The budget appears far below the likely implementation effort or testing burden.

### Learning Value

- Measures: Whether the project adds useful adjacent capability without creating disproportionate delivery risk.
- Increases when: The project is a controlled stretch near existing strengths.
- Decreases when: The project is risky in ways that overwhelm any realistic learning benefit.

### Portfolio Value

- Measures: Whether the project strengthens future positioning in core freelance focus areas.
- Increases when: The project is reusable as strong evidence in automation, parsing, integrations, spreadsheet tooling, or marketplace workflows.
- Decreases when: The project is strategically weak, one-off, or outside the intended niche.

### Risk Penalty

- Measures: The negative effect of visible scope, budget, technical, communication, or delivery risks.
- Increases in penalty when: Major red flags appear in the brief or surrounding context.
- Decreases in penalty when: Risks are explicitly controlled by clear scope, validated access, pilot-first delivery, or accepted templates and constraints.

## 6. Risk Penalty Model

Risk penalties must be explicit and visible in the final evaluation.

Penalty rules:

- Apply penalties separately from positive scoring dimensions.
- Do not hide major red flags inside a vague summary.
- A serious red flag such as unclear scope, unrealistic budget, inaccessible dependencies, or high technical uncertainty should visibly reduce the final attractiveness.
- Multiple medium risks should combine into a stronger visible penalty.
- A project with strong technical overlap can still fall into `Caution` or `Skip` if the penalty burden is high enough.

Typical penalty sources:

- unclear scope
- hidden complexity
- unrealistic deadline
- weak budget relative to likely effort
- missing technical access
- unsupported third-party assumptions
- high operational consequence without staged rollout

## 7. Recommendation Bands

### Apply

- Score range: `80-100`
- Meaning: Strong fit, manageable risk, clear enough scope, and good practical value.
- Recommended action: Prepare a technically grounded proposal and pursue actively.

### Good Candidate

- Score range: `65-79`
- Meaning: Good fit with some controlled uncertainty or moderate risk.
- Recommended action: Consider applying with bounded scope, clear assumptions, or an audit-first / MVP-first entry.

### Caution

- Score range: `45-64`
- Meaning: Some positive overlap exists, but risks, complexity, or weak scope clarity materially reduce confidence.
- Recommended action: Apply only if the project can be narrowed, validated, or re-scoped safely.

### Skip

- Score range: `0-44`
- Meaning: Low fit, excessive risk, weak compensation, or unclear delivery conditions.
- Recommended action: Do not pursue unless the scope changes substantially.

## 8. Explanation Requirements

Every scored project should include:

- total score
- recommendation band
- key positive factors
- major risks
- short reasoning
- whether the project is strategically useful
- visible uncertainty notes when key facts are missing

The explanation must be concise but sufficient to show why the score was assigned. The future agent should not return only a number.

## 9. Human Review Rules

The scoring system is a decision-support tool, not a final decision maker.

Rules:

- The user remains the final decision maker.
- Every score must be reviewable.
- Uncertainty must be visible.
- Unsupported assumptions must not be presented as facts.
- The future agent should prefer explicit “unknown” markers over hidden confidence.
- Human review should be able to override the recommendation band when new context becomes available.

## 10. Future Extensibility

The scoring model may later evolve using observed outcomes, but only through controlled knowledge updates.

Likely future extensions:

- project history calibration against real accepted and rejected opportunities
- proposal conversion feedback
- win/loss outcome tracking
- platform-specific scoring adjustments
- better similarity matching against archived project materials
- confidence scoring based on completeness of the input brief

These changes should update the scoring policy transparently rather than silently changing project rankings without explanation.
