#!/usr/bin/env bash
# sync every cortex skill (plus mac-setup shared skills like wrap-up) into
# ~/.agents/skills/ (Antigravity / cross-agent standard) and ~/.gemini/skills/ (Gemini CLI).
# idempotent: skips correct symlinks, repairs stale ones, removes dead cortex links.

set -euo pipefail

CORTEX_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_HOME="${CORTEX_TARGET_HOME:-$HOME}"
SHARED_SKILLS="$TARGET_HOME/Developer/code/mac-setup/agents/shared/skills"

is_cortex_skill_target() {
  case "$1" in
    "$CORTEX_ROOT"/*) return 0 ;;
    */cortex/agent-workflows/*) return 0 ;;
    */cortex/design/*) return 0 ;;
    */cortex/local/*) return 0 ;;
    */cortex/engineering/*) return 0 ;;
    */cortex/marketing/skills/*) return 0 ;;
    *) return 1 ;;
  esac
}

sync_dir() {
  local target_dir="$1"
  mkdir -p "$target_dir"
  local wanted=""

  while IFS= read -r category; do
    for skill_dir in "$CORTEX_ROOT/$category"/*/; do
      [ -d "$skill_dir" ] || continue
      [ -f "$skill_dir/SKILL.md" ] || continue
      local name target current
      name="$(basename "$skill_dir")"
      wanted="$wanted
$name"
      target="$target_dir/$name"

      if [ -L "$target" ]; then
        current="$(readlink "$target")"
        if [ "$current" != "${skill_dir%/}" ]; then
          rm "$target"
        fi
      elif [ -e "$target" ]; then
        continue
      fi

      [ -e "$target" ] || ln -s "${skill_dir%/}" "$target"
    done
  done < <(node "$CORTEX_ROOT/scripts/skill-catalog.js" categories --sync)

  # Also link shared Mac skills (wrap-up, share-setup, etc.) if present.
  if [ -d "$SHARED_SKILLS" ]; then
    for skill_dir in "$SHARED_SKILLS"/*/; do
      [ -d "$skill_dir" ] || continue
      [ -f "$skill_dir/SKILL.md" ] || continue
      local name target current
      name="$(basename "$skill_dir")"
      target="$target_dir/$name"
      if [ -L "$target" ]; then
        current="$(readlink "$target")"
        if [ "$current" != "${skill_dir%/}" ]; then
          rm "$target"
        fi
      elif [ -e "$target" ]; then
        continue
      fi
      [ -e "$target" ] || ln -s "${skill_dir%/}" "$target"
    done
  fi

  # Remove stale or deleted cortex skill symlinks only (preserve personal-context, call-context, find-skills, etc.).
  for link in "$target_dir"/*; do
    [ -L "$link" ] || continue
    local name target
    name="$(basename "$link")"
    target="$(readlink "$link")"
    if is_cortex_skill_target "$target"; then
      if ! printf '%s\n' "$wanted" | grep -qx "$name" || [ ! -e "$link" ]; then
        rm "$link"
      fi
    fi
  done
}

sync_dir "$TARGET_HOME/.agents/skills"
sync_dir "$TARGET_HOME/.gemini/skills"
