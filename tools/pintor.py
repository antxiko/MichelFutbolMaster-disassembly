#!/usr/bin/env python3
"""Lo que hacen las rutinas de dibujar de los dos juegos, escrito aparte y leyendo solo la cinta (tools/formatos.py).

Lienzo es la pantalla (SCREEN 2, un color de tinta y otro de fondo por linea de ocho puntos); Bufer, el campo de 160 lineas que se compone
en la memoria antes de volcarlo. Los numeros son las direcciones de la rutina que hace lo mismo en cada cara.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402

LETRAS = {"a": 0xC874, "b": 0xC104}                    # de donde se cuenta la letra
COLORES = {"a": 0xC10E, "b": 0xBAAD}                   # de atributo del Spectrum a color
COL_CAMPO = {"a": 5, "b": 6}                           # en que columna va el campo


def bits(filas):
    return np.unpackbits(np.frombuffer(b"".join(filas), np.uint8).reshape(len(filas), -1), axis=1)


class Lienzo:
    def __init__(self, cara, m=None):
        self.cara, self.m = cara, m or F.MEM[cara]
        self.pat, self.col, self.enc = np.zeros((192, 32), np.uint8), np.full((192, 32), 0xF1, np.uint8), True

    def borra(self):                                   # 0xC313 y 0xBC74
        self.pat[:], self.col[:] = 0, 0xF1

    def puntos_a(self, y, x, filas):
        """Bytes desde la linea y, columna x en caracteres."""
        for i, f in enumerate(filas):
            if y + i < 192:
                k = min(len(f), 32 - x)
                self.pat[y + i, x:x + k] = np.frombuffer(f, np.uint8)[:k]

    def pieza(self, p1, d, alto, ancho):               # 0xC033 y 0xB9E4
        y, x = p1 & 255, p1 >> 9
        self.puntos_a(y, x, [bytes(self.m[d + i * ancho:d + (i + 1) * ancho]) for i in range(alto)])

    def hueco(self, p1, alto, ancho):                  # 0xBFE3 y 0xB98A
        self.puntos_a(p1 & 255, p1 >> 9, [bytes(ancho)] * alto)

    def atributos(self, p1, d, filas, ancho):          # 0xC0AB y 0xBA4A
        y, x = (p1 & 255) & ~7, p1 >> 9
        for f in range(filas):
            for c in range(ancho):
                if y + 8 * f < 192 and x + c < 32:
                    self.col[y + 8 * f:y + 8 * f + 8, x + c] = self.m[COLORES[self.cara] + (self.m[d] & 0xBF)]
                d += 1

    def pieza_con_colores(self, p1, d, alto, ancho):   # 0xC033, con el bit 7 en el ancho
        self.pieza(p1, d, alto, ancho)
        self.atributos(p1, d + alto * ancho, alto // 8, ancho)

    def letra(self, ch, fila, columna, color, doble):  # 0xC6D9 y 0xBFBE
        if 0x61 <= ch < 0x7B:
            ch -= 0x20
        n = 0x20 if ch == 0x20 else ch - 0x0B & 255
        g = bytes(self.m[LETRAS[self.cara] + 8 * n:LETRAS[self.cara] + 8 * n + 8])
        if fila > 23:
            return
        for i in range(16 if doble else 8):
            y = 8 * fila + i
            if y < 192:
                self.pat[y, columna], self.col[y, columna] = g[i // 2 if doble else i], color

    def texto(self, t, fila, columna, color=0xF1, doble=False):
        for i, ch in enumerate(t.encode("latin1")):
            self.letra(ch, fila, columna + i, color, doble)

    def puntos(self):
        """Los 192 x 256 colores."""
        b = np.unpackbits(self.pat, axis=1)
        t, f = np.repeat(self.col >> 4, 8, axis=1), np.repeat(self.col & 15, 8, axis=1)
        p = np.where(b, t, f).astype(np.uint8)
        return np.where(p == 0, 1, p) if self.enc else np.ones_like(p)


class Bufer:
    """160 lineas de 168 puntos; se ven 144 x 144 desde (dy, dx)."""

    def __init__(self, cara, m=None):
        self.cara, self.m = cara, m or F.MEM[cara]
        self.p = np.zeros((160, 168), np.uint8)
        self.dy = self.dx = self.cy = self.cx = 0
        self.mapa, self.fichas, self.ancho, self._f = 0x4380, 0x4BE3, 23, {}

    def prepara(self, mapa, fichas, ancho):            # 0xCB1E y 0xC384
        self.mapa, self.fichas, self.ancho, self._f = mapa, fichas, ancho, {}

    def ficha(self, v):
        if v not in self._f:
            n = v & 127
            if self.cara == "a" and 0x1A <= n < 0x22:
                n = 0x1A
            d = self.fichas + 32 * n
            f = bits([bytes(self.m[d + 2 * i:d + 2 * i + 2]) for i in range(16)])
            self._f[v] = f[::-1] if v & 128 else f
        return self._f[v]

    def monta(self, cy, cx):                           # 0xCB34 y 0xC39A
        """La esquina: linea y columna (en pasos de dos puntos)."""
        self.cy, self.cx, c = cy, cx, cx >> 2
        o = self.mapa + (cy >> 4) * self.ancho + (c >> 1)
        self.p[:] = 0
        for f in range(10):
            for k in range(10):
                self.p[16 * f:16 * f + 16, 16 * k:16 * k + 16] = self.ficha(self.m[o + f * self.ancho + k & 0xFFFF])
        self.dy, self.dx = cy & 15, (c & 1) * 8
        s = 2 * (cx & 3)
        if s:
            self.p[:, :-s] = self.p[:, s:].copy()

    def pon(self, cy, cx, d, p4=0):                    # 0xCC87 y 0xC4D9
        """Un dibujo en la linea y columna del campo. p4: bit 7, de abajo arriba; bits 0 y 6, la otra camiseta (solo en el partido)."""
        y, x = cy - self.cy, 2 * ((cx & ~1) - self.cx)
        D, M = bits(d.puntos), bits(d.mascara)
        if p4 & 0x80:
            D, M = D[::-1], M[::-1]
        if self.cara == "a" and p4 & 0x41:
            D = D & M
        y0, y1, x0, x1 = max(0, y), min(144, y + D.shape[0]), max(0, x), min(144, x + D.shape[1])
        if y0 >= y1 or x0 >= x1:
            return
        v = self.p[self.dy + y0:self.dy + y1, self.dx + x0:self.dx + x1]
        c = slice(y0 - y, y1 - y), slice(x0 - x, x1 - x)
        v[:] = v & M[c] | D[c]

    def guarda(self):                                  # 0x52C5
        self.guardado = self.p[:64].copy()

    def compone(self, cy):                             # 0x52D1
        self.p[:] = self.guardado[(cy + np.arange(160)) % 64]

    def vuelca(self, li):                              # 0xCEA7 y 0xC6E4
        c = COL_CAMPO[self.cara]
        li.pat[8:152, c:c + 18] = np.packbits(self.p[self.dy:self.dy + 144, self.dx:self.dx + 144], axis=1)


def portada():
    """La pantalla de carga: una pantalla del Spectrum, con la tabla de colores del propio fichero (0x9F80)."""
    from pantalla import a_imagen
    p, d = F.PORTADA, 0x9E98
    im = np.zeros((192, 256), np.uint8)
    for y in range(192):
        z = 0xA000 - d + ((y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2)
        for x in range(32):
            c = p[0x9F80 - d + p[0xB800 - d + (y >> 3) * 32 + x]] if p[0xB800 - d + (y >> 3) * 32 + x] < 128 else 0xF1
            for i in range(8):
                im[y, 8 * x + i] = c >> 4 if p[z + x] >> (7 - i) & 1 else c & 15
    return a_imagen(im)
