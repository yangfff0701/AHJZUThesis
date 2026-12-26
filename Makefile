# Makefile for AHJZUThesis

THESIS = main
LATEXMK_OPT = -file-line-error -halt-on-error -interaction=nonstopmode

.PHONY: all clean cleanall wordcount

all:
	latexmk $(LATEXMK_OPT) $(THESIS)

clean:
	latexmk -c $(THESIS)

cleanall:
	latexmk -C $(THESIS)

wordcount:
	texcount $(THESIS).tex -inc -chinese
