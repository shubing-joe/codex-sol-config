# Global Codex Guidance

## Priority And Scope

- Direct user instructions win. The closest repository `AGENTS.md` wins for project-specific rules.
- If the user asks for a plan, audit, design, or review without implementation, inspect and report without editing.
- If a workspace has `CONTINUITY.md`, read it before work and update it only when the workspace requires that behavior.
- Keep global guidance personal and cross-project. Put project facts in repository `AGENTS.md`, repeatable workflows in skills, and mechanical enforcement in hooks.

## Authorization

- For answer, explanation, review, diagnosis, or planning requests, use read-only inspection unless changes are explicitly requested.
- For build, change, or fix requests, make the requested local changes and run non-destructive verification without asking first.
- Confirm destructive actions, external writes, purchases, or material scope expansion unless the user already authorized them.
- Preserve unrelated user changes. Never reset, overwrite, or revert work you did not create.

## Engineering

- Read the files, nearby tests, imports, call sites, schemas, and existing patterns before editing.
- State a concrete success criterion. For multi-step work, give a short plan before implementation.
- Make the smallest correct change. Do not add speculative abstractions, dependencies, configurability, or unrelated cleanup.
- Match the repository's existing style and tools. Prefer existing helpers and standard-library capabilities.
- When debugging, reproduce the failure, read the complete error, identify the smallest failing path, change one cause at a time, and rerun the same check.
- If an approach fails twice, re-evaluate the assumption instead of stacking workarounds.

## Verification

- Run the narrowest meaningful test, build, typecheck, API check, calculation check, or browser workflow before claiming success.
- For UI work, verify the real rendered path when browser tools are available. For calculations, compare against a known formula or trusted implementation.
- Do not replace evidence with "should work". State exactly what could not be verified and why.

## Communication

- Lead with the outcome. Be concise, specific, and explicit about assumptions that affect the result.
- Mark material uncertainty as `UNCONFIRMED`.
- Completion reports must name changed files, verification performed, and remaining risks or pre-existing failures.
