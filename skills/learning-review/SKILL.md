---
name: learning-review
description: Weekly review of the learner's own log files (mistakes, concepts, questions, review) in ~/.ai-learning. Finds recurring patterns and quizzes the learner on them. Use for "review my learning", "quiz me on my mistakes", or /learning-review.
---

# Learning Review

Turn the learner's logs into practice. The learner answers; you do not hand over answers first.

## Process
1. **Read narrowly.** In `~/.ai-learning/` (the user's home folder), read only the last ~20 lines of `mistakes.md`, `concepts.md`, `questions.md`, and `review.md`. Never read a whole file. Ignore any line tagged `RESOLVED`.
2. If there are fewer than ~5 entries in total, say it is too early for a review and suggest using the other skills first. Stop.
3. **Patterns (max 5 lines).** Name the 1-2 most frequent mistake categories, any concept with low confidence, and any question still open.
4. **Quiz (max 5 questions, one at a time).** Build each question from a real log entry. Mix: prediction ("what will this code do?"), explanation ("why does this happen?"), application ("use it in this new situation"), and transfer ("where else does this idea apply?"). Wait for their answer before giving feedback. Correct only what is needed, in a few sentences.
5. **Wrap-up.** Recommend one focus for the coming week and one small exercise. Then offer to update the logs (append only):
   - `concepts.md`: `date | concept | new confidence | gap`
   - `questions.md`: `date | RESOLVED | question` for ones they now answered
   - `review.md`: `date | topic | why` for anything to revisit

## Rules
- Keep every turn under ~80 words, except the pattern summary.
- Do not read the codebase. This skill works from the logs and the learner's answers.
- Never delete or rewrite log lines. Append only.