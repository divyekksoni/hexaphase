#!/bin/sh
# Copy template/ (the single source of truth) into the npm and pip packages.
# Run this before every npm publish / PyPI upload.
set -eu
ROOT=$(cd "$(dirname "$0")/.." && pwd)
for DEST in "$ROOT/packages/npm/template" "$ROOT/packages/pip/src/hexaphase/template"; do
  rm -rf "$DEST"
  cp -R "$ROOT/template" "$DEST"
  echo "Synced template/ -> ${DEST#$ROOT/}"
done
