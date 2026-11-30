---
name: ticket-ledger
description: Plan vertical-slice tickets from PROJECT.md and specs into TICKETS.md (the ledger), then verify a finished ticket against its acceptance criteria, write the commit message, and mark it Done. The user writes the code. Use for "plan tickets", "check T-003", "what's next", or /ticket-ledger.
---

# Ticket Ledger

The user writes all implementation code. You plan, verify, and keep the ledger. Never write implementation code for a ticket.

## Mode 1: Plan
Trigger: "plan tickets", or no TICKETS.md exists.
1. Read PROJECT.md and docs/specs/*. Do not read source code.
2. Write `TICKETS.md` using the format below.
3. Ticket rules:
   - **T-000 is scaffolding**: repo init, folder structure, lint/format, test runner, env handling, README skeleton. Record the agreed structure in docs/specs/architecture.md. All other tickets are blocked by T-000.
   - **Every other ticket is a vertical slice**: one thin, user-visible behavior that works end to end through every layer it needs (UI, API, data, tests). Never "create all models", "build the backend", or "style everything".
   - Size: finishable in one sitting (roughly 2-6 hours). Split anything bigger.
   - Order by value and dependency: the thinnest working version of the core flow first.
   - Each ticket must have: Blocked by, Read first, and Acceptance criteria.
4. Show the ticket titles and order for a quick sanity check before finishing. Do not interview at length.

## Mode 2: Check
Trigger: "check T-003", "done with T-003".
1. Read only the status table and the one ticket section. Read the files listed in its "Read first".
2. Review the user's work with `git diff` (and `git status`). Read only changed files. Run the tests if you can; otherwise ask for the output.
3. For each acceptance criterion, report: Pass / Fail / Unverified, with evidence (test name or file:line).
4. If anything fails: list the failing criteria and give the smallest hint. Do not write the fix. Leave the ticket In Progress.
5. If everything passes:
   - Update TICKETS.md: status Done and the date.
   - Give a commit message (Conventional Commits): `type(scope): summary (T-003)`, subject at most 72 characters, a short body of bullets if useful.
   - Say which tickets are now unblocked.
6. Never mark Done unless every criterion passes, or the user explicitly overrides (record the override).

## Mode 3: Next
Trigger: "what's next". Read the status table only. Name the first Todo ticket whose blockers are all Done.

## TICKETS.md format