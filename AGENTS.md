**The structure of the Home Repo (layout, repos, skills) is documented in
`INDEX.md` — read it first.**

- Communicate in the language a repo states in its AGENTS.md (English by
  default). Code comments and documentation in English.
- Never write outside the target repo's root. Use `<target-repo>/scratchpad/`
  for temporary files, caches and scripts; clean it after a confirmed commit.
- Base every action on verified facts from the codebase or documentation;
  ask before assuming. Resolve paths against the target repo root, never the
  current working directory.
- Keep shared tooling (e.g. `pi_shell.nix`, `vscode_shell.nix`) updated here
  in the Home Repo; repos take their copies from here.

## Shared agent rules

- Do not start analysis or implementation without explicit user instructions;
  drafting implementation plans is allowed without.
- If a requirement is incomplete or a fact is missing, ask the user before
  implementing.
- Decompose every task into subtasks before implementing.
- Plans live in `./plans/` of the target repo, named
  `snake_case_YYYY-MM-DD_HH-MM.md`; update them as subtasks complete.
- Read `STRUCTURE.md` in the target repo root before starting a task;
  update it whenever you add, remove or significantly modify a file,
  function or module.
- Before changing a function or shared helper, grep all its callers and fix
  the root cause once in the shared code.
- Run tests before declaring a task done; add reusable tests to the unit
  test suite.
- Preserve existing core functionality; change existing logic only if
  explicitly instructed. Ship complete code — no placeholders or TODOs in
  core logic.
- Comment *why* and *how* for all changes and new functions. Make every new
  function immediately reachable from the application. Remove all debugging
  code and dead code before finishing.
- Use parameterized queries / prepared statements only; never build queries
  or shell commands by string concatenation.
- Catch exceptions, log the technical detail, show users friendly messages —
  never raw stack traces.
- Write files in small parts to stay within context limits; process large
  files in chunks and store intermediate summaries in `scratchpad/`.
- Ask for confirmation before committing; commit with a precise,
  descriptive message.
- Stop and explain the blocker if the exact same test fails twice with the
  same root cause. Report an unexpected tool error before trying a
  substantially different approach. Stop and ask if 3+ tool calls made no
  progress on the same subproblem. Close any terminal you opened before
  opening a new one.
