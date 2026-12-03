#!/usr/bin/env sh
# Installs product-story-deck together with the two skills it calls,
# as sibling folders in one skills directory.
#
#   sh install.sh                    # ~/.claude/skills (all projects)
#   sh install.sh .claude/skills     # this project only
set -e

DEST="${1:-$HOME/.claude/skills}"
mkdir -p "$DEST"

for name in product-story-deck figma-to-html-prototype architecture-to-simple-flow; do
  dir="$DEST/$name"
  if [ -d "$dir/.git" ]; then
    echo "update  $dir"
    git -C "$dir" pull --ff-only
  elif [ -e "$dir" ]; then
    echo "skip    $dir (exists and is not a git clone)"
  else
    echo "install $dir"
    git clone --depth 1 "https://github.com/rifqioe/$name.git" "$dir"
  fi
done

echo "Done. Restart Claude Code so it picks up the skills."
