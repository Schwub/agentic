#!/bin/sh
# Turns a fresh clone of the blueprint into a new project: project AGENTS.md
# from the template, README stub, no .blueprint/, fresh git history.
# Usage: mise run init [project-name]   (default: the directory name)
set -eu
cd "$(dirname "$0")/.."
name=${1:-$(basename "$PWD")}

# Everything deleted below must still exist on the remote.
[ -z "$(git status --porcelain)" ] || { echo "init: uncommitted changes, aborting" >&2; exit 1; }
[ -n "$(git branch -r --contains HEAD)" ] || { echo "init: HEAD is not pushed, aborting" >&2; exit 1; }
source=$(basename "$(git remote get-url origin)" .git)@$(git rev-parse --short HEAD)

{
  cat .blueprint/templates/AGENTS.md
  echo
  sed -n '/^# Working agreements$/,$p' AGENTS.md
} > AGENTS.md.new
mv AGENTS.md.new AGENTS.md

printf '# %s\n\nAgent setup: see [AGENTS.md](AGENTS.md).\n' "$name" > README.md

# The init task is the last one in mise.toml.
sed '/^\[tasks\.init\]$/,$d' mise.toml > mise.toml.new
mv mise.toml.new mise.toml

rm -rf .blueprint .git
git init -q -b main
git add .
git commit -q -m "Start $name from $source"
echo "Created project '$name'. Next: fill in the placeholders in AGENTS.md (see docs/agents-md-guide.md)."
