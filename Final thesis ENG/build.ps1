param()
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (Get-Command tectonic -ErrorAction SilentlyContinue) {
        & tectonic --keep-logs --keep-intermediates --synctex template.tex
        if ($LASTEXITCODE -ne 0) { throw 'Tectonic compilation failed.' }
    } else {
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
        if ($LASTEXITCODE -ne 0) { throw 'First XeLaTeX pass failed.' }
        & bibtex template
        if ($LASTEXITCODE -ne 0) { throw 'BibTeX failed.' }
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
        if ($LASTEXITCODE -ne 0) { throw 'Second XeLaTeX pass failed.' }
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
        if ($LASTEXITCODE -ne 0) { throw 'Third XeLaTeX pass failed.' }
    }
    if (Test-Path template.blg) {
        if (Select-String -Quiet -Path template.blg -Pattern 'error message|Warning--') {
            throw 'Check the bibliography in template.blg.'
        }
    }
} finally {
    Pop-Location
}
