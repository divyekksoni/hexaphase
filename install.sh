#!/bin/sh
# Hexaphase installer for macOS / Linux - no Node, Python or other runtime needed.
#
#   curl -fsSL https://divyekksoni.github.io/hexaphase/install.sh | sh
#   curl -fsSL https://divyekksoni.github.io/hexaphase/install.sh | sh -s -- my-project
#
# Creates the Hexaphase structure in the given folder (default: current folder).
# Existing files are never overwritten.
set -eu

REPO="${HEXAPHASE_REPO:-divyekksoni/hexaphase}"
BRANCH="${HEXAPHASE_BRANCH:-main}"
SOURCE="${HEXAPHASE_SOURCE:-https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH}"
TARGET="${1:-.}"

command -v curl >/dev/null 2>&1 || { echo "Error: curl is required." >&2; exit 1; }
command -v tar  >/dev/null 2>&1 || { echo "Error: tar is required." >&2; exit 1; }

TMP=$(mktemp -d 2>/dev/null || mktemp -d -t hexaphase)
trap 'rm -rf "$TMP"' EXIT INT TERM

echo "Downloading Hexaphase template..."
curl -fsSL "$SOURCE" -o "$TMP/hexaphase.tar.gz"
tar -xzf "$TMP/hexaphase.tar.gz" -C "$TMP"

# The archive unpacks to <repo>-<branch>/; the structure lives in its template/ folder.
SRC=$(find "$TMP" -mindepth 2 -maxdepth 2 -type d -name template | head -n 1)
[ -n "$SRC" ] || { echo "Error: template/ folder not found in $REPO@$BRANCH." >&2; exit 1; }

mkdir -p "$TARGET"
TARGET=$(cd "$TARGET" && pwd)
echo ""
echo "Hexaphase ready in $TARGET"
echo ""

cd "$SRC"
find . -type d | while IFS= read -r d; do mkdir -p "$TARGET/$d"; done
find . -type f | sort | while IFS= read -r f; do
  rel=${f#./}
  if [ -e "$TARGET/$rel" ]; then
    echo "  = $rel (exists, kept)"
  else
    cp "$f" "$TARGET/$rel"
    echo "  + $rel"
  fi
done

cat <<EOF

Next steps:
  1. Open the project in your AI tool (Claude Code, Cursor, Copilot, ...)
  2. Tell the AI: "Hexaphase Session Start"
  3. Start planning in 1-Planning/

Docs: https://github.com/$REPO
EOF
