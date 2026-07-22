# Repository Guidance

## Purpose

This repository publishes a lean Codex configuration centered on `gpt-5.6-sol`, Responses-compatible relays, native Codex features, and focused skills.

## Validation

- Run `bash scripts/audit.sh` against the active `$CODEX_HOME`.
- Parse every TOML template with the current Codex CLI before publishing.
- Run `git diff --check` and scan tracked files for credentials, private paths, and real relay endpoints.
- After changing runtime configuration, verify it in a fresh ephemeral Codex session.

## Structure

- `config/`: reusable Codex configuration and profile templates.
- `templates/AGENTS.md`: reusable global instruction baseline.
- `skills/`: publishable Skill sources, including the project-only link manager; runtime links remain ignored.
- `SKILLS.md`: project-only Skill discovery policy.
- `MIGRATION.md`: migration from global Skills and workflow frameworks.
- `scripts/`: deterministic local audits.

## Boundaries

- Never commit authentication, trust lists, history, state databases, local marketplace paths, or real relay endpoints.
- Keep the relay configurable and describe compatibility honestly; do not label a third-party relay as an official OpenAI endpoint.
- Prefer native Codex capabilities and focused task skills over always-on orchestration frameworks.
- Keep user Skills project-local through `.agents/skills` symlinks to sources under `~/GitHub`; never publish machine-specific absolute links.
- Keep changes small and verify every claim made in README or migration docs.

## Release Rule

- Publish only after the local audit, TOML parse checks, credential scan, and fresh-session verification pass.
- Keep release-specific progress in Git and GitHub rather than adding transient status notes here.
