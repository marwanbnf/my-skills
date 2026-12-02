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
