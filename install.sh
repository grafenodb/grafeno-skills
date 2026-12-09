#!/bin/sh
# Copies the Grafeno skills into agents' skill folders.
#   sh install.sh              ~/.agents/skills and ~/.claude/skills
#   sh install.sh --project    ./.agents/skills and ./.claude/skills
#   sh install.sh --dir DIR    DIR only
set -eu

here=$(cd "$(dirname "$0")" && pwd)
targets="$HOME/.agents/skills $HOME/.claude/skills"
case "${1:-}" in
  --project) targets="$PWD/.agents/skills $PWD/.claude/skills" ;;
  --dir)
    [ -n "${2:-}" ] || { echo "--dir needs a folder" >&2; exit 2; }
    targets="$2"
    ;;
  "") ;;
  *) echo "usage: sh install.sh [--project | --dir DIR]" >&2; exit 2 ;;
esac

for target in $targets; do
  mkdir -p "$target"
  for skill in "$here"/skills/*/; do
    name=$(basename "$skill")
    rm -rf "${target:?}/$name"
    cp -R "$skill" "$target/$name"
  done
  echo "installed in $target"
done
