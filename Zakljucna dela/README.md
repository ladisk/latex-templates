# Predloga zaključnih del na FS – september 2026

Slovenska predloga za zaključne naloge UN I. stopnje RRP, diplomska dela VS I. stopnje PAP in magistrska dela II. stopnje. Privzeto je izbrana zaključna naloga UN.

Vsebina vzorčnega PDF-ja je usklajena s potrjeno Wordovo predlogo `Predloga-zakljucnih-del-na-FS-september2026_v2.docx`. Navodila, ki v Wordu opisujejo delo s slogi, meniji in polji, so v LaTeX predlogi nadomeščena z ustreznimi navodili za LaTeX.

## Uporaba

1. V `podatki.tex` izpolnite podatke in izberite natanko eno definicijo `\tipDela`. Za prazno polje somentorja uporabite `\newcommand{\somentor}{}`.
2. Uredite zahvalo, izvlečka, ključne besede in seznama simbolov ter okrajšav. Za izpust zahvale uporabite `\zahvalafalse`.
3. Podpisano temo shranite kot `tema.pdf` ob glavno datoteko. Vključene bodo vse strani. Če datoteke ni, se prikaže enaka nadomestna stran kot v Wordu.
4. Zamenjajte vzorčno vsebino poglavij in vire v `References.bib`. Vzorčna priloga A vsebuje navodila za delo s to LaTeX predlogo.
5. Vzorčno prilogo odstranite ali nadomestite z lastnimi prilogami.
6. Prevedite dokument in vedno preglejte nastali `predloga.pdf`.

## Prevajanje

Uporabite Tectonic ali sodobni XeLaTeX s programom BibTeX. PDFLaTeX ni podprt. Pisava besedila je prosto dostopna **TeX Gyre Termes**, matematika uporablja standardne pisave LaTeX. Microsoftova pisava Times New Roman ni potrebna. Pri običajni distribuciji TeX morajo biti nameščeni paketi in pisave TeX Gyre ter Latin Modern.

Preverjeni postopek s Tectonicom:

```sh
tectonic --keep-logs --keep-intermediates --synctex predloga.tex
```

Tectonic sam izvede BibTeX in potrebne ponovitve prevoda. Ob prvem prevodu lahko prenese manjkajoče pakete in pisave. V macOS/Linux lahko uporabite `bash build.sh`; v PowerShellu `./build.ps1`. Skripti uporabita Tectonic, če je nameščen, sicer XeLaTeX in BibTeX.

Ročni postopek z XeLaTeXom:

```sh
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
bibtex predloga
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error predloga.tex
```

V urejevalniku nastavite `predloga.tex` kot glavni dokument in XeLaTeX kot prevajalnik. LuaLaTeX ni bil posebej preverjen. Za končno oddajo preverite še zahteve fakultete glede formata PDF; skladnost s PDF/A s to predlogo ni deklarirana.

## Oblikovanje in sklici

- Dvostranski A4, notranji/zunanji rob 30/25 mm, zgornji/spodnji rob 30/25 mm. Glavna poglavja se začnejo na lihih straneh.
- Besedilo in vsi vnosi kazala imajo fizično velikost 12 pt. Prva raven kazala je krepka, vključno z obema seznamoma, literaturo in prilogo; nižje ravni so navadne.
- Četrta raven (`\subsubsection`) je neoštevilčena in se ne vpisuje v kazalo. V prilogah uporabljajte podnaslove z zvezdico, npr. `\section*{Naslov}`.
- Formalne strani se štejejo z rimskimi številkami od notranje naslovnice. Vsebinsko številčenje se začne z 1 in se nadaljuje skozi literaturo. Priloge nadaljujejo notranji števec, zato lahko kazalo pokaže njihov začetek, vendar na straneh prilog ni natisnjenih številk ali glav. Zaključni dve strani sta povsem prazni.
- Prilogo začnete z `\priloga{Naslov}`. Po potrebi uporabite krajši naslov za kazalo: `\priloga[Kratki naslov]{Daljši naslov}`.
- Uporabljajte prave sklice: `\label{...}`, `\ref{...}`, za enačbe `\eqref{...}`, za vire `\cite{...}`. Slike, preglednice in enačbe se številčijo po poglavjih.
- Slike in preglednice so plavajoči elementi (`[htbp]`); LaTeX jih postavi sam, zato ročni prelomi strani niso potrebni. Več povezanih delov slike združite z okoljem `subfigure` (primer je slika 2.3).

## Bibliografija

`FS2026.bst` uporablja vrstni red prvega citiranja, številčne sklice, DOI in spletne naslove z datumom ogleda (`urldate`). Privzeto navaja največ dva avtorja ali urednika in nato *et al.*. Vnesete lahko tudi `and others`. V `References.bib` zato navedite vse avtorje.

Zapis ustanove pri ISO 690 je v Wordovem glavnem seznamu in prilogi zapisan z različnima angleškima pravopisnima različicama; oba izvirna zapisa sta ohranjena.

## Preverjanje posodobitve, 4. december 2026

Besedilo, številčenje naslovov, podatki preglednic, napisi slik in sklici so usklajeni s potrjeno Wordovo predlogo v2. Oblika (robovi, pisave, razmiki, kazalo, glave) sledi Wordu, razporeditev po straneh pa ne v celoti: slike in preglednice so plavajoče, vzorčni vir s tremi avtorji je zapisan s skrajšanjem *et al.* v skladu s pravilom, priloga A pa namesto navodil za Word vsebuje navodila za LaTeX.

Končni prevod je bil opravljen z XeLaTeXom in BibTeXom (`build.sh`), brez napak BibTeX, nedefiniranih sklicev, manjkajočih znakov in presežnih vrstic. Število strani je lastnost tega vzorca; po vnosu lastne vsebine ali podpisane teme se spremeni.
