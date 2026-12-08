**This:** Home Repo layout & repos: see `INDEX.md` (read it first).

## Shared agent rules

- Reply in the language the repo's AGENTS.md states (English by default); code comments/docs always in English.
- Never write outside the target repo's root. Use `<target-repo>/scratchpad/` for temp files; clean it after a confirmed commit.
- Base every action on verified facts from code/docs; ask before assuming. Resolve paths against the target repo root, never the cwd.
- No analysis/implementation without explicit user instructions (plan drafting OK). If a requirement is incomplete, ask before implementing.
- Decompose every task into subtasks first.
- Plans live in `./plans/` of the target repo, named `snake_case_YYYY-MM-DD_HH-MM.md`; update them as subtasks complete.
- Read `STRUCTURE.md` in the target repo root before starting; update it on any file/function/module add, removal, or significant change.
- Before changing a function or shared helper, grep all its callers; fix the root cause once in the shared code.
- Run tests before declaring a task done; add reusable tests to the unit test suite.
- Preserve existing core functionality; change existing logic only if explicitly instructed. Ship complete code — no placeholders/TODOs in core logic.
- Comment *why* and *how* for all changes and new functions; make every new function immediately reachable from the app. Remove debugging code and dead code before finishing.
- Parameterized queries / prepared statements only; never build queries or shell commands by string concatenation.
- Catch exceptions, log the technical detail, show users friendly messages — never raw stack traces.
- Write files in small parts; chunk large files, storing intermediate summaries in `scratchpad/`.
- Ask for confirmation before committing; commit with a precise, descriptive message.
- If the same test fails twice with the same root cause: stop and explain the blocker. Stop and ask after 3+ tool calls with no progress on one subproblem; report unexpected tool errors first.
- Close any terminal you opened before opening a new one.
