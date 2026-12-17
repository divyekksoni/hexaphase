# Hexaphase

A folder-first SDLC framework for AI-assisted software development. 2 files, 6 folders, any AI tool.

```bash
npx hexaphase init my-project
```

This creates the Hexaphase structure in `my-project/` (or the current folder if you leave the name out). Existing files are never overwritten.

> **Use `npx`, not `npm install`.** Hexaphase is a scaffolding tool, not a library. `npm install hexaphase` (the command in npm's sidebar) only puts it in `node_modules/` and creates no project folders. If you ran it by mistake, undo it with `npm uninstall hexaphase` and then run the `npx` command above.

```
my-project/
├── ai-instructions.md   ← the rulebook every AI reads first
├── project-health.md    ← live status: phase, gates, risks, decisions, session log
├── 1-Planning/  2-Analysis/  3-Design/
├── 4-Coding/main-app/
└── 5-Testing/  6-Deployment/
```

Then open the project in your AI tool and say **"Hexaphase Session Start"**.

Works with any programming language. Tested with Claude Code and Gemini CLI.

Created by Divyek Soni · https://github.com/divyekksoni/hexaphase
