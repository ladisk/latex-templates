#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if command -v tectonic >/dev/null 2>&1; then
  tectonic --keep-logs --keep-intermediates --synctex predloga.tex
else
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
  bibtex predloga
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
fi
if [[ -f predloga.blg ]] && grep -Eqi 'error message|Warning--' predloga.blg; then
  echo 'Preverite bibliografijo v predloga.blg.' >&2
  exit 1
fi
