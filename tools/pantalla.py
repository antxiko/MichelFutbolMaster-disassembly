#!/usr/bin/env python3
"""La pantalla del TMS9918 en SCREEN 2, pintada con numpy: patrones (0x0000), nombres (0x1800), colores (0x2000) y los sprites de 8 x 8
(atributos en 0x1B00, dibujos en 0x3800). Este juego no usa sprites."""
import numpy as np
from vdp import PALETA

_P = []
for _c in PALETA:
    _P += list(_c)
_P += [0] * (768 - len(_P))


def indices(vram, regs, sprites=True):
    v = np.frombuffer(bytes(vram), np.uint8)
    assert regs[0] & 2 and not regs[1] & 0x18, "no es SCREEN 2"
    fondo = regs[7] & 15
    if not regs[1] & 0x40:
        return np.full((192, 256), fondo, np.uint8)
    nom = v[(regs[2] & 15) * 0x400:][:768].astype(int)
    idx = (np.arange(768) // 256) * 256 + nom
    pat = v[((regs[4] & 4) << 11) + (idx & ((regs[4] & 3) << 8 | 255))[:, None] * 8 + np.arange(8)]
    col = v[((regs[3] & 0x80) << 6) + (idx & ((regs[3] & 0x7F) << 3 | 7))[:, None] * 8 + np.arange(8)]
    bits = np.unpackbits(pat[:, :, None], axis=2)
    pix = np.where(bits, (col >> 4)[:, :, None], (col & 15)[:, :, None])
    pix = np.where(pix == 0, fondo, pix).astype(np.uint8).reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256)
    if sprites and not regs[1] & 3:                            # 8 x 8 sin ampliar
        sat, dib = (regs[5] & 0x7F) << 7, (regs[6] & 7) << 11
        lista = []
        for k in range(32):
            y, x, n, c = (int(q) for q in v[sat + 4 * k:sat + 4 * k + 4])
            if y == 0xD0:
                break
            lista.append((y, x, n, c))
        for y, x, n, c in reversed(lista):                     # el de numero mas bajo tapa
            for i in range(8):
                f = (y + 1 + i) & 255
                if f < 192 and c & 15:
                    for j in range(8):
                        if v[dib + 8 * n + i] >> (7 - j) & 1 and 0 <= x + j - 32 * (c >> 7) < 256:
                            pix[f, x + j - 32 * (c >> 7)] = c & 15
    return pix


def a_imagen(pix, escala=1):
    from PIL import Image
    im = Image.fromarray(np.asarray(pix, np.uint8), "P")
    im.putpalette(_P)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im


def pinta(vram, regs, escala=1):
    return a_imagen(indices(vram, regs), escala)
