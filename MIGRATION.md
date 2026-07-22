# Migration To Project-Only Skills

This migration keeps the active model provider and authentication unchanged. It removes global user Skill discovery and always-on workflow frameworks.

## 1. Inventory

Inspect before changing anything:

```bash
find "${CODEX_HOME:-$HOME/.codex}/skills" -mindepth 1 -maxdepth 1 -print
find "$HOME/.agents/skills" -mindepth 1 -maxdepth 1 -print
codex plugin list
codex mcp list
```

Separate Codex-managed `.system` Skills, upstream Skills, custom Skills and disposable framework residue.

## 2. Preserve Sources

Clone known upstream repositories under `~/GitHub`. Move custom Skills that still matter into a named source repository or a non-discovered archive. Never publish authentication, local history, trust lists or provider credentials.

## 3. Remove Frameworks

Use the plugin manager for registered plugins:

```bash
codex plugin remove omo@sisyphuslabs --json
codex plugin marketplace remove sisyphuslabs --json
```

Remove side-loaded Superpowers discovery links and stale registered worktrees only after inspecting their status and receiving authorization for uncommitted changes. Remove obsolete hook and custom-agent registrations from active configuration.

## 4. Link Project Skills

Run the bundled manager from this repository:

```bash
bash skills/project-skill-manager/scripts/project-skills.sh link \
  ~/GitHub/khazix-skills/neat-freak neat-freak /path/to/project
```

It creates both `.agents/skills` and `.claude/skills -> ../.agents/skills`. Repeat only for Skills the project actually uses.

After every needed Skill has a valid project link, move old global user copies out of discovery. Keep `${CODEX_HOME:-$HOME/.codex}/skills/.system` intact.

## 5. Verify

```bash
codex doctor
codex plugin list
codex mcp list
bash scripts/audit.sh /path/to/project
```

Finally start a new session. The active session may still display the Skill catalog captured at startup.
