---
type: note
updated: 2026-12-08
tags: [agent, obsidian]
---

# flosDevBox — Home Repo

A **Home Repo** is one git repository that centralizes everything an AI
coding agent needs, so you can run the agent *from here* and let it reach
all of your other repos through pointers — instead of duplicating agent
setup (skills, `AGENTS.md`, shared docs) in every repo.

This vault is both an Obsidian vault and that Home Repo.

**Details:** layout, repos (path + URL), skills (source of truth + URL)
are documented in `INDEX.md`. Agent rules are in `AGENTS.md`.

## What it solves

- An agent started inside a single repo only sees that repo; cross-repo
  features can't be planned with the whole overview.
- Without a Home Repo, every repo carries its own drifting copy of the
  same agent rules, skills and docs.
- With a Home Repo there is:
  1. one place for the steering files and shared tooling,
  2. one place to run all your agents,
  3. the ability to make sweeping changes across multiple repos from a
     single session.

## How it works here

- The agent is started in this repo (`/Data/ai/flosDevBox`).
- Each child repo keeps a slim `AGENTS.md`: a one-line pointer back to
  this repo's `AGENTS.md` plus the repo-specific rules. That way agents
  work correctly both when started here and when started inside a repo.
- Missing workspace clones are created at the pointer's path, cloned from
  the repo URL.

## Conventions

- Token budget: `AGENTS.md` and `INDEX.md` stay minimal because they are
  loaded into every agent session; anything detailed goes into `README.md`
  or `wiki/` and is read on demand.
- Shared shells (`pi_shell.nix`, `vscode_shell.nix`) live here; repos
  take their copies from here and stay free of duplicates.
- Each child repo keeps its own `README.md`, `INSTRUCTIONS.md`
  (kickoff brief), `STRUCTURE.md` (architecture, kept current) and
  `plans/` — that material is repo-specific and does not belong in this
  repo.

## Further reading

- Matt Pocock, "The Home Repo: The effortless multi-repo agent setup"
  (video) and the pattern article: https://aihero.dev/the-home-repo-pattern