# Upper bounds for the Erdős–Szekeres problem for convex octagons

Jiho Lee

## Build the paper

Run `make` from this directory. It runs latexmk with pdfLaTeX and BibTeX, resolves cross-references and the bibliography, and writes `main.pdf`. `make clean` removes the generated PDF and auxiliary files. The verified build has **114 pages**.

The build requires GNU Make, latexmk, pdfLaTeX, BibTeX, Latin Modern fonts, AMS packages, geometry, booktabs, enumitem, microtype, hyperref, TikZ/PGF, mathtools, adjustbox, ragged2e, fvextra, placeins, pdflscape and accsupp. On Debian or Ubuntu these are provided by `make latexmk lmodern texlive-latex-base texlive-latex-recommended texlive-latex-extra texlive-pictures texlive-fonts-recommended`. The bibliography uses amsplain.

The Makefile sets a fixed build epoch and disables shell escape. With the same TeX Live toolchain, a clean build reproduces the distributed PDF byte for byte.

The [SAT verification supplement](supplement/README.md) contains the checker receipts and the shared N66 formula and proof.
