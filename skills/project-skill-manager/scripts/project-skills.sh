#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  project-skills.sh init [project-dir]
  project-skills.sh link <source-dir> [skill-name] [project-dir]
  project-skills.sh unlink <skill-name> [project-dir]
  project-skills.sh list [project-dir]
  project-skills.sh audit [project-dir]
EOF
}

project_dir() {
  realpath -m "${1:-.}"
}

init_project() {
  local project agents_dir claude_dir claude_link
  project="$(project_dir "${1:-.}")"
  agents_dir="${project}/.agents/skills"
  claude_dir="${project}/.claude"
  claude_link="${claude_dir}/skills"

  mkdir -p "$agents_dir" "$claude_dir"

  if [[ -L "$claude_link" ]]; then
    if [[ "$(readlink "$claude_link")" != "../.agents/skills" ]]; then
      echo "FAIL: ${claude_link} points to $(readlink "$claude_link")" >&2
      return 1
    fi
  elif [[ -e "$claude_link" ]]; then
    echo "FAIL: ${claude_link} exists and is not a symlink" >&2
    return 1
  else
    ln -s ../.agents/skills "$claude_link"
  fi

  echo "READY: ${agents_dir}"
  echo "READY: ${claude_link} -> ../.agents/skills"
}

link_skill() {
  local source name project destination current_target
  source="$(realpath "${1:?source directory is required}")"
  name="${2:-$(basename "$source")}"
  project="$(project_dir "${3:-.}")"
  destination="${project}/.agents/skills/${name}"

  [[ "$name" =~ ^[a-z0-9][a-z0-9-]{0,63}$ ]] || {
    echo "FAIL: invalid Skill name: ${name}" >&2
    return 1
  }
  [[ -f "${source}/SKILL.md" ]] || {
    echo "FAIL: ${source}/SKILL.md does not exist" >&2
    return 1
  }

  init_project "$project" >/dev/null

  if [[ -L "$destination" ]]; then
    current_target="$(realpath "$destination")"
    if [[ "$current_target" == "$source" ]]; then
      echo "PASS: ${name} already links to ${source}"
      return 0
    fi
    echo "FAIL: ${destination} already links to ${current_target}" >&2
    return 1
  fi
  if [[ -e "$destination" ]]; then
    echo "FAIL: ${destination} exists and is not a symlink" >&2
    return 1
  fi

  ln -s "$source" "$destination"
  echo "LINKED: ${destination} -> ${source}"
}

unlink_skill() {
  local name project destination
  name="${1:?Skill name is required}"
  project="$(project_dir "${2:-.}")"
  destination="${project}/.agents/skills/${name}"

  if [[ ! -L "$destination" ]]; then
    echo "FAIL: ${destination} is not a symlink; refusing to remove it" >&2
    return 1
  fi

  unlink "$destination"
  echo "UNLINKED: ${destination}"
}

list_skills() {
  local project agents_dir item
  project="$(project_dir "${1:-.}")"
  agents_dir="${project}/.agents/skills"

  [[ -d "$agents_dir" ]] || {
    echo "No project Skills: ${agents_dir} does not exist"
    return 0
  }

  for item in "$agents_dir"/*; do
    [[ -e "$item" || -L "$item" ]] || continue
    if [[ -L "$item" ]]; then
      printf '%s -> %s\n' "$(basename "$item")" "$(readlink "$item")"
    elif [[ -d "$item" ]]; then
      printf '%s [directory]\n' "$(basename "$item")"
    fi
  done
}

audit_project() {
  local project agents_dir item failed=0 codex_home
  project="$(project_dir "${1:-.}")"
  agents_dir="${project}/.agents/skills"
  codex_home="${CODEX_HOME:-$HOME/.codex}"

  if [[ ! -L "${project}/.claude/skills" ]] ||
    [[ "$(readlink "${project}/.claude/skills" 2>/dev/null || true)" != "../.agents/skills" ]]; then
    echo "FAIL: ${project}/.claude/skills is not the expected symlink" >&2
    failed=1
  fi

  if [[ -d "$agents_dir" ]]; then
    for item in "$agents_dir"/*; do
      [[ -e "$item" || -L "$item" ]] || continue
      if [[ -L "$item" ]]; then
        if [[ ! -f "${item}/SKILL.md" ]]; then
          echo "FAIL: broken or invalid Skill link: ${item}" >&2
          failed=1
        fi
      elif [[ -d "$item" ]]; then
        echo "FAIL: project Skill is a copied directory: ${item}" >&2
        failed=1
      fi
    done
  fi

  if find "$HOME/.agents/skills" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null | rg -q .; then
    echo "FAIL: user-global Skills remain under $HOME/.agents/skills" >&2
    failed=1
  fi

  if find "${codex_home}/skills" -mindepth 1 -maxdepth 1 ! -name .system -print -quit 2>/dev/null | rg -q .; then
    echo "FAIL: user Skills remain under ${codex_home}/skills" >&2
    failed=1
  fi

  if (( failed )); then
    return 1
  fi
  echo "PASS: project Skills are symlinked and global user Skill roots are clean"
}

command="${1:-}"
case "$command" in
  init)
    init_project "${2:-.}"
    ;;
  link)
    link_skill "${2:-}" "${3:-}" "${4:-.}"
    ;;
  unlink)
    unlink_skill "${2:-}" "${3:-.}"
    ;;
  list)
    list_skills "${2:-.}"
    ;;
  audit)
    audit_project "${2:-.}"
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac
