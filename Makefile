PYTHON ?= python3
LATEXMK ?= latexmk

# Esclude i file di sistema così restano solo i tuoi appunti sorgente
SOURCES := $(filter-out main.tex preambolo.tex capitoli_list.tex,$(wildcard *.tex))

.PHONY: all sync clean distclean

all: main.pdf

sync: estrai_capitoli.py $(SOURCES)
	$(PYTHON) estrai_capitoli.py

main.pdf: sync main.tex preambolo.tex
	$(LATEXMK) -pdf -interaction=nonstopmode -file-line-error main.tex

clean:
	$(LATEXMK) -C main.tex

distclean: clean
	rm -rf capitoli capitoli_list.tex