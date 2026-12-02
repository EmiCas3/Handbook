# =============================================================
# Handbook de principiantes: markdown -> LaTeX -> PDF
# Uso (desde esta carpeta):  make        -> handbook-principiantes.pdf
#                            make test   -> prueba todos los ejemplos
#                            make clean
# =============================================================

.RECIPEPREFIX := >

MAIN  = main
OUT   = .build
PDF   = handbook-principiantes.pdf
FLAGS = -interaction=nonstopmode -output-directory=$(OUT)

PANDOC_FLAGS = \
  --from=markdown+raw_tex+tex_math_dollars+fenced_code_blocks+lists_without_preceding_blankline \
  --to=latex \
  --lua-filter=filtro.lua \
  --lua-filter=../scripts/handbook.lua

.PHONY: all test clean

all:
> @rm -rf _tex _pandoc_cache .inputs.tex
> @mkdir -p _tex $(OUT)
> @: > .inputs.tex
> @for f in $$(ls [0-9]*.md | sort); do \
      echo "Pandoc: $$f"; \
      pandoc $(PANDOC_FLAGS) "$$f" -o "_tex/$${f%.md}.tex"; \
      printf '%s\n' "\\input{_tex/$${f%.md}.tex}" '\nuevoTema' >> .inputs.tex; \
    done
> @echo "Compilando..."
> @pdflatex $(FLAGS) $(MAIN).tex > /dev/null || true
> @pdflatex $(FLAGS) $(MAIN).tex > /dev/null || true
> @cp $(OUT)/$(MAIN).pdf $(PDF)
> @if grep -q '^!' $(OUT)/$(MAIN).log; then \
      echo "OJO: LaTeX reporto errores (ver $(OUT)/$(MAIN).log):"; \
      grep -A2 '^!' $(OUT)/$(MAIN).log | head -20; \
    else echo "Listo -> $(PDF)"; fi

test:
> @python3 probar_ejemplos.py

clean:
> @rm -rf $(OUT) _tex _pandoc_cache .inputs.tex
