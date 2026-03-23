#!/bin/bash
# gstack helper script for OpenClaw
# Usage: gstack-helper.sh <skill-name> [repo-path]

SKILL_NAME="$1"
REPO_PATH="${2:-$(pwd)}"

# Validate skill exists
SKILL_FILE="$HOME/.claude/skills/gstack/${SKILL_NAME}/SKILL.md"
if [ ! -f "$SKILL_FILE" ]; then
    echo "ERROR: Skill '$SKILL_NAME' not found"
    echo "Available skills:"
    ls -1 "$HOME/.claude/skills/gstack/" | grep -v "^[.]" | grep -v "^[A-Z]" | grep -v "^bin$" | grep -v "^node_modules$"
    exit 1
fi

# Check if gstack is installed
if [ ! -d "$HOME/.claude/skills/gstack" ]; then
    echo "ERROR: gstack not installed"
    echo "Install with: git clone https://github.com/garrytan/gstack.git ~/.claude/skills/gstack"
    exit 1
fi

# Change to repo if specified
if [ -n "$REPO_PATH" ] && [ -d "$REPO_PATH" ]; then
    cd "$REPO_PATH"
fi

# Run preamble to set up environment
source <("$HOME/.claude/skills/gstack/bin/gstack-slug" 2>/dev/null) || true

# Output skill info
echo "=== gstack skill: $SKILL_NAME ==="
echo "Repo: $(git rev-parse --show-toplevel 2>/dev/null || echo 'not a git repo')"
echo "Branch: $(git branch --show-current 2>/dev/null || echo 'unknown')"
echo ""
echo "Skill file: $SKILL_FILE"
echo ""

# For browse skill, check if binary is built
if [ "$SKILL_NAME" = "browse" ]; then
    BROWSE_BIN="$HOME/.claude/skills/gstack/browse/dist/browse"
    if [ ! -x "$BROWSE_BIN" ]; then
        echo "WARNING: Browse binary not built"
        echo "Run: cd ~/.claude/skills/gstack && ./setup"
    else
        echo "Browse binary: READY"
    fi
fi

# Output the skill description (first 50 lines)
echo "---"
head -50 "$SKILL_FILE" | grep -A 10 "^description:"
echo "---"
echo ""
echo "To execute this skill, OpenClaw will read and follow the workflow in:"
echo "$SKILL_FILE"
