---
description: Claude Code usage — activity heatmap + token/cost report
allowed-tools: Bash(python:*), Bash(npx -y ccusage@latest:*)
---

## Activity heatmap (local data)

!`python "$HOME/.claude/scripts/cc-heatmap.py" 15`

## Token & cost report

!`npx -y ccusage@latest monthly`

---

Present the two reports above to the user. Summarise briefly in the user's language:
total tokens, active days, current streak, busiest day, and the top project.
Note that the cost column is API-equivalent pricing, not money actually billed
on a subscription. Do not re-run the commands.
