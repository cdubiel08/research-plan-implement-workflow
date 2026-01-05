#!/usr/bin/env bash
set -euo pipefail

# Collect metadata for thoughts documents
# Usage: ./scripts/thoughts/spec_metadata.sh

# Date/time with timezone
DATETIME_TZ=$(date '+%Y-%m-%d %H:%M:%S %Z')
FILENAME_TS=$(date '+%Y-%m-%d_%H-%M-%S')
DATE_ONLY=$(date '+%Y-%m-%d')

# Git metadata
if command -v git >/dev/null 2>&1 && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  REPO_ROOT=$(git rev-parse --show-toplevel)
  REPO_NAME=$(basename "$REPO_ROOT")
  GIT_BRANCH=$(git branch --show-current 2>/dev/null || git rev-parse --abbrev-ref HEAD)
  GIT_COMMIT=$(git rev-parse HEAD)
  GIT_COMMIT_SHORT=$(git rev-parse --short HEAD)
else
  REPO_ROOT=""
  REPO_NAME="unknown"
  GIT_BRANCH=""
  GIT_COMMIT=""
  GIT_COMMIT_SHORT=""
fi

# Researcher name (from git config or fallback)
RESEARCHER=$(git config user.name 2>/dev/null || echo "claude")

# Output metadata
echo "Current Date/Time (TZ): $DATETIME_TZ"
echo "Date Only: $DATE_ONLY"
[ -n "$GIT_COMMIT" ] && echo "Current Git Commit Hash: $GIT_COMMIT"
[ -n "$GIT_COMMIT_SHORT" ] && echo "Short Commit Hash: $GIT_COMMIT_SHORT"
[ -n "$GIT_BRANCH" ] && echo "Current Branch Name: $GIT_BRANCH"
echo "Repository Name: $REPO_NAME"
echo "Timestamp For Filename: $FILENAME_TS"
echo "Researcher: $RESEARCHER"
