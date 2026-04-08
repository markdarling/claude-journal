#!/bin/bash
# Update journal skill files from GitHub without touching your entries

set -e

REPO="markdarling/claude-journal"
BRANCH="main"
BASE="https://raw.githubusercontent.com/$REPO/$BRANCH"

SKILLS="journal mood on-this-day patterns review unresolved"

echo "Fetching latest skill files..."

# Update all skills
for SKILL in $SKILLS; do
  mkdir -p ".claude/skills/$SKILL"
  curl -sL "$BASE/.claude/skills/$SKILL/SKILL.md" -o ".claude/skills/$SKILL/SKILL.md"
  echo "  Updated $SKILL"
done

# Update project context
curl -sL "$BASE/CLAUDE.md" -o CLAUDE.md
echo "  Updated CLAUDE.md"

# Update this script too
curl -sL "$BASE/update.sh" -o update.sh
chmod +x update.sh

echo "Done."
