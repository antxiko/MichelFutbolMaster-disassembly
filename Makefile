# Michel Futbol Master + Super Skills (Dinamic, 1989, MSX, cinta de dos caras) - desensamblado
#
# La cara A es el partido (BASIC, scr, mich1 y mich2) y la B, las cinco pruebas (BASIC, scr, slots, skil0, skil1 y skill2).
# tools/modulos.py dice que trozo de la cinta es cada listado y donde se ejecuta.
#
# Las cintas no se distribuyen: hacen falta en la raiz, michel_a.tsx y michel_b.tsx.

TSX_A = michel_a.tsx
TSX_B = michel_b.tsx
SHA_A = 100738d720a5ca729b2850a744357925b95c9de7c02920949bf3f32f68b3ec9c
SHA_B = 31bdbd5dcf1c34c7f2691157299f6693ae2defc3f03cb4cf55540e374048d306
SRC   = src
WORK  = work
W     = $(WORK)
SYMS  = $(W)/msx.sym
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= $(W)/web
export MSX_BIOS WORK W

MODS = portada arranque partido sobra ranuras traslado_0 traslado_1 pruebas programa traslado_2
ORG_portada     = 0x9E98
ORG_arranque    = 0xC3E8
ORG_partido     = 0x4000
ORG_sobra       = 0xD804
ORG_ranuras     = 0x9000
ORG_traslado_0  = 0xC800
ORG_traslado_1  = 0x8FD0
ORG_pruebas     = 0x4000
ORG_programa    = 0x8800
ORG_traslado_2  = 0xDB47
TIT_portada     = MICHEL FUTBOL MASTER - MSX (Dinamic) - la pantalla de carga (igual en las dos caras)
TIT_arranque    = MICHEL FUTBOL MASTER - MSX (Dinamic) - busca RAM en la pagina 1 y muda alli la primera mitad (cara A)
TIT_partido     = MICHEL FUTBOL MASTER - MSX (Dinamic) - el partido: datos, menus, campeonato y juego (cara A)
TIT_sobra       = MICHEL FUTBOL MASTER - MSX (Dinamic) - el byte que sobra (cara A)
TIT_ranuras     = MICHEL FUTBOL MASTER - MSX (Dinamic) - buscar la RAM (cara B)
TIT_traslado_0  = MICHEL FUTBOL MASTER - MSX (Dinamic) - muda skil0 a la pagina 1 (cara B)
TIT_traslado_1  = MICHEL FUTBOL MASTER - MSX (Dinamic) - muda skil1 debajo de la BIOS (cara B)
TIT_pruebas     = MICHEL FUTBOL MASTER - MSX (Dinamic) - las cinco pruebas de habilidad (cara B)
TIT_programa    = MICHEL FUTBOL MASTER - MSX (Dinamic) - dibujos, biblioteca y dibujante de las pruebas (cara B)
TIT_traslado_2  = MICHEL FUTBOL MASTER - MSX (Dinamic) - devuelve skil1 a su sitio y arranca (cara B)

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja ediciones

all: listado verify sanity

$(TSX_A) $(TSX_B):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Michel Futbol Master (Dinamic, 1989) para MSX, una cara por fichero."
	@echo "     sha256 cara A: $(SHA_A)"
	@echo "     sha256 cara B: $(SHA_B)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX_A) $(TSX_B) tools/tsx_parse.py tools/monta_cintas.py tools/modulos.py
	@echo "$(SHA_A)  $(TSX_A)" | shasum -a 256 -c -
	@echo "$(SHA_B)  $(TSX_B)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX_A) $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py $(TSX_B) $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

# pruebas y programa comparten la memoria: se trazan juntos.
trace: $(W)/.traza
$(W)/.traza: $(W)/.cinta $(wildcard $(SRC)/*.entries) $(wildcard $(SRC)/*.nocode) tools/z80trace.py tools/traza.py
	$(PY) tools/traza.py
	@touch $@

# Las notas de cada listado, de lo escrito a mano (src/*.mano).
$(W)/.notas: $(W)/.traza $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt) tools/anota.py tools/condiciones.py tools/compilado.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.asm: $(W)/.notas tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYMS) $@ "$(TIT_$*)"

listado: $(MODS:%=$(SRC)/%.asm)

# Los listados dan los ficheros, y con ellos se montan las dos cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG), gcc y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego: listado
	$(PYIMG) -m unittest tests.test_juego -v

imagenes: cinta
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif: cinta
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: cinta
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja: cinta
	$(PYIMG) tools/coteja.py

# Las otras ediciones, si se tienen: OTRAS es la carpeta donde estan.
OTRAS ?= otras
ediciones: cinta
	$(PYIMG) tools/ediciones.py "$(OTRAS)"

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
