SOURCE_DATE_EPOCH ?= 1797984000
export SOURCE_DATE_EPOCH
export FORCE_SOURCE_DATE := 1
export TZ := UTC
.PHONY: all clean
all:
	latexmk -norc -pdf -bibtex -interaction=nonstopmode -halt-on-error -file-line-error -pdflatex='pdflatex -no-shell-escape %O %S' main.tex

clean:
	latexmk -norc -C main.tex
