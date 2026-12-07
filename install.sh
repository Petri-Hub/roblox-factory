#!/usr/bin/env bash
# Builds this factory's Claude Code home, outside the repository so that logins and transcripts never reach git.
# Safe to run again.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
home="$(dirname "$repo")/.homes/$(basename "$repo")"
mkdir -p "$home"

for entry in agents skills settings.json; do
  if [ -e "$home/$entry" ] && [ ! -L "$home/$entry" ]; then
    echo "error: $home/$entry exists and is not a link" >&2
    exit 1
  fi
  ln -sfn "$repo/$entry" "$home/$entry"
done

cat <<MESSAGE
Home ready: $home

1. Sign in once:
   CLAUDE_CONFIG_DIR=$home claude auth login
2. In T3 Code, add a Claude provider with:
   Binary path:             $repo/bin/claude-factory
   CLAUDE_CONFIG_DIR path:  $home
   Custom models:           none; the wrapper fills them from $repo/agents
3. In that provider's model list, hide the built-in Claude models.
MESSAGE
