---
name: web-design-guidelines
description: Review UI code against the current Vercel Web Interface Guidelines. Use when asked to review UI, audit accessibility or UX, check a site against interface best practices, or perform a pre-release frontend quality pass.
---

# Web Interface Guidelines

Use the maintained upstream rules rather than embedding a stale copy.

1. Locate `~/GitHub/web-interface-guidelines/command.md`.
2. If the repository is absent, clone `https://github.com/vercel-labs/web-interface-guidelines.git` under `~/GitHub` after confirming network access is allowed.
3. Read `command.md` completely, then inspect the requested files.
4. Apply every relevant rule and use the upstream output format.
5. Report concise findings with exact `file:line` references. If no files were named, identify the smallest relevant frontend surface before asking for clarification.

Update the source with `git -C ~/GitHub/web-interface-guidelines pull --ff-only` when fresh rules are required.
