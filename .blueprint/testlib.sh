# Shared by the blueprint's tests: a throwaway directory and a way to copy
# the working tree into a fresh repo, like one made from the template.
src=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export GIT_AUTHOR_NAME=test GIT_AUTHOR_EMAIL=test@example.com
export GIT_COMMITTER_NAME=test GIT_COMMITTER_EMAIL=test@example.com

fail() { echo "FAIL: $1" >&2; exit 1; }

fresh_repo() {
  mkdir "$1"
  (cd "$src" && git ls-files -z | tar --null -T - -cf -) | tar -xf - -C "$1"
  git -C "$1" init -q -b main
  git -C "$1" add .
  git -C "$1" commit -q -m "Initial commit"
}
