#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"

copy_one() {
  local name="$1"
  local src="$SKILLS_DIR/$name/SKILL.md"
  local targets=("$HOME/.qoder/skills/$name" "$HOME/.copaw/skills/$name")
  for ws in dujie-Agent default; do
    if [[ -d "$HOME/.copaw/workspaces/$ws" ]]; then
      targets+=("$HOME/.copaw/workspaces/$ws/skills/$name")
    fi
  done
  for t in "${targets[@]}"; do
    mkdir -p "$t"
    cp "$src" "$t/SKILL.md"
    echo "installed $name -> $t"
  done
}

for d in "$SKILLS_DIR"/*; do
  [[ -d "$d" ]] || continue
  name="$(basename "$d")"
  copy_one "$name"
done

echo "Done. Ensure workspace skill.json registers skills with enabled=true (additive)."
