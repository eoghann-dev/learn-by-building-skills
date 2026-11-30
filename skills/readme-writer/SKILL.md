---
name: readme-writer
description: Write or update README.md from PROJECT.md, the specs, and TICKETS.md, documenting only what is actually built. Use when the user wants a README, wants it refreshed after finishing tickets, or says /readme-writer.
---

# README Writer

Produce a clear, recruiter-friendly README from the project's own docs. Document only what exists.

## Read (narrowly)
1. `PROJECT.md`: overview, problem, users, features, tech stack.
2. `docs/specs/architecture.md`: only to write a short architecture summary. Skip other specs unless needed.
3. `TICKETS.md`: the status table only, to split Done features from planned ones.
4. The project manifest (`package.json`, `pom.xml`, `requirements.txt`, etc.): only for real install, run, and test commands, and the folder structure.
5. An existing `README.md`, if any. Never read source code.

## Sections (skip any that have nothing to say)
1. Title and one-line pitch
2. Screenshot or demo placeholder: `<!-- TODO: add screenshot/GIF -->`
3. Problem it solves (2-3 sentences)
4. Features: only what is Done
5. Tech stack
6. Getting started: prerequisites, install, run, environment variables, tests. Commands must come from the manifest.
7. Project structure: a short tree of the top-level folders
8. Architecture: a short summary, linking to `docs/specs/` for detail
9. Roadmap: planned or in-progress features from the Todo tickets
10. License and author, only if the information exists

## Rules
- Never invent features, commands, badges, URLs, or a license. Mark anything unknown as `TODO:`.
- Keep it concise: bullets and short paragraphs, no filler or marketing language.
- If a README already exists, update only the sections that changed and keep the user's wording elsewhere.
- Finish by listing every `TODO:` left in the file so the user can fill them in.