**This:** Home Repo layout & repos: see `INDEX.md` (read it first).

The `plans/` and `scratchpad/` principles apply to workspace repos (target repos) only — the Home Repo itself keeps neither; no plan file is created here, work is tracked in the target repo's plan instead.

## Shared agent rules

- Reply in the language the repo's AGENTS.md states (English by default); code comments/docs always in English.
- Never write outside the target repo's root (workspace directory). Use `<target-repo>/scratchpad/` for temp files; clean it after a confirmed commit.
- Plans live in `./plans/` of the target repo, named `snake_case_YYYY-MM-DD_HH-MM.md`; update them as subtasks complete.
- Read `STRUCTURE.md` in the target repo root before starting; update it on any file/function/module add, removal, or significant change.
- git-safeguard (pi) blocks git WRITE commands before they run, including ones that look read-only (e.g. `git merge-base`). Use read-only equivalents for inspection (`git rev-list --count a..b`, `git branch --contains`, `git status`); route real writes through the normal confirmed commit/push flow.
- Guardrail convention: a repo with tests ships ONE documented check command (recorded in its STRUCTURE.md), wired to a CI job or the shared pre-commit hook (`tools/pre-commit` in this Home Repo); a suite that only runs in your head is not wired.
- If the same test fails twice with the same root cause: stop and explain the blocker. Stop and ask after 3+ tool calls with no progress on one subproblem; report unexpected tool errors first.
- Write documents meant to be read by the user (handbooks etc.) in HTML so that anyone can read them without having to use a markdown reader. Layout template for per-workspace handbooks: `docs/templates/handbook-template.html` (copy to `<workspace>/HANDBOOK.html`, fill placeholders, duplicate the section block).

## Agent skills

### Issue tracker

Two lanes: user-reported issues live in GitHub Issues of `OriginalJohann/flosDevBox` (`gh` CLI); personal development work lives in local markdown under `.scratch/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary, label string = role name: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` at the repo root, ADRs in `docs/adr/`. See `docs/agents/domain.md`.
