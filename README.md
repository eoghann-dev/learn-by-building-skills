# learn-by-building-skills

Global AI agent skills for **learning while you build**. Plan a project, break it into tickets, write your own tests, debug, and get reviewed, without the AI handing you the answer.

Installs once into your home directory, so the skills work in every project. No cloning the repo into each one.

## Why this exists

The older AI learning toolkits I tried were outdated: they used prompt files instead of the current skills format, VS Code's migrate button dropped me into an interactive Q&A I didn't need, and they burned tokens loading far more than necessary.

This repo is a rebuild around three ideas:

1. **You write the code.** The AI interviews, reviews, and verifies. It does not implement.
2. **Skills, not prompt files.** Each tool is a `SKILL.md` that loads only when relevant.
3. **Token-conscious by design.** Questions are batched and capped, files are read narrowly, and logs are append-only.

## The skills

| Skill | What it does |
|---|---|
| `spec-interview` | Interviews you about a project, recommends an answer to each question, then writes `PROJECT.md` and concise specs |
| `ticket-ledger` | Plans vertical-slice tickets into `TICKETS.md`, verifies a finished ticket against its acceptance criteria, writes the commit message, and marks it Done |
| `arch-tutor` | Interviews you through the design of one feature. You design, it challenges |
| `test-tutor` | Guides you to write your own tests (TDD): contract, edge cases, predict-then-run |
| `debug-tutor` | Walks you through hypothesis-driven debugging instead of giving the fix |
| `review-tutor` | Senior-style code review that asks questions instead of rewriting your code |
| `explain-tutor` | You teach a concept back from memory, then it assesses the gaps |
| `learning-review` | Reads your learning logs, finds recurring patterns, and quizzes you on them |
| `commit-message` | Writes a Conventional Commits message from your staged changes |

### Suggested workflow

```
spec-interview  ->  PROJECT.md + docs/specs/
ticket-ledger   ->  TICKETS.md (T-000 scaffolding, then vertical slices)

for each ticket:
  arch-tutor     (if the design is non-trivial)
  test-tutor     (write tests first)
  ...you implement...
  debug-tutor    (when stuck)
  ticket-ledger  check T-00X  ->  verdict + commit message + marked Done
  review-tutor / explain-tutor  (to lock in what you learned)
```

## Install

Requires an agent that supports Agent Skills, such as GitHub Copilot in VS Code.

```bash
git clone https://github.com/eoghann-dev/learn-by-building-skills.git
cd learn-by-building-skills
./install.sh            # macOS, Linux, WSL, Git Bash
```

```powershell
.\install.ps1           # Windows PowerShell
```

By default the skills are **linked**, so `git pull` updates them everywhere. Use `--copy` (`-Copy` on Windows) if you prefer copies, and re-run after pulling.

Other options: `--force` to replace a same-named skill, `--uninstall` to remove what this repo installed (your learning logs are kept).

Skills go to `~/.copilot/skills/`, which VS Code reads as personal skills. To target another agent, set `SKILLS_DIR`, for example `~/.claude/skills` or `~/.agents/skills`. Restart VS Code afterward.

## Use

In Copilot chat, type `/` and pick a skill, or just mention it by name:

```
/spec-interview  I'm building a booking app for ...
/ticket-ledger   plan tickets
/test-tutor      I'm about to implement parseDuration()
/ticket-ledger   check T-003
```

## Learning log

The installer creates `~/.ai-learning/` once, shared across all your projects:

| File | Holds |
|---|---|
| `mistakes.md` | Recurring errors, tagged by category |
| `concepts.md` | Concepts you have explained back, with confidence |
| `questions.md` | Open questions to revisit |
| `review.md` | Things to review again |

Skills only ever **append** one short line at a time and never read a whole log, which keeps token use flat as the logs grow. Your logs are never overwritten by the installer.

## Token-saving design

- Short skill descriptions that say exactly when to trigger
- Interviews capped by round or one question per turn, and anything you already stated is never re-asked
- Narrow reads: a single ticket section, a `git diff`, or one spec file, never the whole repo
- One ledger file (`TICKETS.md`) with a status table on top

## Repo layout

```
learn-by-building-skills/
├── skills/
│   ├── spec-interview/SKILL.md
│   ├── ticket-ledger/SKILL.md
│   ├── arch-tutor/SKILL.md
│   ├── test-tutor/SKILL.md
│   ├── debug-tutor/SKILL.md
│   ├── review-tutor/SKILL.md
│   └── explain-tutor/SKILL.md
├── learning-templates/
├── install.sh
├── install.ps1
└── README.md
```

## Roadmap

- [ ] `api-tutor`: learn an API by examining its purpose, assumptions, tradeoffs, and failure modes
- [ ] `autopsy-tutor`: turn a meaningful bug into a short learning diagnosis
- [ ] `exam-tutor`: test understanding through prediction, explanation, application, and transfer
- [ ] Demo GIF in this README

## Credits

Inspired by Manware's AI Learning Toolkit. This is an independent rewrite around the Agent Skills format.

## License

MIT