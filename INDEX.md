---
type: note
updated: 2026-12-08
---

**This:** Repo map; read first (agent rules: `AGENTS.md`). Run the agent from this Home
Repo; open/clone a repo via its pointer, then read that repo's `AGENTS.md` first.

## Layout

- `workspaces/` — clones of the repos below (gitignored)
- `skills/` — agent skills (gitignored, see "Skills")
- `wiki/`, `tools/` — shared notes and tooling
- `pi_shell.nix`, `vscode_shell.nix` — shared Nix dev shells; start them
  from this Hub (workspaces keep no own copies)

## Repos

| Repo                  | What                                           | Path                                                               | Repo URL                                                   |
| --------------------- | ---------------------------------------------- | ------------------------------------------------------------------ | ---------------------------------------------------------- |
| flosDevBox            | this Home Repo                                 | `/Data/ai/flosDevBox`                                              | https://github.com/OriginalJohann/flosDevBox               |
| pi-powercosts         | pi extension: live CPU/GPU power & cost meter  | `/Data/ai/flosDevBox/workspaces/pi-powercosts`                     | https://github.com/OriginalJohann/pi-powercosts            |
| pi-web-terminal       | mirror pi sessions to your phone via tmux      | `/Data/ai/flosDevBox/workspaces/pi-web-terminal`                   | https://github.com/OriginalJohann/pi-web-terminal          |
| pi-discord-bridge     | pi ⇄ Discord bridge                            | `/Data/ai/flosDevBox/workspaces/pi-discord-bridge`                   | https://github.com/OriginalJohann/pi-discord-bridge        |
| corsair-hs80max-linux | GNOME extension + service for Corsair HS80 Max | `/Data/ai/flosDevBox/workspaces/corsair-hs80max-linux`             | https://github.com/OriginalJohann/corsair-hs80max-linux    |
| cavemen               | ice-age tribe survival simulation, Pygame      | `/Data/ai/flosDevBox/workspaces/cavemen`                           | https://github.com/OriginalJohann/cavemen-sim              |
| fultimator_plugin     | Fultimator Obsidian plugin                     | `/Data/ai/flosDevBox/workspaces/fultimator_plugin` (dev: `plugin/`, test vault: `flosFabUBox-Test/`, reference: `fultimator-fork/`) | https://github.com/OriginalJohann/fultimatorPluginObsidian |
| plant-foster          | plant foster business app (PHP + MySQL on Docker/Apache): customers, orders, tour planning | `/Data/ai/flosDevBox/workspaces/plant-foster` | https://github.com/OriginalJohann/Pflanzenpension |


Clone any missing repo at its path from its repo URL.

## Skills

Skills live in `skills/` (gitignored; one folder per skill, `<…>/<skill>/SKILL.md`;
folders registered in `~/.pi/agent/settings.json` → `skills`, invoked as `/skill:<name>`).

| Skills dir | Source of truth | Repo URL |
|---|---|---|
| `skills/personal/` | clone of flosSkills — your own skills, committed in its own repo | https://github.com/OriginalJohann/flosSkills |
| `skills/mattpocock/` | vendored from mattpocock/skills (commit `b2fb441`) | https://github.com/mattpocock/skills |

- Update a vendored skill: shallow-clone the source to a temp dir, copy the
  skill folder(s) into `skills/<creator>/`, review the diff, commit and push
  (this vault), then bump the recorded commit.
- Add a creator: `mkdir skills/<creator>`, copy in the skill folders, add a row
  here, add the dir to pi's `skills` setting, commit and push.
