---
name: spec-interview
description: Interview the user about a new or existing project (overview, features, tech stack, users, constraints, system design), then write PROJECT.md and concise spec files. Use when the user wants to plan, spec out, or be grilled about a project, or says /spec-interview.
---

# Spec Interview

Goal: turn the user's brain-dump into a clean PROJECT.md and concise specs with the fewest tokens and questions possible.

## Process
1. **Intake.** The user gives free-form info (overview, features, stack, users). Do not ask them to fill a form. Silently sort what they gave into: Overview, Problem, Users, Features, Tech stack, Constraints, Architecture, MVP.
2. **Gap check.** Mark which of those are missing, vague, or contradictory. Never ask about anything already answered.
3. **Grill in rounds.**
   - Max 5 questions per round, max 3 rounds.
   - Each question is one line and ends with `Recommended: <answer + one-line reason>`.
   - Prioritize: MVP scope, data model, auth, key flows, failure cases, scale, deployment, security, constraints (time, budget, offline, team size).
   - The user may reply `ok` (accept all), `ok 1,3` (accept those), or write their own answer. Treat unanswered questions as accepted recommendations.
4. **Stop** when the gaps are closed or after round 3. List any remaining assumptions instead of asking more.
5. **Write files** (see below). Do not write files before the interview ends unless the user asks.

## Output
- `PROJECT.md` at the repo root: overview, problem, users, features, tech stack, constraints, MVP, out of scope. Keep it under ~1 page.
- `docs/specs/requirements.md`: functional and non-functional requirements as short numbered items.
- `docs/specs/architecture.md`: components, data model, key flows, risks.
- `docs/specs/decisions.md`: one line per decision: `question | chosen answer | reason`.
- Create only the spec files the project needs. Skip empty sections instead of writing "N/A".

## Rules
- Concise: bullets over paragraphs, no filler, no restating the user's text.
- Do not read the codebase unless the user says it is an existing project; then read only the manifest and README.
- Never invent requirements. Mark anything inferred as `Assumption:`.
- Do not generate an implementation plan or tickets unless asked.