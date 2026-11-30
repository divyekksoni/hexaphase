#!/usr/bin/env node
// Hexaphase CLI: scaffolds the Hexaphase folder structure into a project.
// Usage: npx hexaphase init [folder]
"use strict";

const fs = require("fs");
const path = require("path");

const TEMPLATE = path.join(__dirname, "..", "template");
const VERSION = require("../package.json").version;

function help() {
  console.log(`
Hexaphase v${VERSION} - folder-first SDLC framework for AI-assisted development

Usage:
  npx hexaphase init [folder]   Create the Hexaphase structure (default: current folder)
  npx hexaphase --version       Show version
  npx hexaphase --help          Show this help

Existing files are never overwritten.
`);
}

// Copy template into target, skipping files that already exist.
function copyDir(src, dest, stats) {
  fs.mkdirSync(dest, { recursive: true });
  for (const entry of fs.readdirSync(src, { withFileTypes: true })) {
    const s = path.join(src, entry.name);
    const d = path.join(dest, entry.name);
    if (entry.isDirectory()) {
      copyDir(s, d, stats);
    } else if (fs.existsSync(d)) {
      stats.skipped.push(d);
    } else {
      fs.copyFileSync(s, d);
      stats.created.push(d);
    }
  }
}

function init(folder) {
  const target = path.resolve(folder || ".");
  const stats = { created: [], skipped: [] };
  copyDir(TEMPLATE, target, stats);

  const rel = (p) => path.relative(target, p) || ".";
  console.log(`\n✔ Hexaphase ready in ${target}\n`);
  stats.created.forEach((p) => console.log("  + " + rel(p)));
  stats.skipped.forEach((p) => console.log("  = " + rel(p) + " (exists, kept)"));
  console.log(`
Next steps:
  1. Open the project in your AI tool (Claude Code, Cursor, Copilot, ...)
  2. Tell the AI: "Hexaphase Session Start"
  3. Start planning in 1-Planning/

Docs: https://github.com/divyekksoni/hexaphase
`);
}

const [cmd, arg] = process.argv.slice(2);
if (cmd === "init") init(arg);
else if (cmd === "-v" || cmd === "--version") console.log(VERSION);
else help();
