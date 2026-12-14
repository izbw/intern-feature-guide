#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="intern-feature-guide"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="auto"
SCOPE="global"
PROJECT_PATH="$(pwd)"
UNINSTALL=false
DRY_RUN=false

usage() {
  cat <<EOF
Usage: $0 [--target auto|universal|antigravity|claude|codex|cursor|windsurf|copilot|gemini|trae|opencode|cline|roo|all] [--scope global|project] [--project-path PATH] [--uninstall] [--dry-run]
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --scope) SCOPE="${2:-}"; shift 2 ;;
    --project-path) PROJECT_PATH="${2:-}"; shift 2 ;;
    --uninstall) UNINSTALL=true; shift ;;
    --dry-run) DRY_RUN=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

global_root_for() {
  case "$1" in
    universal)   echo "$HOME/.agents" ;;
    antigravity) echo "$HOME/.gemini/config" ;;
    claude)      echo "$HOME/.claude" ;;
    codex)       echo "$HOME/.codex" ;;
    cursor)      echo "$HOME/.cursor" ;;
    windsurf)    echo "$HOME/.windsurf" ;;
    copilot)     echo "$HOME/.copilot" ;;
    gemini)      echo "$HOME/.gemini" ;;
    trae)        echo "$HOME/.trae" ;;
    opencode)    echo "$HOME/.opencode" ;;
    cline)       echo "$HOME/.cline" ;;
    roo)         echo "$HOME/.roo" ;;
    *) echo "Unknown target: $1" >&2; exit 1 ;;
  esac
}

project_rel_for() {
  case "$1" in
    universal|antigravity|codex) echo ".agents" ;;
    claude)   echo ".claude" ;;
    cursor)   echo ".cursor" ;;
    windsurf) echo ".windsurf" ;;
    copilot)  echo ".github" ;;
    gemini)   echo ".gemini" ;;
    trae)     echo ".trae" ;;
    opencode) echo ".opencode" ;;
    cline)    echo ".cline" ;;
    roo)      echo ".roo" ;;
    *) echo "Unknown target: $1" >&2; exit 1 ;;
  esac
}

ALL_TOOLS=(antigravity claude codex cursor windsurf copilot gemini trae opencode cline roo universal)
declare -a DEST_DIRS=()

add_unique_dest() {
  local d="$1/skills/$SKILL_NAME"
  local existing
  for existing in "${DEST_DIRS[@]+"${DEST_DIRS[@]}"}"; do
    [[ "$existing" == "$d" ]] && return 0
  done
  DEST_DIRS+=("$d")
}

if [[ "$SCOPE" == "global" ]]; then
  if [[ "$TARGET" == "auto" ]]; then
    for t in "${ALL_TOOLS[@]}"; do
      [[ "$t" == "universal" ]] && continue
      root="$(global_root_for "$t")"
      [[ -d "$root" ]] && add_unique_dest "$root"
    done
    if [[ ${#DEST_DIRS[@]} -eq 0 || -d "$HOME/.agents" ]]; then
      add_unique_dest "$HOME/.agents"
    fi
  elif [[ "$TARGET" == "all" ]]; then
    for t in "${ALL_TOOLS[@]}"; do
      add_unique_dest "$(global_root_for "$t")"
    done
  else
    add_unique_dest "$(global_root_for "$TARGET")"
  fi
elif [[ "$SCOPE" == "project" ]]; then
  if [[ "$TARGET" == "auto" ]]; then
    add_unique_dest "$PROJECT_PATH/.agents"
    [[ -d "$PROJECT_PATH/.claude" ]] && add_unique_dest "$PROJECT_PATH/.claude"
  elif [[ "$TARGET" == "all" ]]; then
    for t in "${ALL_TOOLS[@]}"; do
      add_unique_dest "$PROJECT_PATH/$(project_rel_for "$t")"
    done
  else
    add_unique_dest "$PROJECT_PATH/$(project_rel_for "$TARGET")"
  fi
else
  echo "Invalid --scope: $SCOPE (expected global or project)" >&2
  exit 1
fi

for dest in "${DEST_DIRS[@]}"; do
  if [[ "$UNINSTALL" == true ]]; then
    if [[ "$DRY_RUN" == true ]]; then
      echo "[DryRun] Would remove: $dest"
    elif [[ -d "$dest" ]]; then
      rm -rf "$dest"
      echo "[OK] Uninstalled from: $dest"
    else
      echo "[Skip] Not found: $dest"
    fi
    continue
  fi

  if [[ "$DRY_RUN" == true ]]; then
    echo "[DryRun] Would install $SKILL_NAME to: $dest"
    continue
  fi

  rm -rf "$dest"
  mkdir -p "$dest"
  cp "$SCRIPT_DIR/SKILL.md" "$dest/SKILL.md"
  cp -R "$SCRIPT_DIR/references" "$dest/references"
  cp -R "$SCRIPT_DIR/templates" "$dest/templates"
  echo "[OK] Installed $SKILL_NAME to: $dest"
done
