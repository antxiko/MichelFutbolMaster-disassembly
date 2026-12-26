#!/usr/bin/env python3
"""Compara estas cintas con las otras copias del juego que haya en una carpeta (.cas, .tsx y .dsk), fichero a fichero y byte a byte. Solo lee.

Uso: ediciones.py <carpeta>
"""
import os
import re
import struct
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import BINES, RAIZ  # noqa: E402

AQUI = os.path.join(RAIZ, "tools")
CAS = bytes.fromhex("1FA6DEBACC137D74")
MIOS = {(c, n): struct.pack("<HHH", *x[:3]) + x[3] for c in "ab" for n, x in BINES[c].items()}


def de_disco(d):
    """Los ficheros de un disquete FAT12: {nombre: contenido}."""
    bps, spc, res, nf, nd = struct.unpack("<HBHBH", d[11:19])
    spf = struct.unpack("<H", d[22:24])[0]
    fat, raiz = d[res * bps:(res + spf) * bps], (res + nf * spf) * bps
    datos, r = raiz + nd * 32, {}
    for i in range(nd):
        e = d[raiz + 32 * i:raiz + 32 * i + 32]
        if len(e) < 32 or e[0] in (0, 0xE5) or e[11] & 8:
            continue
        c, s = struct.unpack("<HI", e[26:32])
        o = b""
        while 2 <= c < 0xFF0 and len(o) < s:
            o += d[datos + (c - 2) * spc * bps:datos + (c - 1) * spc * bps]
            c = (fat[c * 3 // 2] | fat[c * 3 // 2 + 1] << 8) >> (4 if c & 1 else 0) & 0xFFF
        r[(e[:8].strip() + b"." + e[8:11].strip()).decode("latin1")] = o[:s]
    return r


def bloques(ruta):
    with open(ruta, "rb") as f:
        d = f.read()
    if ruta.lower().endswith(".cas"):
        p = [m.start() for m in re.finditer(re.escape(CAS), d)] + [len(d)]
        return [d[x + 8:y] for x, y in zip(p, p[1:])]
    with tempfile.TemporaryDirectory(dir=os.path.join(RAIZ, "work")) as t:
        subprocess.run([sys.executable, os.path.join(AQUI, "tsx_parse.py"), ruta, t], check=True, stdout=subprocess.DEVNULL)
        b = []
        for x in sorted((x for x in os.listdir(t) if x.startswith("block")), key=lambda x: int(re.sub(r"\D", "", x))):
            with open(os.path.join(t, x), "rb") as f:
                b.append(f.read())
        return b


def ficheros(ruta):
    """(cargadores en BASIC, [(nombre, datos con su cabecera de 6 bytes)]) de una cinta o de un disquete."""
    if ruta.lower().endswith(".dsk"):
        with open(ruta, "rb") as f:
            d = f.read()
        try:
            return [], [(n, x[1:]) for n, x in de_disco(d).items() if x[:1] == b"\xfe"]
        except (struct.error, IndexError):
            return [], []
    b, bas = bloques(ruta), []
    for i in range(len(b) - 1):
        if b[i][:10] == b"\xEA" * 10:
            bas.append(b[i + 1].split(b"\x1a")[0].decode("latin1").replace("\r\n", " / ").strip(" /"))
    return bas, [(b[i][10:16].decode("latin1").strip(), b[i + 1]) for i in range(len(b) - 1) if b[i][:10] == b"\xd0" * 10]


def tramos(dif, junta=3):
    t = []
    for a in dif:
        if t and a - t[-1][1] <= junta:
            t[-1][1] = a
        else:
            t.append([a, a])
    return t


def parecido(x):
    """El fichero nuestro que se carga en el mismo sitio y mas se le parece: ((cara, nombre), [direcciones distintas], sobra o falta al final)"""
    m = None
    for k, y in MIOS.items():
        if y[:2] == x[:2] and abs(len(x) - len(y)) < 100:
            d = [y[0] + 256 * y[1] + i - 6 for i in range(6, min(len(x), len(y))) if x[i] != y[i]]
            if len(d) < 1000 and (m is None or len(d) < len(m[1])):
                m = k, d, (x[2] | x[3] << 8) - (y[2] | y[3] << 8)
    return m


def main():
    for raiz, _c, fs in os.walk(sys.argv[1]):
        for n in sorted(fs):
            if not re.search(r"futbol master|mega calcio|tenis, michel|tennis, michel|profesional de tenis, michel", n.lower()) or n.lower()[-4:] not in (".cas", ".tsx", ".dsk"):
                continue
            bas, fich = ficheros(os.path.join(raiz, n))
            print("== " + n)
            for b in bas:
                if "BLOAD" in b.upper():
                    print("   cargador: " + b[:200])
            for alli, x in fich:
                p = parecido(x)
                if not p:
                    print("   %-13s no es de estos: %04X-%04X" % (alli or "(sin nombre)", *struct.unpack("<HH", x[:4])))
                    continue
                (c, mio), d, cola = p
                t = tramos(d)
                print("   %-13s %s de la cara %s: %s%s" % (alli or "(sin nombre)", mio, c.upper(), "igual" if not d else "%d bytes distintos en %d sitios: %s" % (
                    len(d), len(t), " ".join("%04X" % a if a == b else "%04X-%04X" % (a, b) for a, b in t[:12]) + (" ..." if len(t) > 12 else "")),
                    "" if not cola else "; acaba %d bytes %s" % (abs(cola), "despues" if cola > 0 else "antes")))
                if len(t) > 5:
                    o = struct.unpack("<H", x[:2])[0]
                    vistos = []
                    for a, b in t:
                        s = "".join(chr(v) if 32 <= v < 123 else "~" for v in x[a - o - 6 + 6 - 12 + 0:b - o + 6 + 8])
                        vistos += [w.strip() for w in s.split("~") if len(w.strip()) > 3]
                    print("      textos: " + " | ".join(dict.fromkeys(vistos)))


if __name__ == "__main__":
    main()
