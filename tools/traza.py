#!/usr/bin/env python3
"""Traza los listados. Los que comparten memoria mientras se juega (JUNTOS, en tools/modulos.py), juntos; los demas, sueltos.

Las semillas son las de src/<modulo>.entries y las zonas que se sabe que son datos, las de src/<modulo>.nocode. Sale
work/<modulo>.trace.json por listado.
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import JUNTOS, MODULOS, W, memoria  # noqa: E402
from z80trace import Tracer  # noqa: E402


def lee(n, ext):
    r = os.path.join(RAIZ, "src", n + ext)
    if not os.path.exists(r):
        return []
    with open(r, encoding="utf-8") as f:
        return [x for x in (ln.split("#")[0].split() for ln in f) if x]


def traza(raw, org, nombres, fuera=()):
    sem, saltos, nc = [], {}, list(fuera)
    for n in nombres:
        for p in lee(n, ".entries"):
            if p[0] == "!skip":
                saltos[int(p[1], 0)] = p[2]
            elif p[0] == "!tabla":                             # tabla de punteros a rutinas: datos, y cada destino es una semilla
                a, k = int(p[1], 0), int(p[2], 0)
                nc.append((a, a + 2 * k))
                sem += [raw[a - org + 2 * i] | raw[a - org + 2 * i + 1] << 8 for i in range(k)]
            else:
                sem.append(int(p[0], 0))
        nc += [(int(p[0], 0), int(p[1], 0)) for p in lee(n, ".nocode")]
    t = Tracer(raw, org, rst_follow=False, nocode=nc, saltos=saltos)
    t.trace(sem)
    return t


def corta(t, org, largo):
    """La parte de la traza que cae en un listado."""
    fin, bl = org + largo, []
    for k, a, b in t.blocks():
        a, b = max(a, org), min(b, fin)
        if a < b:
            bl.append([k, a, b])
    n = sum(b - a for k, a, b in bl if k == "c")
    ins = [a for a in t.starts if org <= a < fin]
    return {"report": {"code_bytes": n, "data_bytes": largo - n, "coverage": n / largo, "instructions": len(ins)},
            "entries": sorted(a for a in t.entries if org <= a < fin), "blind": [[hex(a), k] for a, k in t.blind if org <= a < fin],
            "params": [[a, b] for a, b in t.params if org <= a < fin], "blocks": bl}


def main():
    grupos = [[n] for n in MODULOS if not any(n in g for g in JUNTOS.values())] + list(JUNTOS.values())
    for g in grupos:
        if g in JUNTOS.values():
            m, fuera, a = memoria("b" if len(g) == 2 else "a"), [], 0
            for n in g:                                        # lo que no trae la cinta no se traza
                fuera.append((a, MODULOS[n][0]))
                a = MODULOS[n][0] + os.path.getsize(os.path.join(W, n + ".raw"))
            t = traza(bytes(m), 0, g, fuera + [(a, 65536)])
        else:
            with open(os.path.join(W, g[0] + ".raw"), "rb") as f:
                t = traza(f.read(), MODULOS[g[0]][0], g)
        if t.rechazados:
            raise SystemExit("semillas dentro de datos: " + " ".join(hex(a) for a in t.rechazados))
        for n in g:
            largo = os.path.getsize(os.path.join(W, n + ".raw"))
            d = corta(t, MODULOS[n][0], largo)
            with open(os.path.join(W, n + ".trace.json"), "w", encoding="utf-8") as f:
                json.dump(d, f, indent=1)
            r = d["report"]
            print("  %-12s %5d bytes de codigo de %5d, %4d instrucciones; saltos indirectos: %s"
                  % (n, r["code_bytes"], largo, r["instructions"], " ".join(a for a, _k in d["blind"]) or "ninguno"))


if __name__ == "__main__":
    main()
