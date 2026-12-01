#!/usr/bin/env bash
# Build all three CVs with XeLaTeX (fonts are loaded from ./fonts).
set -euo pipefail
cd "$(dirname "$0")"
for lang in english español deutsch; do
  (cd "$lang" && xelatex -interaction=nonstopmode -halt-on-error cv.tex >/dev/null && echo "✓ $lang/cv.pdf")
done
