# Hexaphase

A folder-first SDLC framework for AI-assisted software development. 2 files, 6 folders, any AI tool.

```bash
npx hexaphase init my-project
```

This creates the Hexaphase structure in `my-project/` (or the current folder if you leave the name out). Existing files are never overwritten.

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
