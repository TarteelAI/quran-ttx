#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/font-files"

shopt -s nullglob
for font in *.ttx; do
  if [ -f "$font" ]; then
    git add "$font"
    if ! git diff --cached --quiet -- "$font"; then
      git commit -m "Update font: $font"
    fi
  fi
done
