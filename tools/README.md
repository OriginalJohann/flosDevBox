# tools/ — shared tooling (master copies)

Shared tooling for every repo managed from this Home Repo. Same
convention as `pi_shell.nix` / `vscode_shell.nix`: the **master copy
lives here**; each repo copies what it needs. The Home Repo is the
source of truth — update the master, then update copies.

## pre-commit

A pre-commit hook with small, deterministic checks on **staged** files:

1. **Mode drift** — a file staged as `755` without a `#!` shebang on
   line 1 is restaged as `644`. Fixes agent editor tooling that writes
   files at `755`, which otherwise shows up as `old mode/new mode`
   hunks in commits.
2. **JSON validity** — every staged `*.json` must parse (node, else
   python3; skipped when neither is available).
3. **JS syntax** — every staged `*.js` must pass `node --check`
   (skipped silently when node is not on PATH).

On failure it prints a friendly message naming the offending files and
refuses the commit (exit 1); override with `git commit --no-verify`.

### Opt a repo in (one command, per repo)

```bash
cp <home-repo>/tools/pre-commit <repo>/.git/hooks/pre-commit
chmod +x <repo>/.git/hooks/pre-commit
```

(`.git/hooks/` is not committed, so this is a per-clone opt-in —
re-copy after re-clones or use a repo-local script to set it up.)
