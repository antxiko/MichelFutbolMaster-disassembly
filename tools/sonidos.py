#!/usr/bin/env python3
"""Los sonidos de las dos caras, en MP3: el juego ejecuta su rutina de efectos (0xC82D en el partido, 0xC12E en las pruebas) con lo que le pasan los
sitios que la llaman, y lo que escribe en el PSG, con la hora de cada escritura, se pasa por un AY-3-8910.

No hay musica: en las dos caras solo escriben en el PSG esa rutina de efectos y el chasquido de teclear.

Uso: sonidos.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from maquina import CUADRO, HZ  # noqa: E402
from partida import Partido, Skills  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402

FINO = 8                                               # trozos por cuadro
# nombre: (cuadros de mas por paso, datos), como los pide el juego
PARTIDO = {"toque": (1, 0x4649), "control": (0, 0x4649), "entrada": (1, 0x46B5), "saque_portero": (0, 0x46CC), "silbato": (0, 0x46DB), "gol_partido": (3, 0x4658),
           "menu": (0, 0x4708), "tecla_repetida": (2, 0x4649)}
PRUEBAS = {"toque_control": (0, 0x95C8), "tecla_elegida": (0, 0x95D5), "apuntar": (0, 0x95FF), "vidas": (1, 0x95FF), "manos_del_portero": (0, 0x9604),
           "tiro_penalti": (0, 0x9613), "silbato_pruebas": (0, 0x9661), "golpe_pruebas": (0, 0x968E), "superada": (1, 0x969D)}


def cuadros(ev, t0, t1):
    n = (t1 - t0) * FINO // CUADRO + 1
    r = [[] for _ in range(n)]
    for t, reg, v in ev:
        r[min(n - 1, max(0, (t - t0) * FINO // CUADRO))].append((reg, v))
    return r


def onda(ev, t0, t1, minimo=0.35):
    """El sonido entre dos ciclos y silencio detras."""
    w = sintetiza(cuadros(ev, t0, t1), hz=HZ / CUADRO * FINO, psg0={8: 0, 9: 0, 10: 0})
    return np.concatenate([w, np.zeros(max(int(minimo * MUESTREO) - len(w), MUESTREO // 10), np.int16)])


def efecto(g, dura, datos):
    a = g.cara == "a"
    p, lanza, canales = (0xE204, 0xC82D, (0xC8DE, 0xC8E7, 0xC8F0)) if a else (0xC9D2, 0xC12E, (0xC1DF, 0xC1E8, 0xC1F1))
    for c in canales:
        g.mem[c] = 0
    g.cuadros(2)
    g.z.iff = 0
    g.mem[p], g.mem[p + 1], g.mem[p + 2], g.mem[p + 3] = dura, 0, datos & 255, datos >> 8
    g.llama(lanza)
    g.z.iff = 1
    g.sonido()
    t0 = g.ciclos
    for _ in range(400):
        g.cuadros(1)
        if not any(g.mem[c] for c in canales):
            break
    g.cuadros(1)
    return g.sonido(), t0, g.ciclos


def todos():
    g, r = Partido(), {}
    for n, (d, x) in PARTIDO.items():
        r[n] = efecto(g, d, x)
    g.sonido()
    t0 = g.ciclos
    g.llama(0xC7B4)
    r["chasquido"] = g.sonido(), t0, g.ciclos
    g = Skills()
    for n, (d, x) in PRUEBAS.items():
        r[n] = efecto(g, d, x)
    # la fuerza que sube: el juego cambia el tono (0x95FD) en cada paso, de 80 a 48
    ev, t0 = [], None
    for f in range(33):
        g.mem[0x95FD] = 0x50 - f
        e, a, b = efecto(g, 0, 0x95FC)
        t0 = a if t0 is None else t0
        ev += e
    r["fuerza_subiendo"] = ev, t0, b
    return r


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, (ev, t0, t1) in todos().items():
        w = onda(ev, t0, t1)
        assert np.abs(w).max() > 1000, n + " no suena"
        r = os.path.join(d, n + ".mp3")
        a_mp3(w, r)
        assert os.path.getsize(r) > 1000, n
        print("%-20s %5d escrituras %6.2f s (con silencio, %.2f), %d bytes" % (n, len(ev), (t1 - t0) / HZ, len(w) / MUESTREO, os.path.getsize(r)), flush=True)
