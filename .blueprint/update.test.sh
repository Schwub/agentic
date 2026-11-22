#!/bin/sh
# Creates a project with init, changes the blueprint, and runs the update.
set -eu
. "$(dirname "$0")/testlib.sh"

bp="$tmp/blueprint"
fresh_repo "$bp"
app="$tmp/my-app"
fresh_repo "$app"
(cd "$app" && .blueprint/init.sh >/dev/null)

# Project-owned changes the update must keep.
cd "$app"
awk '{ print } /^## Commands$/ { print "- Project rule kept" }' AGENTS.md > a && mv a AGENTS.md
echo "project-ignore" >> .gitignore
git commit -qam "Project changes"

# Blueprint changes: a new working agreement, a new skill, a dropped skill, a changed guard.
cd "$bp"
echo "- New agreement from the blueprint" >> AGENTS.md
mkdir .agents/skills/new-skill
printf -- '---\nname: new-skill\ndescription: test\n---\n' > .agents/skills/new-skill/SKILL.md
ln -s ../../.agents/skills/new-skill .claude/skills/new-skill
grep -v ux-design .agents/managed.txt > m && mv m .agents/managed.txt
printf '.agents/skills/new-skill\n.claude/skills/new-skill\n' >> .agents/managed.txt
rm -r .agents/skills/ux-design .claude/skills/ux-design
echo "# changed" >> .agents/guard.sh
git add --all -- .agents .claude AGENTS.md
git commit -qm "Blueprint changes"

cd "$app"
touch dirty
.agents/update.sh "file://$bp" >/dev/null 2>&1 && fail "update ran with uncommitted changes"
rm dirty

before=$(git rev-list --count HEAD)
.agents/update.sh "file://$bp" >/dev/null

[ "$(git rev-list --count HEAD)" = "$before" ] || fail "update committed by itself"
git diff --quiet || fail "update left unstaged changes"
cmp -s .agents/guard.sh "$bp/.agents/guard.sh" || fail "managed file not updated"
[ -f .claude/skills/new-skill/SKILL.md ] || fail "new skill not added"
[ ! -e .agents/skills/ux-design ] && [ ! -L .claude/skills/ux-design ] || fail "dropped skill still there"
grep -q "Project rule kept" AGENTS.md || fail "project section of AGENTS.md lost"
grep -q "New agreement from the blueprint" AGENTS.md || fail "working agreements not updated"
[ "$(grep -c '^# Working agreements$' AGENTS.md)" = 1 ] || fail "working agreements duplicated"
grep -qx "project-ignore" .gitignore || fail "project-owned file overwritten"
[ "$(cat .agents/blueprint-version)" = "$(git -C "$bp" rev-parse HEAD)" ] || fail "blueprint version not recorded"

# A project from before the update and before the working agreements moved
# into AGENTS.md, started the documented way: the script piped from the blueprint.
git commit -qm "Update"
sed -i.bak '/^# Working agreements$/,$d' AGENTS.md && rm AGENTS.md.bak
mkdir -p .claude/rules && echo "old" > .claude/rules/working-agreements.md
git rm -q .agents/update.sh .agents/managed.txt
git add AGENTS.md .claude/rules/working-agreements.md && git commit -qm "Old layout"
git fetch -q "file://$bp" main
(cd docs && git show FETCH_HEAD:.agents/update.sh | sh -s "file://$bp" >/dev/null)
grep -qx "# Working agreements" AGENTS.md || fail "working agreements not added to an old project"
[ ! -e .claude/rules/working-agreements.md ] || fail "old working agreements file kept"
[ -x .agents/update.sh ] || fail "update script not installed by the first run"

"$src/.agents/update.sh" "file://$bp" >/dev/null 2>&1 && fail "update ran in the blueprint"
echo "update tests passed"
