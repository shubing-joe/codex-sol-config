# Migration From Workflow Frameworks

This migration keeps the active model provider and authentication unchanged. It removes runtime orchestration layers around Codex.

## 1. Back Up

Create a dated directory outside all skill discovery roots and preserve:

- `config.toml`
- global `AGENTS.md`
- hooks and custom agent files
- user skills that will leave discovery

Never publish `auth.json`, local history, private paths, trust lists or provider credentials.

## 2. Remove OMO

Use Codex's plugin manager first:

```bash
codex plugin remove omo@sisyphuslabs --json
codex plugin marketplace remove sisyphuslabs --json
```

Then remove stale OMO hook trust entries and custom agent registrations from `config.toml`. Move leftover plugin cache and agent files into the dated backup.

## 3. Remove Superpowers

Superpowers may be side-loaded instead of installed as a plugin. Remove its skill-discovery symlink and move the source checkout and mandatory `using-superpowers` skill into the backup.

Do not run `codex plugin remove superpowers` unless `codex plugin list` actually reports it as installed.

## 4. Deduplicate Skills

Retain the Codex-managed copies of system skills. Remove user copies with the same name. Keep task-specific skills and move product-specific workflows into their owning repositories when practical.

Install the selected Khazix workflows from one pinned upstream commit:

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py" \
  --repo KKKKhazix/khazix-skills \
  --ref 2b4a645cfdc894156ae347d897723562f719ce95 \
  --path aihot neat-freak hv-analysis \
  --method git
```

The installer refuses to overwrite an existing directory. Move any previous copy into the dated backup first, then restart Codex after installation.

## 5. Verify

```bash
codex doctor
codex plugin list
codex mcp list
bash scripts/audit.sh
```

The lean baseline has no MCP servers, so `codex mcp list` should report none. Finally run a new ephemeral session. It must complete without OMO, CodeGraph, Ultrawork or Superpowers startup output.
