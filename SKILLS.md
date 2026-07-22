# Skills Classification

## Always Available

Keep this group small and task-scoped:

- Codex-managed system skills: OpenAI docs, image generation, skill/plugin creation and installation.
- Development: ChatGPT Apps, CI diagnosis, notebooks, browser verification, security review, worktrees and deployment.
- Documents and data: PDF, spreadsheet and screenshot workflows.
- Relay-specific image generation when the relay is part of the local toolchain.

## Selected External Skills

These three focused workflows are installed from `KKKKhazix/khazix-skills` at
commit `2b4a645cfdc894156ae347d897723562f719ce95`:

- `aihot`: current Chinese AI news through a public read-only API.
- `neat-freak`: explicit knowledge and governance closeout; it does not authorize deletion on its own.
- `hv-analysis`: longitudinal and cross-sectional research with optional PDF generation.

Keep their dependencies lazy. For example, install the PDF renderer used by
`hv-analysis` only when a report task actually needs it.

## Domain Skills

Keep domain workflows only when they are used across multiple repositories; otherwise place them in the owning repository's `.agents/skills` directory:

- Market and trading workflows.
- OCR and EPUB publishing workflows.
- Reading, research and learning workflows.
- Game save recovery or other product-specific operations.

## Design Skills

Prefer one general frontend/design workflow plus explicitly selected specialist skills. Avoid enabling multiple broad skills that all claim every UI task. Style-specific skills belong in the repository that uses that style.

## Optional Plugins

Plugins are appropriate when they package a proven workflow, assets or external integration. A plugin with no always-on hooks has lower baseline cost than a framework that injects rules and runs commands during every lifecycle event.

## Removed Frameworks

- OMO/LazyCodex: removes its always-on developer rules, hook bundle, workflow skills, telemetry/bootstrap behavior and custom agents.
- Superpowers: removes mandatory meta-workflows and global conversation triggers.
- Local parallel-agent frameworks: native Codex multi-agent support replaces the generic orchestration layer.
- Duplicate user copies of Codex system skills.

Removal means "not discoverable at runtime". Keep a dated local backup until the clean configuration has passed real tasks.

Machine-local authentication, trust lists, marketplace sources and terminal integration hooks are outside this public registry.
