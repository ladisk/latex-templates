param()
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (Get-Command tectonic -ErrorAction SilentlyContinue) {
        & tectonic --keep-logs --keep-intermediates --synctex predloga.tex
        if ($LASTEXITCODE -ne 0) { throw 'Prevod Tectonic ni uspel.' }
    } else {
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
        if ($LASTEXITCODE -ne 0) { throw 'Prvi prevod XeLaTeX ni uspel.' }
        & bibtex predloga
        if ($LASTEXITCODE -ne 0) { throw 'BibTeX ni uspel.' }
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
        if ($LASTEXITCODE -ne 0) { throw 'Drugi prevod XeLaTeX ni uspel.' }
        & xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
        if ($LASTEXITCODE -ne 0) { throw 'Tretji prevod XeLaTeX ni uspel.' }
    }
    if (Test-Path predloga.blg) {
        if (Select-String -Quiet -Path predloga.blg -Pattern 'error message|Warning--') {
            throw 'Preverite bibliografijo v predloga.blg.'
        }
    }
} finally {
    Pop-Location
}
