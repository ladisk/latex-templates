# Predloga doktorskih del FS — september 2026

Slovenska predloga za doktorska dela na Fakulteti za strojništvo UL.
Vsebina in oblika sledita Wordovi predlogi doktorskih del FS v2
(Predloga_doktorskih_del_na_FS_september2026_v2.docx). Bibliografski slog in
postopek prevajanja sta enaka kot v predlogi [Zakljucno delo SLO](../Zakljucno%20delo%20SLO/README.md).

## Uporaba

1. V podatki.tex izpolnite podatke. Izberite obliko \predlozil
   (Predložil/Predložila) in vpišite doktorski program za NRRP.
2. Uredite zahvalo, oba izvlečka, ključne besede in seznama oznak.
3. Odločbo o potrjeni temi shranite v tema.pdf ob predloga.tex.
   Vključijo se vse strani.
4. Nadomestite vzorčno besedilo v datotekah poglavij in vire v References.bib.
5. Izpolnite načrt ravnanja z raziskovalnimi podatki (nrrp/nrrp.tex) in
   življenjepis (zivljenjepis/zivljenjepis.tex). Odstranite vzorčno prilogo
   ali jo nadomestite z lastnimi prilogami.
6. Prevedite z `bash build.sh` (macOS/Linux) ali `.\build.ps1` (PowerShell).
   Skripti uporabita Tectonic, če je nameščen, sicer izvedeta:

       xelatex -interaction=nonstopmode -halt-on-error predloga.tex
       bibtex predloga
       xelatex -interaction=nonstopmode -halt-on-error predloga.tex
       xelatex -interaction=nonstopmode -halt-on-error predloga.tex

Pisava besedila je prosto dostopna TeX Gyre Termes, zato namestitev pisave
Times New Roman ni potrebna. PDFLaTeX ni podprt.

## Posebnosti doktorske predloge

- Platnica in notranja naslovnica navajata »Doktorsko delo« in
  »Predložil(a) Fakulteti za strojništvo Univerze v Ljubljani za pridobitev
  znanstvenega naslova doktor znanosti«.
- Tekoča številka je oblike DR III/XX. Namesto podpisane teme se vstavi odločba
  o potrjeni temi doktorskega dela.
- Osnovno besedilo je 12 pt z enojnim razmikom vrstic, kot v Wordovi predlogi.
- Vsebinska poglavja: 1 Uvod (s podpoglavjem Struktura doktorskega dela),
  2 Pregled stanja razvoja, 3 Raziskovalne hipoteze / cilji (s podpoglavjem
  Publikacije), 4 Metodologija raziskav, 5 Rezultati, 6 Diskusija,
  7 Zaključki (s podpoglavjem Predlogi za nadaljnje delo).
- Za literaturo sledijo obvezni Načrt ravnanja z raziskovalnimi podatki (NRRP),
  neobvezne priloge in Življenjepis. Vsi so vključeni v kazalo in imajo
  obliko formalnih naslovov (18 pt s spodnjo črto).
- Strani so oštevilčene do vključno NRRP. Od priloge A naprej, tudi v
  življenjepisu, številke strani niso izpisane (kot v Wordu); kazalo kljub temu
  navaja pravilne strani.
- Na koncu je prazen vezni list z dvema povsem praznima stranema.
- Priloga A vsebuje navodila za uporabo predloge v LaTeXu namesto Wordovih
  navodil za sloge.
