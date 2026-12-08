#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if command -v tectonic >/dev/null 2>&1; then
  tectonic --keep-logs --keep-intermediates --synctex template.tex
else
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
  bibtex template
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
  xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
fi
if [[ -f template.blg ]] && grep -Eqi 'error message|Warning--' template.blg; then
  echo 'Check the bibliography in template.blg.' >&2
  exit 1
fi
