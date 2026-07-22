# Skills Policy

## Discovery Budget

Codex injects Skill names, descriptions and paths into the initial context. The official documentation says this catalog is budgeted, and large catalogs may have descriptions shortened or omitted. Keep discovery narrow even though full `SKILL.md` bodies load only after a Skill triggers.

## Global Roots

- Keep Codex-managed system Skills in `${CODEX_HOME:-$HOME/.codex}/skills/.system`.
- Keep `$HOME/.agents/skills` empty.
- Do not place user or third-party Skills directly under `${CODEX_HOME:-$HOME/.codex}/skills`.
- Do not globally enable OMO, Superpowers or another umbrella framework.

## Source Library

Clone original repositories once under `~/GitHub`:

```text
~/GitHub/khazix-skills
~/GitHub/taste-skill
~/GitHub/anthropic-skills
~/GitHub/impeccable
```

Inspect third-party instructions and scripts before use. Track upstream `main` for fast updates, or pin a commit when reproducibility matters more than immediacy.

## Project Discovery

Expose only the Skills needed by one project:

```text
<project>/.agents/skills/neat-freak -> ~/GitHub/khazix-skills/neat-freak
<project>/.claude/skills             -> ../.agents/skills
```

Use `skills/project-skill-manager/scripts/project-skills.sh` to create, list, audit and remove these links. Absolute links are machine-local and should not be committed.

## Recommended Selection

- General projects: start with no third-party Skills.
- Current AI information: `aihot`.
- Documentation and configuration reconciliation: `neat-freak`.
- Deep product, company or concept research: `hv-analysis`.
- Frontend projects: select one main design workflow plus specific quality gates. Avoid installing every overlapping style Skill.
- Domain workflows: keep them only in the repository that owns the domain.

Dependencies remain lazy. Install a renderer, browser integration or MCP server only when a real task needs it.
