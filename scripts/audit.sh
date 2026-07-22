#!/usr/bin/env bash
set -euo pipefail

codex_home="${CODEX_HOME:-$HOME/.codex}"
agents_home="${HOME}/.agents"
failed=0

if ! command -v codex >/dev/null 2>&1; then
  echo "FAIL: codex is not installed" >&2
  exit 1
fi

echo "Codex: $(codex --version)"

if codex plugin list | rg -q '^omo@sisyphuslabs\s+installed'; then
  echo "FAIL: OMO is still installed" >&2
  failed=1
else
  echo "PASS: OMO is not installed"
fi

if [[ -e "${agents_home}/skills/superpowers" || -L "${agents_home}/skills/superpowers" ]]; then
  echo "FAIL: Superpowers is still discoverable" >&2
  failed=1
else
  echo "PASS: Superpowers is not discoverable"
fi

if rg -q 'omo@sisyphuslabs|using-superpowers|plugin_hooks|features\.multi_agent_v2|mcp_servers\.openaiDeveloperDocs' "${codex_home}/config.toml" "${codex_home}/AGENTS.md"; then
  echo "FAIL: stale framework configuration remains" >&2
  failed=1
else
  echo "PASS: no stale framework configuration"
fi

if [[ -f "${codex_home}/hooks.json" ]] && rg -q 'omo|superpowers|codegraph|ultrawork' "${codex_home}/hooks.json"; then
  echo "FAIL: a workflow-framework hook remains" >&2
  failed=1
else
  echo "PASS: no workflow-framework hooks"
fi

for skill in aihot neat-freak hv-analysis; do
  if [[ -f "${codex_home}/skills/${skill}/SKILL.md" ]]; then
    echo "PASS: ${skill} is installed"
  else
    echo "FAIL: ${skill} is not installed" >&2
    failed=1
  fi
done

if [[ -x "${codex_home}/skills/neat-freak/scripts/audit-inventory.sh" ]]; then
  echo "PASS: neat-freak inventory is executable"
else
  echo "FAIL: neat-freak inventory is not executable" >&2
  failed=1
fi

if rg -q '^model = "gpt-5\.6-sol"$' "${codex_home}/config.toml"; then
  echo "PASS: gpt-5.6-sol is the default model"
else
  echo "FAIL: gpt-5.6-sol is not the default model" >&2
  failed=1
fi

if [[ -d "${codex_home}/skills/.system" ]]; then
  echo "PASS: Codex system skills are present"
else
  echo "FAIL: Codex system skills are missing" >&2
  failed=1
fi

codex doctor >/dev/null
echo "PASS: codex doctor"

exit "${failed}"
