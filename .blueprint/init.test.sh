#!/bin/sh
# Runs init on a throwaway copy of the working tree, as if just created from the template.
set -eu
src=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export GIT_AUTHOR_NAME=test GIT_AUTHOR_EMAIL=test@example.com
export GIT_COMMITTER_NAME=test GIT_COMMITTER_EMAIL=test@example.com

fail() { echo "FAIL: $1" >&2; exit 1; }

repo="$tmp/my-app"
mkdir "$repo"
(cd "$src" && git ls-files -z | tar --null -T - -cf -) | tar -xf - -C "$repo"
cd "$repo"
git init -q -b main
git add .
git commit -q -m "Initial commit"

touch dirty
.blueprint/init.sh >/dev/null 2>&1 && fail "init ran with uncommitted changes"
rm dirty

.blueprint/init.sh >/dev/null

[ "$(git rev-list --count HEAD)" = 2 ] || fail "expected one init commit"
[ -z "$(git status --porcelain)" ] || fail "init left uncommitted changes"
[ ! -e .blueprint ] || fail ".blueprint/ still exists"
head -1 AGENTS.md | grep -qx '# AGENTS.md' || fail "AGENTS.md does not start with the template"
grep -q '<command>' AGENTS.md || fail "AGENTS.md has no template placeholders"
grep -qx '# Working agreements' AGENTS.md || fail "working agreements missing"
grep -q '^# my-app' README.md || fail "README has no project name"
[ -f docs/blueprint-feedback.md ] || fail "feedback file missing"
! grep -q 'init\|Blueprint only' mise.toml || fail "blueprint-only tasks left in mise.toml"
grep -q 'check:guard' mise.toml || fail "shared check task removed"
.agents/guard.test.sh >/dev/null || fail "guard tests fail after init"

.blueprint/init.sh >/dev/null 2>&1 && fail "init ran twice"
git -C "$src" rev-list --count HEAD | grep -qx 1 && fail "source repo has one commit"
(cd "$src" && .blueprint/init.sh >/dev/null 2>&1) && fail "init ran in the blueprint"
echo "init tests passed"
