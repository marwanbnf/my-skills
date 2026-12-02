# my-skills

كل مهارات Claude في مكان واحد. كل جلسة جديدة تجلب هذا المستودع وتثبّت مهاراته
تلقائياً، فتعمل في أي مشروع.

All of my Claude skills in one place. Every new cloud session clones this repo
and installs the skills user-wide, so they work in every project.

## Install

Cloud sessions do this automatically through the environment's setup script.
To install by hand (for example on your own computer):

```bash
git clone https://github.com/marwanbnf/my-skills && ./my-skills/install.sh
```

## Skills

| Group | Skills | Source and license |
|---|---|---|
| Design taste | taste-skill, taste-skill-v1, soft-skill, minimalist-skill, brutalist-skill, gpt-tasteskill, redesign-skill, stitch-skill, output-skill, image-to-code-skill | [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill), MIT (`licenses/taste-skill-LICENSE`) |
| Design images | brandkit, imagegen-frontend-web, imagegen-frontend-mobile, image-to-code | [Leonxlnx/imagegen-skills](https://github.com/Leonxlnx/imagegen-skills), MIT (license in each folder) |
| Design system | impeccable, plus 4 agents in `agents/` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| Design references | design-md-library (84 DESIGN.md files) | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md), MIT |
| React and Vercel | react-best-practices, composition-patterns, react-view-transitions, react-native-skills, web-design-guidelines, writing-guidelines, deploy-to-vercel, vercel-cli-with-tokens, vercel-optimize | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills), MIT |
| Video | hyperframes, hyperframes-cli, hyperframes-registry, media-use, figma, remotion-to-hyperframes, reverse-any-video, slideshow, style-sampling | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes), Apache-2.0 (`licenses/hyperframes-LICENSE`) |
| Video | onetake | [feitangyuan/onetake](https://github.com/feitangyuan/onetake), PolyForm Noncommercial 1.0.0: commercial or client work needs the paid licence |
| Video | lemo-opuscar | [lemomo-ai/lemo-opuscar](https://github.com/lemomo-ai/lemo-opuscar), MIT code, demo films CC BY 4.0 |
| Animation | claude-animation-base | [JohnHeibel/ClaudeAnimationBase](https://github.com/JohnHeibel/ClaudeAnimationBase), MIT (wrapper `SKILL.md` written for it) |
| Testing | playwright-cli | [microsoft/playwright-cli](https://github.com/microsoft/playwright-cli), Apache-2.0. Needs `npm install -g @playwright/cli@latest` |
| Code health | desloppify | [peteromallet/desloppify](https://github.com/peteromallet/desloppify), MIT (`licenses/desloppify-LICENSE`). Needs `pip install "desloppify[full]"` |
| Web quality | accessibility, core-web-vitals | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills), MIT (`licenses/web-quality-skills-LICENSE`) |
| Web quality | accessibility-auditor | Source not recorded on the original machine, no license file |
| Motion and feel | animate, animation-vocabulary, apple-design, mobile-native | [emilkowalski/skills](https://github.com/emilkowalski/skills), MIT (`licenses/emilkowalski-skills-LICENSE`) |
| Arabic | arabic-design | [jamalmohafil/claude-skills](https://github.com/jamalmohafil/claude-skills), MIT |
| Design pack | design, brand, banner-design, design-system, slides, ui-styling | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), MIT (`licenses/ui-ux-pro-max-skill-LICENSE`; ui-styling also has its own) |
| Design | frontend-design | [anthropics/skills](https://github.com/anthropics/skills), license in folder |
| Design | interface-design | [dammyjay93/interface-design](https://github.com/dammyjay93/interface-design), MIT |
| Design | design-mobile-apps | [designed-by-ai/skills](https://github.com/designed-by-ai/skills), MIT |
| Design | tailwind-design-system | [wshobson/agents](https://github.com/wshobson/agents), MIT |
| 3D | threejs-fundamentals, threejs-animation, threejs-geometry, threejs-interaction, threejs-lighting, threejs-loaders, threejs-materials, threejs-postprocessing, threejs-shaders, threejs-textures | [cloudai-x/threejs-skills](https://github.com/cloudai-x/threejs-skills), MIT (`licenses/threejs-skills-LICENSE`) |
| Workflow | sp-brainstorming, sp-writing-plans, sp-executing-plans, sp-subagent-driven-development, sp-dispatching-parallel-agents, sp-systematic-debugging, sp-test-driven-development, sp-verification-before-completion, sp-requesting-code-review, sp-receiving-code-review, sp-using-git-worktrees, sp-finishing-a-development-branch, sp-using-superpowers, sp-writing-skills | [obra/superpowers](https://github.com/obra/superpowers), MIT (`licenses/superpowers-LICENSE`) |
| Workflow | one-skill-to-rule-them-all (task-observer) | [rebelytics/one-skill-to-rule-them-all](https://github.com/rebelytics/one-skill-to-rule-them-all), CC BY 4.0 |
| Testing | playwright-best-practices | [currents-dev/playwright-best-practices-skill](https://github.com/currents-dev/playwright-best-practices-skill), license in folder |
| Code maps | graphify | [safishamsi/graphify](https://github.com/safishamsi/graphify), Apache-2.0. Needs `pip install graphifyy` (the skill installs it itself if missing) |
| Skills | find-skills | [vercel-labs/skills](https://github.com/vercel-labs/skills), MIT |

`ui-ux-pro-max` is not here because it is already an Anthropic account skill.

## Plugins

`install.sh` also installs the [claude-mem](https://github.com/thedotmack/claude-mem) plugin (`claude-mem@thedotmack`) with the `claude` CLI, with its packages and its `claude-mem` launcher in `~/.local/bin`. That brings its 21 skills (`claude-mem:mem-search`, `claude-mem:make-plan`, ...). Its memory lives in `~/.claude-mem`, which a cloud container loses when it is reclaimed; `claude-mem:cloud-sync` can sync it to cmem.ai.

## Commands

`commands/` holds slash commands; `install.sh` copies them to `~/.claude/commands/`.

- `/tidy-ui`: walks through a site's UI and tidies it page by page without breaking anything.
- `/stats`: Claude Code usage report. It needs `~/.claude/scripts/cc-heatmap.py`, which was not in the export, so only its `ccusage` half works.

## Not added from the October 2026 export

- `impeccable`, `web-design-guidelines`, `vercel-react-best-practices`, `vercel-react-view-transitions`: already here (the last two as `react-best-practices` and `react-view-transitions`).
- `ui-ux-pro-max`: an Anthropic account skill already.
- `source-command-tidy-ui`: a Codex copy of `/tidy-ui`.
