.PHONY: all main.pdf clean

all: main.pdf

main.pdf:
	latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=.build main.tex
	cp -p .build/main.pdf $@

clean:
	latexmk -C -bibtex -outdir=.build main.tex
