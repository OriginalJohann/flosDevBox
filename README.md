# flosDevBox — Home Repo

A **Home Repo** is one git repository that centralizes everything an AI
coding agent needs, so you can run the agent *from here* and let it reach
all of your other repos through pointers — instead of duplicating agent
setup (skills, `AGENTS.md`, shared docs) in every repo.

This vault is both an Obsidian vault and that Home Repo.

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
- `AGENTS.md` holds the shared agent rules and points to `INDEX.md`.
- `INDEX.md` is the structure map: layout, all repos (path + URL), and
  all skill directories (source of truth + URL). Keep it minimal — it is
  what gets loaded into the agent's context.
- `workspaces/` contains clones of the repos the pointers refer to
  (gitignored here; each is its own git repo with its own remote).
- Each child repo keeps a slim `AGENTS.md`: a one-line pointer back to
  this repo's `AGENTS.md` plus the repo-specific rules. That way agents
  work correctly both when started here and when started inside a repo.

## Layout

| Path | What |
|---|---|
| `AGENTS.md` | shared agent rules (kept small: it is loaded every session) |
| `INDEX.md` | structure map: repos, skills, layout (kept small, linked to URLs) |
| `workspaces/` | clones of the project repos (gitignored) |
| `skills/` | agent skills (gitignored; see "Skills") |
| `wiki/` | shared notes |
| `tools/` | shared tooling |
| `pi_shell.nix`, `vscode_shell.nix` | master copies of the shared Nix dev shells |

## Repos

| Repo | What | Local path | URL |
|---|---|---|---|
| flosDevBox | this Home Repo | `/Data/ai/flosDevBox` | https://github.com/OriginalJohann/flosDevBox |
| pi-powercosts | pi extension: live CPU/GPU power & cost meter | `workspaces/pi-powercosts` | https://github.com/OriginalJohann/pi-powercosts |
| pi-web-terminal | mirror pi sessions to your phone via tmux | `workspaces/pi-web-terminal` | https://github.com/OriginalJohann/pi-web-terminal |
| corsair-hs80max-linux | GNOME extension + service for Corsair HS80 Max | `workspaces/corsair-hs80max-linux` | https://github.com/OriginalJohann/corsair-hs80max-linux |
| cavemen | ice-age tribe survival simulation, Pygame | `workspaces/cavemen` | https://github.com/OriginalJohann/cavemen-sim |
| fultimator_plugin | Fultimator Obsidian plugin | `/Data/ai/fultimator_plugin` | https://github.com/OriginalJohann/fultimatorPluginObsidian |
| fultimator-fork | upstream fork that fultimator_plugin builds on | `/Data/ai/fultimator_plugin/fultimator-fork` | https://github.com/OriginalJohann/fultimatorPluginObsidian |

Missing clones are created at the pointer's path, cloned from the URL
(SSH remote `git@github.com:OriginalJohann/<name>.git`).

## Skills

`skills/` is gitignored in this vault; each skill set has its own source
of truth:

| Dir | What | Source of truth |
|---|---|---|
| `skills/personal/` | your own skills | https://github.com/OriginalJohann/flosSkills (cloned here, committed there) |
| `skills/<creator>/` | vendored skills, dir named after the creator | the creator's repo (provenance recorded in `INDEX.md`) |

- Currently vendored: `skills/mattpocock/` from
  https://github.com/mattpocock/skills (commit recorded in `INDEX.md`).
- A skill is a folder `<…>/<skill>/SKILL.md` (Agent Skills spec).
- The pi harness loads whatever directories are listed in
  `~/.pi/agent/settings.json` → `skills` (scanned recursively); skills
  are invoked as `/skill:<name>`.
- **Update a vendored skill:** shallow-clone the source to a temp dir,
  copy the skill folder(s) over into `skills/<creator>/`, review the
  diff, commit + push this vault, bump the commit recorded in
  `INDEX.md`.
- **Add a creator:** `mkdir skills/<creator>`, copy the wanted skill
  folders in, add a row to `INDEX.md`, add the directory to pi's
  `skills` setting, commit + push.
- **Personal skills:** work in `skills/personal/` and commit/push *that*
  repo (flosSkills) — never the vault.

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
