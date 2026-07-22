#!/usr/bin/env bash
set -euo pipefail

codex_home="${CODEX_HOME:-$HOME/.codex}"
project="$(realpath -m "${1:-$PWD}")"
failed=0

fail() {
  echo "FAIL: $*" >&2
  failed=1
}

pass() {
  echo "PASS: $*"
}

command -v codex >/dev/null 2>&1 || {
  echo "FAIL: codex is not installed" >&2
  exit 1
}

echo "Codex: $(codex --version)"

if codex plugin list | rg -q '^omo@sisyphuslabs\s+installed'; then
  fail "OMO is still installed"
else
  pass "OMO is not installed"
fi

if [[ -e "$HOME/.config/superpowers" || -e "$HOME/.agents/skills/superpowers" ]]; then
  fail "Superpowers residue remains discoverable"
else
  pass "Superpowers is absent"
fi

if rg -q 'omo@sisyphuslabs|using-superpowers|plugin_hooks|features\.multi_agent_v2|mcp_servers\.openaiDeveloperDocs' \
  "${codex_home}/config.toml" "${codex_home}/AGENTS.md"; then
  fail "stale framework configuration remains"
else
  pass "no stale framework configuration"
fi

if [[ -f "${codex_home}/hooks.json" ]] &&
  rg -q 'omo|superpowers|codegraph|ultrawork' "${codex_home}/hooks.json"; then
  fail "a workflow-framework hook remains"
else
  pass "no workflow-framework hooks"
fi

if [[ -d "${codex_home}/skills/.system" ]]; then
  pass "Codex system Skills are present"
else
  fail "Codex system Skills are missing"
fi

if find "${codex_home}/skills" -mindepth 1 -maxdepth 1 ! -name .system -print -quit 2>/dev/null | rg -q .; then
  fail "user Skills remain under ${codex_home}/skills"
else
  pass "Codex global Skill root contains only system Skills"
fi

if find "$HOME/.agents/skills" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null | rg -q .; then
  fail "user-global Skills remain under $HOME/.agents/skills"
else
  pass "user-global .agents Skill root is empty"
fi

if [[ -d "${project}/.agents/skills" ]]; then
  for skill_path in "${project}/.agents/skills"/*; do
    [[ -e "$skill_path" || -L "$skill_path" ]] || continue
    if [[ -L "$skill_path" ]]; then
      if [[ ! -f "${skill_path}/SKILL.md" ]]; then
        fail "broken project Skill link: ${skill_path}"
      fi
    elif [[ -d "$skill_path" ]]; then
      fail "copied project Skill directory: ${skill_path}"
    fi
  done

  if [[ -L "${project}/.claude/skills" ]] &&
    [[ "$(readlink "${project}/.claude/skills")" == "../.agents/skills" ]]; then
    pass "project Skill links and Claude compatibility entry are present"
  else
    fail "${project}/.claude/skills is not the expected symlink"
  fi
else
  pass "project has no third-party Skill discovery directory"
fi

if rg -q '^model = "gpt-5\.6-sol"$' "${codex_home}/config.toml"; then
  pass "gpt-5.6-sol is the default model"
else
  fail "gpt-5.6-sol is not the default model"
fi

if rg -q '^model_provider = "relay"$' "${codex_home}/config.toml" &&
  rg -q '^\[model_providers\.relay\]$' "${codex_home}/config.toml"; then
  pass "third-party provider is labeled as a relay"
else
  fail "third-party provider is mislabeled or missing"
fi

if rg -q '^model_reasoning_effort = "max"$' "${codex_home}/config.toml" &&
  rg -q '^plan_mode_reasoning_effort = "max"$' "${codex_home}/config.toml"; then
  pass "normal and plan reasoning use max effort"
else
  fail "normal or plan reasoning is below max effort"
fi

codex doctor >/dev/null
pass "codex doctor"

exit "$failed"
