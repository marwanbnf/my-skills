#!/bin/bash
# Install every skill, agent and command in this repo for the current user, so
# they work in every project: skills -> ~/.claude/skills,
# agents -> ~/.claude/agents, commands -> ~/.claude/commands.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.claude/skills ~/.claude/agents ~/.claude/commands
cp -r skills/. ~/.claude/skills/
cp -r agents/. ~/.claude/agents/
cp -r commands/. ~/.claude/commands/
echo "Installed $(ls skills | wc -l) skills, $(ls agents | wc -l) agents and $(ls commands | wc -l) commands."

# Plugins. Best effort: a failure here must not stop the session from starting.
if command -v claude >/dev/null 2>&1; then
  claude plugin marketplace add thedotmack/claude-mem >/dev/null 2>&1 || true
  claude plugin install claude-mem@thedotmack >/dev/null 2>&1 || true
  P=$(ls -d ~/.claude/plugins/cache/thedotmack/claude-mem/*/ 2>/dev/null | sort -V | tail -1)
  if [ -n "$P" ]; then
    (cd "$P" && timeout 300 node scripts/version-check.js >/dev/null 2>&1) || true
    CLAUDE_PLUGIN_ROOT="${P%/}" timeout 120 node "$P/scripts/ensure-launcher.cjs" >/dev/null 2>&1 || true
    echo "Installed plugin claude-mem."
  fi
fi
