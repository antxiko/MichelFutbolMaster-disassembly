#!/usr/bin/env python3
"""Las dos cintas, en los dos sentidos.

  prepara         de los bloques sacados por tsx_parse.py (work/cinta_a, work/cinta_b) a los binarios que se desensamblan
                  (work/<modulo>.raw), segun tools/modulos.py
  monta CARPETA   de lo ensamblado (CARPETA/<modulo>.bin) y los cargadores (src/cargador_X.bas) a las dos cintas enteras; compara
                  su sha256 con el de las originales. src/cinta_X.json guarda los metadatos del volcado (velocidades y pausas)
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import BASIC, FICHEROS, MODULOS, SHA  # noqa: E402

W = os.path.join(RAIZ, "work")


def lee(ruta):
    with open(ruta, "rb") as f:
        return f.read()


def prepara():
    for m, (_org, trozos) in MODULOS.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            for cara, blq, a, b in trozos:
                f.write(lee(os.path.join(W, "cinta_" + cara, "block%02d.raw" % blq))[6:][a:b])


def bloques(cara, carpeta):
    out = [bytes([0xEA] * 10) + BASIC[cara]]
    bas = lee(os.path.join(RAIZ, "src", "cargador_%s.bas" % cara))
    out.append(bas + bytes([0x1A] * (256 - len(bas))))        # un fichero ASCII va en bloques de 256, con 0x1A detras
    for nombre, ini, fin, exe, mods in FICHEROS[cara]:
        cont = b"".join(lee(os.path.join(carpeta, m + ".bin"))[a:b] for m, a, b in mods)
        assert len(cont) == fin - ini + 1, nombre
        out += [bytes([0xD0] * 10) + nombre.encode(), struct.pack("<HHH", ini, fin, exe) + cont]
    return out


def monta(cara, carpeta):
    man = json.loads(lee(os.path.join(RAIZ, "src", "cinta_%s.json" % cara)))
    datos = iter(bloques(cara, carpeta))
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(datos)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for cara in "ab":
        t = monta(cara, sys.argv[2])
        h = hashlib.sha256(t).hexdigest()
        mal += h != SHA[cara]
        print("  cinta %s: %d bytes  %s  %s" % (cara, len(t), h, "IDENTICA a la original" if h == SHA[cara] else "DISTINTA"))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
