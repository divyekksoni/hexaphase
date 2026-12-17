# Changelog

All notable changes to the Hexaphase framework are documented here.
Hexaphase uses [Semantic Versioning](https://semver.org/): MAJOR for breaking changes to the folder structure or rituals, MINOR for new guidance, PATCH for fixes and wording.

## [Unreleased]

## [1.1.1] - 2026-12-17
### Fixed
- npm and root README: added a note to use `npx hexaphase init`, not `npm install hexaphase` (which only installs into `node_modules/` and creates no folders). npm package only; the PyPI package stays at 1.1.0.

## [1.1.0] - 2026-12-12 (DOI: 10.5281/zenodo.25125352)
### Added
- One-command installers that copy the same 12-file template and never overwrite existing files: `npx hexaphase init <dir>` (npm), `pip install hexaphase` then `hexaphase init <dir>` (PyPI), and shell (`install.sh`) and PowerShell (`install.ps1`) one-liners that need no Node.js or Python.
- Phase Gates table: **Outcome** (As-is / With changes / Rejected) and **What changed and why** columns, so the record shows how often the human changes or rejects AI work at each gate.
- Decisions Log: **Source** column (`[human]`, `[AI-proposed]`, `[AI-modified]`).
- `ai-instructions.md`: the AI records gate outcomes the human states and tags decision sources.
- Research paper (preprint): DOI [10.5281/zenodo.25124172](https://doi.org/10.5281/zenodo.25124172), set as the preferred citation in `CITATION.cff`.

## [1.0.0] - 2026-11-07 (DOI: 10.5281/zenodo.24029074)
### Added
- Initial public release, by Divyek Soni.
- Root files: `ai-instructions.md`, `project-health.md`.
- Six phase folders: Planning, Analysis, Design, Coding (`main-app` plus supporting apps), Testing, Deployment.
- Six principles, three rituals (Hexaphase Session Start, Hexaphase Session End, Phase Gate) with typed commands, roles.
- Tested with Claude Code and Gemini CLI (`CLAUDE.md`, `GEMINI.md`). Setup notes for other tools are in the GUIDE (untested).
- Guidance for Hexaphase Lite, adopting in existing projects, and tooling.
