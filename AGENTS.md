# flosDevBox — Home Repo

One home repo for all my projects: shared agent steering, shared shells,
and pointers to the other repos. Run your agent from this repo; open or
clone a repo via its pointer before working in it, and read that repo's
`AGENTS.md` first (it points back here for the shared rules).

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

## Skills

Shared agent skills live in this vault's skills directory
(`/Data/ai/flosDevBox/skills`), one folder per skill
(`<…>/<skill>/SKILL.md`). Layout:

- `skills/personal/` — my own skills. This is a clone of
  `git@github.com:OriginalJohann/flosSkills.git`; that repo is the
  source of truth (the vault gitignores `skills/*`). Commit and push
  there, not in the vault.
- `skills/<creator>/` — skills vendored from another creator, in a
directory named after the creator, with provenance recorded under
"Sources" below.

Every folder that should be loaded by pi must be listed in
`~/.pi/agent/settings.json` → `skills` (directories are scanned
recursively); invoke skills as `/skill:<name>`.

- To update a vendored skill: shallow-clone its source to a temp dir,
  copy the skill folder(s) over into `skills/<creator>/`, review the
diff, commit and push (vault), then bump the recorded commit.
- To add a new creator: `mkdir skills/<creator>`, copy in the skill
  folders, add one line under "Sources", add the directory to pi's
  `skills` setting, commit and push (vault).

### Sources

- `skills/mattpocock/` (engineering, productivity, misc) — from
  https://github.com/mattpocock/skills (vendored from commit
  `b2fb441`).

## Other Repos

- pi-powercosts (pi extension: live CPU/GPU power & cost meter):
  /Data/ai/flosDevBox/workspaces/pi-powercosts. Read its AGENTS.md first.
- pi-web-terminal (mirror pi sessions to your phone via tmux):
  /Data/ai/flosDevBox/workspaces/pi-web-terminal. Read its AGENTS.md first.
- corsair-hs80max-linux (GNOME extension + service for Corsair HS80 Max):
  /Data/ai/flosDevBox/workspaces/corsair-hs80max-linux. Read its AGENTS.md first.
- cavemen (ice-age tribe survival simulation, Pygame):
  /Data/ai/flosDevBox/workspaces/cavemen. Read its AGENTS.md first.
- fultimator_plugin (Fultimator Obsidian plugin):
  /Data/ai/fultimator_plugin. Read its AGENTS.md first.
- fultimator-fork (upstream fork that fultimator_plugin builds on):
  /Data/ai/fultimator_plugin/fultimator-fork.
