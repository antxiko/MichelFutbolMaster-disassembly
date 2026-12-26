#!/usr/bin/env python3
"""Como se pasa cada prueba de la cara B, con las teclas. Las cuentas son las del listado (cada funcion dice cual) y no se toca la memoria.

Uso: jugadas.py [niveles]      juega las cinco pruebas esos niveles seguidos (1 por defecto) y dice que ha salido
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from partida import ACABADA, PRESENTA, Skills  # noqa: E402

ARRIBA, ABAJO, IZQ, DER, BOTON = "q", "a", "o", "p", "espacio"
B = F.B


def siempre(_g):
    return None


def cono_que_toca(g):
    by = g.w(0xB4E0)
    for i in range(17, -1, -1):
        if g.w(0xADE8 + 8 * i) <= by + 14 and not g.mem[0xADE7 + 8 * i] & 0x40:
            return i
    return None


def mandos_regates(g):
    """Por fuera de los conos (0x4D96), a mas de 12 de ellos (0x4D24), y el boton antes de los pasos que aguanta el balon (0x4B65)."""
    y, x, by, bx = (g.w(q) for q in (0xB4D2, 0xB4D4, 0xB4E0, 0xB4E2))
    t, estado, pasos = [], g.mem[0x52A8], g.mem[0x4C8D]
    if estado != 1:                                    # suelto: a por el (0x4C92 lo mide desde 8 lineas mas abajo y 4 pasos a la derecha)
        t += [ARRIBA] if by < y + 6 else [ABAJO] if by > y + 12 else []
        t += [DER] if bx > x + 5 else [IZQ] if bx < x + 2 else []
        return t
    i = cono_que_toca(g)
    tope = {1: 18, 2: 15, 3: 13}[g.mem[0x53AD]]
    cy, cx = (g.w(0xADE8 + 8 * i), g.mem[0xADEA + 8 * i]) if i is not None else (0, x)
    meta = x if i is None else cx + 6 if cx >= 90 else cx - 10
    if abs(meta - x) > 1 and pasos < tope - 4:
        t.append(DER if meta > x else IZQ)
        if by - 4 - cy > 3 * abs(meta - x) // 2:       # da tiempo a llegar subiendo
            t.append(ARRIBA)
    else:
        t.append(ARRIBA)
        if pasos >= 2:
            t.append(BOTON)
    return t


def regates(g, cam=siempre, fin=(ACABADA,), quieto=False):
    while True:
        s = g.hasta_pc(0x49CC, *fin)
        if s in fin:
            g.pulsa()
            return s
        cam(g)
        g.pulsa(*(() if quieto else mandos_regates(g)))


TECLAS_POSE = {5: (ABAJO, BOTON), 7: (ABAJO, BOTON), 2: (BOTON,), 3: (BOTON,), 1: (ARRIBA, BOTON), 12: (ARRIBA, BOTON), 13: (ARRIBA, BOTON)}


def control(g, cam=siempre, fin=(ACABADA,), falla_en=None):
    """La pose que pide el sitio al que va el balon (0xAFAE): con el boton y arriba, cabeza y pecho; solo el boton, rodilla; y abajo, pie.
    Dura de 4 a 7 cuadros (0x6599) y el balon llega a los once (0x63B2): se pone dos antes. falla_en: deja de tocar tras ese numero."""
    while True:
        s = g.hasta_pc(0x6391, *fin)
        if s in fin:
            g.pulsa()
            return s
        cam(g)
        if falla_en is not None and g.aciertos >= falla_en:
            g.pulsa()
            continue
        g.pulsa(*(TECLAS_POSE[g.mem[0x666F]] if g.mem[0x6672] >= 9 else ()))


def vector(angulo, distancia):
    """0x44E0 y 0x5B0F: lo que se va de lado (en pasos de dos puntos) y de largo hacia arriba. Los grados, al reves que un reloj desde la derecha."""
    q, r = divmod(angulo % 360, 90)
    co, se = (B[0xB6EA + r], B[0xB6EA + 90 - r]) if r else (256, 0)
    x, y = ((co, se), (-se, co), (-co, -se), (se, -co))[q]
    f = lambda v: (abs(v) * distancia >> 8) * (1 if v > 0 else -1)
    return f(x) >> 1, f(y)


def cae(y, x, angulo, fuerza):                         # 0x5C04
    dx, dy = vector(angulo, 2 * fuerza + 5)
    return y - dy, x + dx - 1


def lejos(y0, x0, y1, x1):                             # 0x4D3A
    a, b = abs(y0 - y1), 2 * abs(x0 - x1)
    return max(a, b) + min(a, b) // 2


def pase(g, cam=siempre, fin=(ACABADA,), falla=False):
    """Un pase: el angulo y la fuerza que dejan el balon en la marca (0x5C38), sin moverse del sitio si se llega, y si no, andando."""
    s = g.hasta_pc(0x558C, *fin)
    if s in fin:
        return s
    my, mx = g.w(0xB526), g.w(0xB528)
    s = 0x558C
    while True:                                        # si desde donde esta no llega bien, anda hacia la marca
        y, x = g.w(0xB4D2), g.w(0xB4D4)
        e, _g, a, f = min((lejos(*cae(y, x, a, f), my, mx), abs((a + 180) % 360 - 180), a, f) for a in range(0, 360, 5) for f in range(2, 33))
        if e < 5 or s == 0x55C4:
            break
        for _ in range(4):
            g.pulsa(ARRIBA if my < y - 20 else ABAJO, IZQ if mx < x else DER)
            s = g.hasta_pc(0x558C, 0x55C4)
            if s == 0x55C4:
                break
            cam(g)
    g.pulsa(BOTON)
    g.hasta_pc(0x55CC)
    g.pulsa()
    if falla:
        a = (a + 40) % 360
    while True:                                        # girar
        g.hasta_pc(0x55E7)
        cam(g)
        d = (a - g.w(0x4582) + 180) % 360 - 180
        if d == 0:
            break
        g.pulsa(IZQ if d > 0 else DER)
    g.pulsa(BOTON)
    while True:                                        # cargar
        g.hasta_pc(0x565D)
        cam(g)
        if g.mem[0x5EC7] == f - 1:                     # el teclado se lee en la interrupcion: al soltar aun sube una
            break
    g.pulsa()
    while True:
        s = g.hasta_pc(0xC73B, 0x578E, *fin)
        cam(g)
        if s != 0xC73B:
            return s


def pases(g, cam=siempre, fin=(ACABADA,)):
    while True:
        s = pase(g, cam, fin)
        if s in fin:
            return s
        s = g.hasta_pc(0x558C, *fin)
        if s in fin:
            return s


def remate(g, cam=siempre, fin=(ACABADA,), falla=False):
    """Un remate: el delantero, adonde va a caer el pase. Se sabe desde que se ve el camino: sale del penultimo punto con el angulo y la fuerza de
    la jugada (0x62DF y 0x61F8)."""
    s = g.hasta_pc(0x6079, *fin)
    if s in fin:
        return s
    j = F.palabra(B, 0x6D2B + 2 * g.mem[0x53B0])
    n = B[j]
    y, x = F.palabra(B, j + 6 + 4 * (n - 2)), F.palabra(B, j + 8 + 4 * (n - 2))
    y, x = cae(y, x, F.palabra(B, j + 2), F.palabra(B, j + 4))
    while True:
        s = g.hasta_pc(0x607F, 0x60FC, 0x60B7, *fin)
        cam(g)
        if s == 0x60FC:
            g.pulsa(BOTON)
            while True:
                s = g.hasta_pc(0xC73B, 0x60B7, *fin)
                cam(g)
                g.pulsa()
                if s != 0xC73B:
                    return s
        if s != 0x607F:
            g.pulsa()
            return s
        t = []
        if not falla:
            if g.w(0xB50A) != y:
                t.append(ARRIBA if g.w(0xB50A) > y else ABAJO)
            if g.w(0xB50C) != x:
                t.append(IZQ if g.w(0xB50C) > x else DER)
        g.pulsa(*t)


def remates(g, cam=siempre, fin=(ACABADA,)):
    while True:
        s = remate(g, cam, fin)
        if s in fin:
            return s
        s = g.hasta_pc(0x6079, *fin)
        if s in fin:
            return s


def penalti(g, cam=siempre, fin=(ACABADA,), lado=4, portero=(0, 255), potencia=range(8, 49)):
    """Un penalti: se apunta a un extremo y se tira cuando el portero no se mueve hacia alli (0x68FD)."""
    s = g.hasta_pc(0x6825, *fin)
    if s in fin:
        return s
    while True:
        cam(g)
        va = g.mem[0x6C6B]
        luego = g.mem[0x6C69] + (va - 256 if va > 127 else va)       # el tiro sale con la aguja un paso mas alla
        bien = g.mem[0x6AD9] == lado and g.mem[0x66A2] in portero and g.mem[0x6B6D] > 2 and luego in potencia
        g.pulsa(*([DER] if lado == 4 else [IZQ] if lado == 0 else []), *([BOTON] if bien else []))
        if g.hasta_pc(0x6825, 0x6879) == 0x6879:
            break
    g.pulsa()
    while True:
        s = g.hasta_pc(0xC73B, 0x6895, *fin)
        cam(g)
        if s != 0xC73B:
            return s


def penaltis(g, cam=siempre, fin=(ACABADA,)):
    while True:
        s = penalti(g, cam, fin)
        if s in fin:
            return s
        s = g.hasta_pc(0x6825, *fin)
        if s in fin:
            return s


TODAS = (regates, control, pases, remates, penaltis)


def partida(niveles=1, cam=siempre, avisa=lambda t: print(t, flush=True)):
    g = Skills()
    r = []
    for k in range(5 * niveles):
        p = g.prueba
        g.entra()
        TODAS[p](g, cam)
        r.append((g.mem[0x4131], p, g.aciertos, g.vidas, g.puntos, g.mira()))
        avisa("nivel %d, prueba %d: %d aciertos, %d vidas, %d puntos antes de contarlos, %d puntos de pantalla distintos" % r[-1])
        g.hasta_pc(PRESENTA, 0x40DB)
        if g.vidas == 0:
            break
    return g, r


if __name__ == "__main__":
    partida(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
