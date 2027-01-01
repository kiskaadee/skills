#!/usr/bin/env bash
# install.sh — Install and link/copy skills to agent configuration directories
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_EXPLICIT=0
if [[ -n "${TARGET:-}" ]]; then
  TARGET_EXPLICIT=1
fi
TARGET_DIR="${TARGET:-}"
PROFILE_TARGET_ENV="${PROFILE_TARGET:-}"
AGENTS_DIR_TARGET_ENV="${AGENTS_DIR_TARGET:-}"
HARNESS="all"
MODE="link"
CHECK_ONLY=0

usage() {
  echo "Usage: ./install.sh [--mode link|copy] [--harness all|antigravity|opencode] [--target DIR] [check]" >&2
}

require_arg() {
  if [[ "$1" -lt 2 ]]; then
    echo "Missing value for option: $2" >&2
    usage
    exit 1
  fi
}

# Parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      require_arg "$#" "$1"
      MODE="$2"
      shift 2
      ;;
    --harness)
      require_arg "$#" "$1"
      HARNESS="$2"
      shift 2
      ;;
    --target)
      require_arg "$#" "$1"
      TARGET_DIR="$2"
      TARGET_EXPLICIT=1
      shift 2
      ;;
    check|--check)
      CHECK_ONLY=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ "$MODE" != "link" && "$MODE" != "copy" ]]; then
  echo "Invalid --mode: $MODE (expected 'link' or 'copy')" >&2
  exit 1
fi

if [[ "$HARNESS" != "all" && "$HARNESS" != "antigravity" && "$HARNESS" != "opencode" ]]; then
  echo "Invalid --harness: $HARNESS (expected 'all', 'antigravity', or 'opencode')" >&2
  exit 1
fi

# Active skills to install
ACTIVE_PORTABLE_SKILLS=(bro build-skill code-review derive-skill diagnose document git-manager gitea-to-github gt-usage hamlet implement inspect-flake-update nix-devshell practice projects reconcile-docs release repo-guide tdd verify)
ACTIVE_EXTENSION_SKILLS=()

# Legacy / deprecated skills to clean up or back up if found in target
OBSOLETE_SKILLS=(engineering-tutor engineering-investigation skill-builder documentation-router inbox-curation commit-logger git-commit git-workspace journal-builder draft-curation gitea-plan implement-slice verify-slice gitea-pr)
OBSOLETE_AGENTS=(anne-droid.md)

check_prerequisites() {
  local status=0
  if ! command -v git >/dev/null 2>&1; then
    echo "  [ERROR] git is required but not found in PATH." >&2
    status=1
  fi
  return "$status"
}

check_target() {
  local target_dir="$1"
  local agents_dir_target="$2"
  local missing=0

  echo "=== Target: $target_dir (mode: $MODE) ==="
  echo "Checking installation state..."

  for s in "${ACTIVE_PORTABLE_SKILLS[@]}"; do
    if [[ ! -e "$target_dir/$s" ]]; then
      echo "  [MISSING] $s"
      missing=$((missing + 1))
    fi
  done
  for s in "${ACTIVE_EXTENSION_SKILLS[@]}"; do
    if [[ ! -e "$target_dir/$s" ]]; then
      echo "  [MISSING] $s (extension)"
      missing=$((missing + 1))
    fi
  done
  for obs in "${OBSOLETE_SKILLS[@]}"; do
    if [[ -e "$target_dir/$obs" || -L "$target_dir/$obs" ]]; then
      echo "  [OBSOLETE PRESENT] $obs"
      missing=$((missing + 1))
    fi
  done
  for a in "${OBSOLETE_AGENTS[@]}"; do
    if [[ -e "$agents_dir_target/$a" || -L "$agents_dir_target/$a" ]]; then
      echo "  [OBSOLETE PRESENT] agent: $a"
      missing=$((missing + 1))
    fi
  done
  if [[ -d "$SCRIPT_DIR/profile/agents" ]]; then
    for a in "$SCRIPT_DIR/profile/agents"/*.md; do
      [[ -e "$a" ]] || continue
      local aname
      aname="$(basename "$a")"
      if [[ ! -e "$agents_dir_target/$aname" ]]; then
        echo "  [MISSING] agent: $aname"
        missing=$((missing + 1))
      fi
    done
  fi

  if [[ "$missing" -eq 0 ]]; then
    echo "All active skills are present."
    return 0
  fi
  return 1
}

backup_if_exists() {
  local path="$1"
  local backup_dir="$2"
  if [[ -e "$path" || -L "$path" ]]; then
    if [[ "$backed_up" -eq 0 ]]; then
      mkdir -p "$backup_dir"
      backed_up=1
    fi
    mv "$path" "$backup_dir/"
    echo "  [BACKUP] $(basename "$path") -> $backup_dir/"
  fi
}

install_dir_entry() {
  local src="$1"
  local dest="$2"
  local label="$3"
  local backup_dir="$4"

  if [[ -L "$dest" ]]; then
    local target_link
    target_link="$(readlink "$dest")"
    if [[ "$target_link" != "$src" ]]; then
      rm -f "$dest"
    fi
  elif [[ -d "$dest" ]]; then
    backup_if_exists "$dest" "$backup_dir"
  fi

  if [[ "$MODE" == "link" ]]; then
    ln -sfn "$src" "$dest"
    echo "  [LINKED] $label -> $dest"
  else
    mkdir -p "$dest"
    rsync -a --delete "$src/" "$dest/"
    echo "$SCRIPT_DIR@$(git -C "$SCRIPT_DIR" rev-parse HEAD 2>/dev/null || echo unknown)" > "$dest/.managed-by-skills-repo"
    echo "  [COPIED] $label -> $dest"
  fi
}

install_file_entry() {
  local src="$1"
  local dest="$2"
  local label="$3"
  local backup_dir="$4"

  if [[ -L "$dest" ]]; then
    local target_link
    target_link="$(readlink "$dest")"
    if [[ "$target_link" != "$src" ]]; then
      rm -f "$dest"
    fi
  elif [[ -f "$dest" ]]; then
    backup_if_exists "$dest" "$backup_dir"
  fi

  if [[ "$MODE" == "link" ]]; then
    ln -sfn "$src" "$dest"
    echo "  [LINKED] $label -> $dest"
  else
    cp "$src" "$dest"
    echo "  [COPIED] $label -> $dest"
  fi
}

install_target() {
  local target_dir="$1"
  local profile_target="$2"
  local agents_dir_target="$3"

  echo "=== Target: $target_dir (mode: $MODE) ==="

  local backup_dir="${target_dir}.backup-$(date +%Y%m%d%H%M%S)"
  local backed_up=0

  mkdir -p "$target_dir"

  # Clean up obsolete skills
  for obs in "${OBSOLETE_SKILLS[@]}"; do
    if [[ -e "$target_dir/$obs" || -L "$target_dir/$obs" ]]; then
      backup_if_exists "$target_dir/$obs" "$backup_dir"
    fi
  done

  # Clean up obsolete agent personas
  for a in "${OBSOLETE_AGENTS[@]}"; do
    if [[ -e "$agents_dir_target/$a" || -L "$agents_dir_target/$a" ]]; then
      backup_if_exists "$agents_dir_target/$a" "$backup_dir"
    fi
  done

  # Prune repo-scoped dangling symlinks in target directory
  for entry in "$target_dir"/*; do
    if [[ -L "$entry" && ! -e "$entry" ]]; then
      local link_target
      link_target="$(readlink "$entry")"
      case "$link_target" in
        "$SCRIPT_DIR/skills/"*)
          rm -f "$entry"
          echo "  [PRUNED] dangling symlink $(basename "$entry") -> $link_target"
          ;;
      esac
    fi
  done

  # Install portable skills
  for s in "${ACTIVE_PORTABLE_SKILLS[@]}"; do
    install_dir_entry "$SCRIPT_DIR/skills/$s" "$target_dir/$s" "$s" "$backup_dir"
  done

  # Install extension skills
  for s in "${ACTIVE_EXTENSION_SKILLS[@]}"; do
    install_dir_entry "$SCRIPT_DIR/extensions/$s" "$target_dir/$s" "$s (extension)" "$backup_dir"
  done

  # Install global AGENTS.md profile if parent directory exists
  if [[ -d "$(dirname "$profile_target")" ]]; then
    install_file_entry "$SCRIPT_DIR/profile/AGENTS.md" "$profile_target" "AGENTS.md" "$backup_dir"

    # Learning contract sits beside the profile, which references it by filename
    local contract_dest
    contract_dest="$(dirname "$profile_target")/learning-contract.md"
    install_file_entry "$SCRIPT_DIR/profile/learning-contract.md" "$contract_dest" "learning-contract.md" "$backup_dir"
  fi

  # Install agent personas
  if [[ -d "$SCRIPT_DIR/profile/agents" ]]; then
    mkdir -p "$agents_dir_target"
    for a in "$SCRIPT_DIR/profile/agents"/*.md; do
      [[ -e "$a" ]] || continue
      local aname
      aname="$(basename "$a")"
      install_file_entry "$a" "$agents_dir_target/$aname" "agent: $aname" "$backup_dir"
    done
  fi

  if [[ "$backed_up" -eq 1 ]]; then
    echo "Backups stored in: $backup_dir"
  fi
}

run_for_target() {
  local target_dir="$1"
  local profile_target="$2"
  local agents_dir_target="$3"

  if [[ "$CHECK_ONLY" -eq 1 ]]; then
    if ! check_target "$target_dir" "$agents_dir_target"; then
      overall_status=1
    fi
  else
    install_target "$target_dir" "$profile_target" "$agents_dir_target"
  fi
}

check_prerequisites

overall_status=0

if [[ "$TARGET_EXPLICIT" -eq 1 ]]; then
  run_for_target \
    "$TARGET_DIR" \
    "${PROFILE_TARGET_ENV:-$HOME/.gemini/config/AGENTS.md}" \
    "${AGENTS_DIR_TARGET_ENV:-$HOME/.gemini/config/agents}"
else
  if [[ "$HARNESS" == "all" || "$HARNESS" == "antigravity" ]]; then
    run_for_target \
      "$HOME/.gemini/config/skills" \
      "${PROFILE_TARGET_ENV:-$HOME/.gemini/config/AGENTS.md}" \
      "${AGENTS_DIR_TARGET_ENV:-$HOME/.gemini/config/agents}"
  fi
  if [[ "$HARNESS" == "all" || "$HARNESS" == "opencode" ]]; then
    run_for_target \
      "$HOME/.config/opencode/skills" \
      "$HOME/.config/opencode/AGENTS.md" \
      "$HOME/.config/opencode/agents"
  fi
fi

if [[ "$CHECK_ONLY" -eq 1 ]]; then
  exit "$overall_status"
fi

echo "Installation complete."
