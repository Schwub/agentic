#!/bin/sh
# Checks the blueprint's skills: valid frontmatter, and every skill that
# projects should get is listed in .agents/managed.txt and linked for Claude Code.
set -eu
cd "$(dirname "$0")/.."
fail=0
for dir in .agents/skills/*/; do
  name=$(basename "$dir")
  file="$dir/SKILL.md"
  fm=$(sed -n '2,/^---$/p' "$file")
  echo "$fm" | grep -qx "name: $name" || { echo "FAIL: $name: frontmatter name must be '$name'"; fail=1; }
  desc=$(echo "$fm" | sed -n 's/^description: //p')
  [ -n "$desc" ] || { echo "FAIL: $name: no description"; fail=1; }
  case "$desc" in
    \"*|\'*) ;;
    *': '*|*' #'*) echo "FAIL: $name: unquoted ': ' or ' #' in description breaks YAML"; fail=1 ;;
  esac
  [ "$(readlink ".claude/skills/$name")" = "../../.agents/skills/$name" ] || { echo "FAIL: $name: missing link .claude/skills/$name"; fail=1; }
  [ "$name" = harvest ] && continue
  for p in ".agents/skills/$name" ".claude/skills/$name"; do
    grep -qxF "$p" .agents/managed.txt || { echo "FAIL: $p missing from .agents/managed.txt"; fail=1; }
  done
done
while read -r p; do
  [ -e "$p" ] || [ -L "$p" ] || { echo "FAIL: $p in .agents/managed.txt doesn't exist"; fail=1; }
done < .agents/managed.txt
[ "$fail" = 0 ] && echo "skills checks passed"
exit "$fail"
