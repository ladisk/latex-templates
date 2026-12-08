# Bachelor's and Master's Thesis Template at FS — September 2026

English version of the Slovenian LaTeX template in `Zakljucno delo SLO` and of the Word document `Predloga-zakljucnih-del-na-FS-september2026_v2.docx`. Terminology follows the previous English template (formerly in `_depreciated`, available in the repository history).

## Edit the template

1. Enter the title, author, supervisor, defence details and thesis type in `thesisData.tex`. Select exactly one `\thesisType` definition. Leave `\cosupervisor` empty if there is no co-supervisor.
2. Replace the acknowledgements, the English Abstract and Slovenian Izvleček, the keywords and both lists. The English Abstract comes first. The abstract length is 150–300 words, at most half a page, as in the final bachelor's/master's source.
3. Save the signed thesis topic as `topic.pdf` alongside `template.tex`. All pages of that PDF will be included. If it is absent, a placeholder page is printed.
4. Replace the sample chapter text, tables, figures, reference database and optional appendix with your own content. Appendix A contains the instructions for working with this LaTeX template.
5. Complete `slovenian/introduction.tex`, `slovenian/extendedSummary.tex` and `slovenian/conclusions.tex`. These correspond to the Slovenian parts provided by the existing English reference template. They follow the references, precede the appendix and are included in the contents. Their current texts are placeholders, not actual translations of a student's thesis.
6. Compile the document and review the resulting `template.pdf`.

## Compile

The checked procedure uses Tectonic 0.17.0:

```sh
tectonic --keep-logs --keep-intermediates --synctex template.tex
```

Tectonic runs BibTeX and the required repeat passes automatically. The first compilation may download packages and fonts. Alternatively, run `bash build.sh` on macOS/Linux or `./build.ps1` in PowerShell. These scripts select Tectonic if available, otherwise XeLaTeX and BibTeX.

With a current TeX distribution, use:

```sh
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
bibtex template
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error template.tex
```

Select `template.tex` as the root document in the editor. PDFLaTeX is not supported. The text font is the freely available **TeX Gyre Termes**, with standard LaTeX mathematics; Microsoft Times New Roman is not required. A conventional TeX installation needs the TeX Gyre and Latin Modern fonts. LuaLaTeX has not been separately tested. PDF/A compliance is not declared.

## Formatting and cross-references

- British English; the Slovenian abstract and Slovenian section headings retain Slovenian language settings.
- Two-sided A4, mirrored inner/outer margins of 30/25 mm and top/bottom margins of 30/25 mm. Main chapters start on odd pages.
- Body text and all contents entries are 12 pt. First-level contents entries are bold, including both lists, references, the appendix and the Slovenian parts. Lower levels are regular.
- The fourth heading level, `\subsubsection`, is unnumbered and excluded from the contents. Use starred lower-level headings inside appendices.
- Roman front-matter numbering begins with the inner title page, with visible numbers from the acknowledgements or abstract. Arabic numbering begins at the Introduction and continues through the references and the Slovenian parts. Appendix pages have no printed page numbers or running headers, but remain part of the internal page count.
- Begin an appendix with `\appendixchapter{Title}`. An optional short title may be supplied for the contents: `\appendixchapter[Short title]{Full title}`.
- Use `\label{...}` and `\ref{...}`, `\eqref{...}` for equations and `\cite{...}` for references. Figures, tables and equations are numbered by chapter.
- The diagrams and labels are in English. Figures and tables are floats (`[htbp]`); LaTeX places them automatically, so no manual page breaks are needed. Combine related parts of a figure with the `subfigure` environment (see Figure 2.3, made from `figures/shots_a.png` and `shots_b.png`).

## References

`FS2026-en.bst` uses citation order, English descriptors, singular/plural editor labels, DOI links, and URLs with access dates (`urldate`). Original-language publication titles and names are retained. By default, more than two authors/editors are abbreviated to two names and *et al.*. List the authors in `References.bib`; `and others` is also supported.

The table values are illustrative examples, not research data.

## Validation — 8 December 2026

The text, heading numbering, table data, figure captions and cross-references follow the final Word template v2 (translated into English). The formatting (margins, fonts, spacing, contents, headers) follows Word, but the page layout does not match it exactly: figures and tables are floats, the three-author sample reference is abbreviated with *et al.* according to the rule, and Appendix A contains LaTeX instructions instead of the Word instructions. Cross-references in the text use `\ref`, `\eqref`, `\nameref` and `\chapterref`.

The template was compiled with XeLaTeX and BibTeX (`build.sh`) without BibTeX errors, undefined references, missing characters or overfull lines. The page count is a property of this sample and changes once your own content or the signed topic is added.
