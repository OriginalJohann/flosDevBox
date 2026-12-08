# INDEX — flosDevBox Home Repo

Main map of this repo. Read this first to understand the Home Repo's
structure; `AGENTS.md` holds the agent rules and points here.

The Home Repo is one repo that holds shared agent steering, shared
shells, and pointers to all other repos. Run the agent from this repo;
open or clone a repo via its pointer before working in it, and read that
repo's `AGENTS.md` first.

## Layout

- `AGENTS.md` — agent rules (shared), points to this file
- `INDEX.md` — this file
- `workspaces/` — clones of the repos below (gitignored)
- `skills/` — agent skills (gitignored, see "Skills")
- `wiki/`, `tools/` — shared notes and tooling
- `pi_shell.nix`, `vscode_shell.nix` — shared Nix dev shells (master copies)

## Repos

| Repo | What | Path | Repo URL |
|---|---|---|---|
| flosDevBox | this Home Repo | `/Data/ai/flosDevBox` | https://github.com/OriginalJohann/flosDevBox |
| pi-powercosts | pi extension: live CPU/GPU power & cost meter | `/Data/ai/flosDevBox/workspaces/pi-powercosts` | https://github.com/OriginalJohann/pi-powercosts |
| pi-web-terminal | mirror pi sessions to your phone via tmux | `/Data/ai/flosDevBox/workspaces/pi-web-terminal` | https://github.com/OriginalJohann/pi-web-terminal |
| corsair-hs80max-linux | GNOME extension + service for Corsair HS80 Max | `/Data/ai/flosDevBox/workspaces/corsair-hs80max-linux` | https://github.com/OriginalJohann/corsair-hs80max-linux |
| cavemen | ice-age tribe survival simulation, Pygame | `/Data/ai/flosDevBox/workspaces/cavemen` | https://github.com/OriginalJohann/cavemen-sim |
| fultimator_plugin | Fultimator Obsidian plugin | `/Data/ai/fultimator_plugin` | https://github.com/OriginalJohann/fultimatorPluginObsidian |
| fultimator-fork | upstream fork that fultimator_plugin builds on | `/Data/ai/fultimator_plugin/fultimator-fork` | https://github.com/OriginalJohann/fultimatorPluginObsidian |

Clone any missing repo at its path from its repo URL.

## Skills

Skills live in `skills/` (gitignored in this vault; each has its own
source of truth, listed below). One folder per skill
(`<…>/<skill>/SKILL.md`); folders registered in
`~/.pi/agent/settings.json` → `skills`, invoked as `/skill:<name>`.

| Skills dir | Source of truth | Repo URL |
|---|---|---|
| `skills/personal/` | clone of flosSkills — your own skills | https://github.com/OriginalJohann/flosSkills |
| `skills/mattpocock/` | vendored from mattpocock/skills (commit `b2fb441`) | https://github.com/mattpocock/skills |

- `skills/personal/` is committed in its own repo (flosSkills), not here.
- `skills/<creator>/` dirs hold vendored skills; provenance recorded here.
- To update a vendored skill: shallow-clone its source to a temp dir,
  copy the skill folder(s) over into `skills/<creator>/`, review the diff,
  commit and push (this vault), then bump the recorded commit.
- To add a creator: `mkdir skills/<creator>`, copy in the skill folders,
  add a row here, add the dir to pi's `skills` setting, commit and push.
