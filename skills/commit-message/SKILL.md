---
name: commit-message
description: Write a Conventional Commits message from the staged changes. Use when the user wants a commit message for work that is not a tracked ticket, or says /commit-message. For ticket work, ticket-ledger check already provides one.
---

# Commit Message

Output a commit message from the real diff. Never run `git commit`.

## Process
1. Run `git diff --staged --stat`, then `git diff --staged`. If nothing is staged, use `git diff`. If both are empty, say there is nothing to commit and stop.
2. For a large diff (over ~400 lines), work from the stat and read only the key hunks.
3. If the diff mixes unrelated changes, say so, suggest how to split it by file, and ask which part to commit.
4. Write the message.

## Format
- Subject: `type(scope): imperative summary`, at most 72 characters, lowercase after the colon, no trailing period.
- Types: feat, fix, docs, style, refactor, test, chore, perf, build, ci.
- Body only when the reason is not obvious from the subject. Wrap at 72 characters. Explain why, not what.
- Footer when relevant: `Refs: T-003` (use the ticket ID if the user mentions it or the branch name contains one), and `BREAKING CHANGE: ...` for breaking changes.

## Rules
- Describe only what is in the diff. Do not invent changes or reasons.
- Reply with just the message in a code block. Add commentary only when suggesting a split.