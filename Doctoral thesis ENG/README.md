# Doctoral Thesis Template at FS — September 2026

LaTeX version of the Word document `Template-for-Doctoral-Theses-at-FS-september2026-v2.docx`. The commands and formatting follow the English bachelor's/master's template in `Final thesis ENG`; the layout follows the Slovenian doctoral template in `Doktorsko delo SLO`.

## Edit the template

1. Enter the title, author, supervisor, co-supervisor, defence details and doctoral programme in `thesisData.tex`. Leave `\cosupervisor` empty if there is no co-supervisor.
2. Replace the acknowledgements, the English Abstract and Slovenian Izvleček, the keywords and both lists. The English Abstract comes first.
3. Save the University of Ljubljana's decision approving the doctoral thesis topic as `topic.pdf` alongside `template.tex`. All pages of that PDF will be included. If it is absent, a placeholder page is printed.
4. Replace the sample chapter text, tables, figures and reference database with your own content. Appendix A contains the instructions for working with this LaTeX template and is optional.
5. Complete `slovenian/introduction.tex`, `slovenian/extendedSummary.tex` (5–10 pages) and `slovenian/conclusions.tex`, the Data Management Plan in `dmp/dmp.tex` and the Curriculum Vitae in `cv/cv.tex`. The DMP prints the author, the doctoral programme and the thesis title from `thesisData.tex` automatically.
6. Compile the document and review the resulting `template.pdf`.

## Compile

```sh
tectonic --keep-logs --keep-intermediates --synctex template.tex
```

Tectonic runs BibTeX and the required repeat passes automatically. Alternatively, run `bash build.sh` on macOS/Linux or `./build.ps1` in PowerShell. These scripts select Tectonic if available, otherwise XeLaTeX and BibTeX:

```sh
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
bibtex template
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
```

Select `template.tex` as the root document in the editor. PDFLaTeX is not supported. The text font is the freely available **TeX Gyre Termes**, with standard LaTeX mathematics; Microsoft Times New Roman is not required.

## Doctoral specifics

- The serial number has the form `DR III/XX`. Body text is 12 pt with single line spacing, as in the Word template for doctoral theses.
- Chapters: Introduction, State of the Art, Research Hypotheses / Objectives (with an optional list of publications), Research Methodology, Results, Discussion, Conclusions (with Suggestions for Future Work), References.
- After the references follow the Slovenian Uvod, Razširjeni povzetek and Zaključki, the mandatory Data Management Plan (DMP), the optional Appendix A and the Curriculum Vitae.
- Pages are numbered up to and including the DMP. From Appendix A onwards, including the CV, page numbers are not printed; internal counting and contents references continue correctly.
- Two completely blank pages (the binding sheet) are inserted after the cover and at the end of the document.

## Formatting and cross-references

- British English; the Slovenian abstract and Slovenian parts retain Slovenian language settings.
- Begin an appendix with `\appendixchapter{Title}`; an optional short title for the contents may be given as `\appendixchapter[Short title]{Full title}`.
- Use `\label{...}` and `\ref{...}`, `\eqref{...}` for equations and `\cite{...}` for references. Figures, tables and equations are numbered by chapter.
- Figures and tables are floats (`[htbp]`); LaTeX places them automatically, so no manual page breaks are needed. Combine related parts of a figure with the `subfigure` environment (see Figure 2.3).

## References

`FS2026-en.bst` uses citation order, English descriptors, DOI links, and URLs with access dates (`urldate`). More than two authors/editors are abbreviated to two names and *et al.* List all authors in `References.bib`; `and others` is also supported.

## Validation — 8 December 2026

The text, heading numbering and page numbers in the table of contents follow the Word template v2. Figures and tables are floats, the three-author sample reference is abbreviated with *et al.* according to the rule, and Appendix A contains LaTeX instructions instead of the Word instructions. The template compiles with XeLaTeX and BibTeX (`build.sh`) without errors, undefined references or overfull lines (60 pages).
