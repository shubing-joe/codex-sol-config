---
name: project-skill-manager
description: Manage Codex and Claude project Skills from central source repositories with project-local symlinks. Use when installing, linking, updating, auditing, migrating, or removing Skills; reducing global Skill discovery and context cost; setting up .agents/skills and .claude/skills; or organizing Skill sources under ~/GitHub.
---

# Project Skill Manager

Keep Skill source repositories in `~/GitHub`. Expose only the Skills a project needs through `.agents/skills`, then make `.claude/skills` point to that same directory.

## Policy

- Keep only Codex-managed system Skills in `${CODEX_HOME:-$HOME/.codex}/skills/.system`.
- Do not install user Skills in `$HOME/.agents/skills` or `${CODEX_HOME:-$HOME/.codex}/skills`.
- Clone each upstream repository once under `~/GitHub`.
- Link individual Skill directories into `<project>/.agents/skills`.
- Create `<project>/.claude/skills -> ../.agents/skills` for Claude Code compatibility.
- Treat third-party `SKILL.md` files and bundled scripts as untrusted code. Read them before use.
- Update an upstream source with `git pull --ff-only`; all project links then see the update.

## Workflow

1. Read the closest `AGENTS.md` and inspect existing Skill paths before changing anything.
2. Clone or update the source repository under `~/GitHub`.
3. Confirm the selected source directory contains `SKILL.md`.
4. Run `scripts/project-skills.sh link <source-dir> [skill-name] [project-dir]`.
5. Run `scripts/project-skills.sh audit [project-dir]`.
6. Start a fresh agent session when validating discovery; the current session may retain its initial Skill catalog.

If the bundled script is unavailable, perform the same operation directly:

1. Resolve the source and project to absolute paths.
2. Refuse the link unless `<source>/SKILL.md` exists.
3. Create `<project>/.agents/skills` and `<project>/.claude`.
4. Create `<project>/.claude/skills -> ../.agents/skills` only when that path is absent or already has the expected target.
5. Create `<project>/.agents/skills/<name> -> <source>` only when the destination is absent or already points to the same source.
6. Refuse to overwrite or delete a real directory. Report conflicts for the user to classify.
7. Audit every project Skill link for a reachable `SKILL.md`, then confirm both global user discovery roots are empty.

Example:

```bash
git clone https://github.com/KKKKhazix/khazix-skills.git ~/GitHub/khazix-skills
bash scripts/project-skills.sh link \
  ~/GitHub/khazix-skills/neat-freak neat-freak /path/to/project
```

Use `init`, `link`, `unlink`, `list`, or `audit`:

```bash
bash scripts/project-skills.sh init [project-dir]
bash scripts/project-skills.sh link <source-dir> [skill-name] [project-dir]
bash scripts/project-skills.sh unlink <skill-name> [project-dir]
bash scripts/project-skills.sh list [project-dir]
bash scripts/project-skills.sh audit [project-dir]
```

`unlink` removes only a symlink. It refuses to delete a real directory. When migrating an existing directory, move it to a non-discovered archive first; delete it only with explicit authorization.

## Invocation Examples

- `Use $project-skill-manager to link neat-freak from ~/GitHub/khazix-skills into this project.`
- `Use $project-skill-manager to audit this repository for global Skills or broken project links.`
- `Use $project-skill-manager to update the source repositories without copying Skills into projects.`
