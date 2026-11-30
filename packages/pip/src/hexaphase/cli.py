"""Hexaphase CLI: scaffolds the Hexaphase folder structure into a project.

Usage: hexaphase init [folder]
"""
import shutil
import sys
from pathlib import Path

from . import __version__

TEMPLATE = Path(__file__).parent / "template"

HELP = f"""
Hexaphase v{__version__} - folder-first SDLC framework for AI-assisted development

Usage:
  hexaphase init [folder]   Create the Hexaphase structure (default: current folder)
  hexaphase --version       Show version
  hexaphase --help          Show this help

Existing files are never overwritten.
"""


def init(folder: str = ".") -> None:
    target = Path(folder).resolve()
    created, skipped = [], []
    for src in sorted(TEMPLATE.rglob("*")):
        dest = target / src.relative_to(TEMPLATE)
        if src.is_dir():
            dest.mkdir(parents=True, exist_ok=True)
        elif dest.exists():
            skipped.append(dest)
        else:
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dest)
            created.append(dest)

    print(f"\n✔ Hexaphase ready in {target}\n")
    for p in created:
        print(f"  + {p.relative_to(target)}")
    for p in skipped:
        print(f"  = {p.relative_to(target)} (exists, kept)")
    print(
        "\nNext steps:\n"
        "  1. Open the project in your AI tool (Claude Code, Cursor, Copilot, ...)\n"
        '  2. Tell the AI: "Hexaphase Session Start"\n'
        "  3. Start planning in 1-Planning/\n\n"
        "Docs: https://github.com/divyekksoni/hexaphase\n"
    )


def main() -> None:
    args = sys.argv[1:]
    cmd = args[0] if args else ""
    if cmd == "init":
        init(args[1] if len(args) > 1 else ".")
    elif cmd in ("-v", "--version"):
        print(__version__)
    else:
        print(HELP)


if __name__ == "__main__":
    main()
