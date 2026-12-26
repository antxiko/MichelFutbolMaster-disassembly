"""Los listados de las dos cintas: nombre -> (org, [(cara, bloque, desde, hasta), ...]).

Cara A, el partido: scr, mich1 y mich2. mich1 se carga en 0x83E8 y su cola busca RAM en la pagina 1 y muda alli los 16 KB de delante
(0x4000-0x7FFF); mich2 se carga encima y se queda, menos sus 1.000 ultimos bytes, que son los de 0x8000-0x83E7: alli esta el BASIC
mientras se carga, y el propio juego los pone en su sitio al arrancar (0xBF0B). Asi se lista: seguido, de 0x4000 a 0xD41B.
Cara B, las pruebas: scr, slots, skil0, skil1 y skill2. skil0 se muda a 0x4000-0x7FFF; skil1, a 0x0000, y de ahi, con skill2 ya cargado,
a 0x8000-0x87CF; skill2 no se mueve. Entre los dos ultimos quedan 48 bytes que no trae la cinta (0x87D0-0x87FF): por eso son dos listados.
desde y hasta son posiciones dentro del BIN, sin contar la cabecera de seis bytes.
"""
import json
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")

MODULOS = {
    "portada":     (0x9E98, [("a", 7, 0, None)]),
    "arranque":    (0xC3E8, [("a", 9, 0x4000, None)]),
    "partido":     (0x4000, [("a", 9, 0, 0x4000), ("a", 11, 0x5034, 0x541C), ("a", 11, 0, 0x5034)]),
    "sobra":       (0xD804, [("a", 11, 0x541C, None)]),
    "ranuras":     (0x9000, [("b", 9, 0, None)]),
    "traslado_0":  (0xC800, [("b", 11, 0x4000, None)]),
    "traslado_1":  (0x8FD0, [("b", 13, 0x7D0, None)]),
    "pruebas":     (0x4000, [("b", 11, 0, 0x4000), ("b", 13, 0, 0x7D0)]),
    "programa":    (0x8800, [("b", 15, 0, 0x5347)]),
    "traslado_2":  (0xDB47, [("b", 15, 0x5347, None)]),
}
CARA = {n: t[0][0] for n, (_o, t) in MODULOS.items()}
# los listados que comparten memoria mientras se juega: se trazan juntos
JUNTOS = {"a": ["partido"], "b": ["pruebas", "programa"]}
# de que otros listados puede tomar nombres cada uno
VECINOS = {n: () for n in MODULOS}
VECINOS.update({"pruebas": ("programa",), "programa": ("pruebas",), "traslado_2": ("programa",)})

# Los BIN de cada cara: nombre en la cinta, carga, fin, arranque y los trozos (listado, desde, hasta) que lo forman.
FICHEROS = {
    "a": [("scr   ", 0x9E98, 0xBAFF, 0x9E98, [("portada", 0, None)]),
          ("mich1 ", 0x83E8, 0xC4FC, 0xC3E8, [("partido", 0, 0x4000), ("arranque", 0, None)]),
          ("mich2 ", 0x83E8, 0xD804, 0xB79E, [("partido", 0x43E8, None), ("partido", 0x4000, 0x43E8), ("sobra", 0, None)])],
    "b": [("scr   ", 0x9E98, 0xBAFF, 0x9E98, [("portada", 0, None)]),
          ("slots ", 0x9000, 0x909F, 0x9000, [("ranuras", 0, None)]),
          ("skil0 ", 0x8800, 0xC81E, 0xC800, [("pruebas", 0, 0x4000), ("traslado_0", 0, None)]),
          ("skil1 ", 0x8800, 0x8FEF, 0x8FD1, [("pruebas", 0x4000, None), ("traslado_1", 0, None)]),
          ("skill2", 0x8800, 0xDB67, 0xDB47, [("programa", 0, None), ("traslado_2", 0, None)])]}
BASIC = {"a": b"MICHEL", "b": b"SKILLS"}
SHA = {"a": "100738d720a5ca729b2850a744357925b95c9de7c02920949bf3f32f68b3ec9c",
       "b": "31bdbd5dcf1c34c7f2691157299f6693ae2defc3f03cb4cf55540e374048d306"}


def raw(n):
    with open(os.path.join(W, n + ".raw"), "rb") as f:
        return f.read()


def memoria(cara):
    """64 KB con el juego de esa cara en su sitio, tal como sale de la cinta (lo demas, a cero)."""
    m = bytearray(65536)
    for n in JUNTOS[cara]:
        d, org = raw(n), MODULOS[n][0]
        m[org:org + len(d)] = d
    return m


def traza(n):
    with open(os.path.join(W, n + ".trace.json"), encoding="utf-8") as f:
        return json.load(f)
