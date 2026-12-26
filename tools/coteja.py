#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py desde las cintas contra la VRAM del juego ejecutado, punto a punto: la pantalla de carga y todas las escenas de
tools/escenas.py, menos cinta_sin_arreglar (ahi el juego se rompe a proposito).

Uso: coteja.py [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import pintor as P  # noqa: E402
from escenas import ESCENAS, Camara  # noqa: E402
from maquina import Maquina  # noqa: E402
from pantalla import a_imagen  # noqa: E402

SIN_COMPARAR = ("cinta_sin_arreglar",)


def portada(cara):
    """La pantalla de carga, cuando el cargador ya la ha pintado y empieza a leer lo siguiente."""
    m = Maquina()
    m.carga(cara, {"a": 0xC3E8, "b": 0x9000}[cara])
    a, b = (np.asarray(x.convert("RGB")) for x in (P.portada(), a_imagen(m.indices())))
    return int((a != b).any(axis=2).sum())


def escena(n):
    c = Camara()
    ESCENAS[n][0](c)
    return c.miradas, c.malas


def main():
    malas = 0
    for cara in "ab":
        d = portada(cara)
        malas += bool(d)
        print("%-26s     1 imagen, %d puntos distintos" % ("pantalla de carga, cara " + cara, d), flush=True)
    t = 0
    for n in sys.argv[1:] or [x for x in ESCENAS if x not in SIN_COMPARAR]:
        k, m = escena(n)
        t, malas = t + k, malas + m
        print("%-26s %5d imagenes, %d distintas" % (n, k, m), flush=True)
    print("%-26s %5d imagenes, %d distintas" % ("en total", t + 2, malas))
    sys.exit(1 if malas else 0)


if __name__ == "__main__":
    main()
