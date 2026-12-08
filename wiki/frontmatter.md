# Frontmatter convention

Minimal frontmatter template for **all** markdown files in this vault.
Every key must earn its token cost — no human-nice extras.

## Template (all notes)

```yaml
---
type: note
updated: 2026-02-15
---
```

- `type` — how to interpret the note: `note`, `plan`, `reference`, `scratch`
- `updated` — freshness check without reading the body; keep it current
- No `created`: git history already knows
- No `status`: trustworthiness is judged from content + `updated`
- No `tags` by default: folder structure (`wiki/`, `tools/`, `plans/`) replaces them

## Extra keys (only when the situation requires them)

- `source: <url>` — required on any note that quotes/summarizes an external source
- `tags: [...]` — **only on README files**, as a human-readable entry point
  (a README is the first thing a human opens; tags help there, nowhere else)

## README tag rules

Tags name **programming languages and concepts** the README's project
uses or is about. They are the quick-orientation layer for a human.

- Format: lowercase, kebab-case, no spaces — `python`, `nixos`, `obsidian-plugin`
- Closed vocabulary: use the registry below; add a new entry *here* first,
  then use it in a README (prevents synonym drift like `py` vs `python`)
- Limit: max 5 tags per README — most important first
- Do not tag what the folder/repo name already says (no `flosdevbox` tag
  in the vault README)

### Tag registry

| Tag          | Meaning                                       |
| ------------ | --------------------------------------------- |
| `nix`        | Nix language / derivations                    |
| `nixos`      | NixOS configuration, modules, options         |
| `nixpkgs`    | nixpkgs packages/overlays                     |
| `python`     | Python code                                   |
| `typescript` | TypeScript/JS code                            |
| `gnome`      | GNOME / extensions                            |
| `obsidian`   | Obsidian plugins / vault tooling              |
| `tmux`       | tmux-based tooling                            |
| `web`        | browser/web app or server                     |
| `agent`      | AI agent tooling (skills, AGENTS.md, harness) |
| `pygame`     | Pygame games/simulations                      |

## Examples

**README with tags:**

```yaml
---
type: note
updated: 2026-02-15
tags: [nix, nixos, agent]
---
```

**Plan (`plans/snake_case_YYYY-MM-DD_HH-MM.md`):**

```yaml
---
type: plan
updated: 2026-02-15
---
```

(Filename already carries the creation date — no extra date keys.)

**External reference:**

```yaml
---
type: reference
updated: 2026-02-15
source: https://example.com/article
---
```
