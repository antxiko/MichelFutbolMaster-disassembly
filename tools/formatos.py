#!/usr/bin/env python3
"""Lo que traen las dos cintas, leido sin ejecutar nada: cada juego en su sitio (A y B), los textos, los equipos, los dibujos y el campo.

Uso: formatos.py        ensenia un resumen
"""
import os
import struct

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TSX = {c: os.path.join(RAIZ, "michel_%s.tsx" % c) for c in "ab"}


def _bloques(t):
    """Los bloques 0x4B (MSX) de una TSX; los demas se saltan."""
    i, out = 10, []
    while i < len(t):
        b, i = t[i], i + 1
        if b == 0x35:
            i += 20 + struct.unpack("<I", t[i + 16:i + 20])[0]
        elif b == 0x32:
            i += 2 + struct.unpack("<H", t[i:i + 2])[0]
        elif b == 0x12:
            i += 4
        elif b == 0x20:
            i += 2
        elif b == 0x4B:
            n = struct.unpack("<I", t[i:i + 4])[0]
            out.append(t[i + 16:i + 4 + n])
            i += 4 + n
        else:
            raise SystemExit("bloque %02X sin prever" % b)
    return out


def bines(cara):
    """{nombre: (carga, fin, arranque, datos)} de los BIN de una cara."""
    with open(TSX[cara], "rb") as f:
        bl = _bloques(f.read())
    r = {}
    for k in range(len(bl) - 1):
        if bl[k][:10] == b"\xD0" * 10:
            r[bl[k][10:16].decode().strip()] = struct.unpack("<HHH", bl[k + 1][:6]) + (bl[k + 1][6:],)
    return r


BINES = {c: bines(c) for c in "ab"}


def _memoria(cara):
    m, b = bytearray(65536), {n: x[3] for n, x in BINES[cara].items()}
    if cara == "a":
        m[0x4000:0x8000] = b["mich1"][:0x4000]
        m[0x83E8:0x83E8 + len(b["mich2"])] = b["mich2"]
        m[0x8000:0x83E8] = m[0xD41C:0xD804]                    # 0xBF0B
    else:
        m[0x4000:0x8000] = b["skil0"][:0x4000]
        m[0x8000:0x87D0] = b["skil1"][:0x7D0]
        m[0x8800:0x8800 + len(b["skill2"])] = b["skill2"]
    return m


class Dibujo:
    """Un dibujo de los que pinta 0xCC87: puntos y mascara, por linea."""

    def __init__(self, m, d):
        self.dir, self.alto, self.bytes = d, m[d], m[d + 1]
        self.ancho = self.bytes // 2
        p, b, k = d + 2, self.bytes, self.ancho
        self.puntos = [bytes(m[p + i * b:p + i * b + k]) for i in range(self.alto)]
        self.mascara = [bytes(m[p + i * b + k:p + i * b + b]) for i in range(self.alto)]


def palabra(m, a):
    return m[a] | m[a + 1] << 8


TABLAS = {"partido": ("a", 0x55E8, 0x5670, 68), "regates_jugador": ("b", 0x70E2, 0x710A, 15), "regates": ("b", 0x7998, 0x79AC, 9),
          "grande": ("b", 0x7C3E, 0x7CA4, 51), "michel": ("b", 0x9EA2, 0x9EE4, 33)}


def dibujo(tabla, n, m=None):
    c, t, d, cuantos = TABLAS[tabla]
    assert n < cuantos
    m = m or MEM[c]
    return Dibujo(m, d + palabra(m, t + 2 * n))


def _reves(f):
    return bytes(int("{:08b}".format(x)[::-1], 2) for x in reversed(f))


def lo_que_falta(m):
    """Los 48 bytes de 0x87D0-0x87FF que no trae la cinta: el final del dibujo 39 y el principio del 40, que son el 42 y el 37 vistos en
    un espejo. Los bytes de los dos que si estan en la cinta salen iguales (tests/test_listado.py)."""
    r = bytearray(65536)
    for malo, bueno in ((39, 42), (40, 37)):
        o, p = dibujo("grande", bueno, m), 0x7CA4 + palabra(m, 0x7C3E + 2 * malo)
        d = bytes([o.alto, o.bytes]) + b"".join(_reves(a) + _reves(b) for a, b in zip(o.puntos, o.mascara))
        r[p:p + len(d)] = d
    return bytes(r[0x87D0:0x8800])


MEM = {c: _memoria(c) for c in "ab"}
MEM["b"][0x87D0:0x8800] = lo_que_falta(MEM["b"])
A, B = MEM["a"], MEM["b"]
PORTADA = BINES["a"]["scr"][3]


def texto(m, d, n):
    return bytes(m[d:d + n]).decode("latin1").replace(";", "N~")


PAISES = [bytes(A[0xBC6B + 10 * i:0xBC75 + 10 * i]).decode().strip() for i in range(8)]
PLANTILLAS = [[bytes(A[0xB9FB + 78 * i + 13 * j:0xB9FB + 78 * i + 13 * j + 13]).decode().strip() for j in range(6)] for i in range(8)]
AVISOS = [bytes(A[0xBCBB + 13 * i:0xBCC8 + 13 * i]).decode().strip() for i in range(8)]
CONTROLES = [bytes(A[0xBD69 + 11 * i:0xBD74 + 11 * i]).decode().strip() for i in range(5)]
CALENDARIO = [[tuple(A[0xB993 + 8 * j + 2 * k:0xB995 + 8 * j + 2 * k]) for k in range(4)] for j in range(3)]
RECORDS = [(palabra(B, 0x4139 + 10 * i), bytes(B[0x413B + 10 * i:0x4143 + 10 * i]).decode()) for i in range(10)]
VALE = [list(B[0x44D1 + 5 * i:0x44D6 + 5 * i]) for i in range(3)]


def formacion(n):
    """El saque n (1 a 28): [(linea, columna) de los cinco del 1], [... del 2], a quien se maneja en cada equipo."""
    p = 0x4000 + 32 * (n - 1)
    j = [(palabra(A, p + 3 * i), A[p + 3 * i + 2]) for i in range(10)]
    return j[:5], j[5:], tuple(A[p + 30:p + 32])


def pantalla(n):
    """La lista de piezas de una pantalla (cual_pantalla: 0, 2, 4, 6, 8 o 10): [(pieza, linea, columna, veces, hacia abajo)]"""
    p, r = 0x4719 + palabra(A, 0x4BD7 + n), []
    while A[p] != 255:
        r.append((A[p], A[p + 1], A[p + 2], (A[p + 3] & 127) + 1, bool(A[p + 3] & 128)))
        p += 4
    return r


def main():
    for i, p in enumerate(PAISES):
        print("%-11s %s" % (p, ", ".join(PLANTILLAS[i])))
    print("jornadas:", " | ".join(", ".join("%s-%s" % (PAISES[a], PAISES[b]) for a, b in j) for j in CALENDARIO))
    print("records:", ", ".join("%s %d" % (n.strip("."), v) for v, n in RECORDS))
    print("lo que vale cada acierto:", VALE)


if __name__ == "__main__":
    main()
