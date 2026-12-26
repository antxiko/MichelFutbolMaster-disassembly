#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde las cintas con tools/formatos.py y tools/pintor.py. Las pantallas de menus salen del mismo pintor, con el
juego ejecutado diciendo que se escribe (se comparan las dos: tools/partida.py).

Uso: imagenes.py <carpeta>     sale <carpeta>/ y <carpeta>/dibujos/
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from vdp import PALETA  # noqa: E402

VERDE, NEGRO, BLANCO, FONDO = PALETA[2], PALETA[1], PALETA[15], (52, 52, 60)
DEST = ["work/web/imagenes"]


def fuente(n):
    for r in ("C:/Windows/Fonts/arialbd.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"):
        if os.path.exists(r):
            return ImageFont.truetype(r, n)
    return ImageFont.load_default()


def guarda(im, nombre, peq=None):
    """La imagen a su tamanio y, si se pide, la reducida (sin suavizar) con _peq detras."""
    r = os.path.join(DEST[0], nombre + ".png")
    os.makedirs(os.path.dirname(r), exist_ok=True)
    im.save(r, optimize=True)
    if peq:
        im.convert("RGB").resize((round(im.width * peq), round(im.height * peq)), Image.BOX if peq < 1 else Image.NEAREST).save(
            os.path.join(DEST[0], nombre + "_peq.png"), optimize=True)
    print("%-34s %4d x %4d" % (nombre, im.width, im.height), flush=True)


def color_dibujo(d, camiseta=0, fondo=VERDE, escala=1, cara="a"):
    """Un dibujo como se ve en el campo: tinta negra sobre verde. Los bits a 1 son los del color de fondo del campo."""
    D, M = P.bits(d.puntos), P.bits(d.mascara)
    if camiseta:
        D = D & M
    im = np.zeros(D.shape + (3,), np.uint8)
    im[:] = NEGRO
    im[(M == 1) & (D == 0)] = fondo
    im[D == 1] = BLANCO
    return Image.fromarray(im).resize((im.shape[1] * escala, im.shape[0] * escala), Image.NEAREST)


def hoja(ims, cols, hueco=6, rot=None):
    w, h = max(i.width for i in ims) + hueco, max(i.height for i in ims) + hueco + (12 if rot else 0)
    r = Image.new("RGB", (cols * w + hueco, -(-len(ims) // cols) * h + hueco), FONDO)
    d = ImageDraw.Draw(r)
    for k, i in enumerate(ims):
        x, y = hueco + k % cols * w, hueco + k // cols * h
        r.paste(i, (x, y + (12 if rot else 0)))
        if rot:
            d.text((x, y), str(rot[k]), fill=(255, 255, 255), font=fuente(10))
    return r


# ---------------------------------------------------------------- el campo del partido
def campo():
    """Las 31 filas de 23 fichas, con las dos porterias en su sitio (0x9427 y 0x944F)."""
    b = P.Bufer("a")
    p = np.zeros((496, 368), np.uint8)
    for f in range(31):
        for c in range(23):
            p[16 * f:16 * f + 16, 16 * c:16 * c + 16] = b.ficha(F.A[0x4380 + 23 * f + c])
    red = F.dibujo("partido", 60)
    D, M = P.bits(red.puntos), P.bits(red.mascara)
    for y, rev in ((8, False), (464, True)):
        a, m = (D[::-1], M[::-1]) if rev else (D, M)
        v = p[y:y + a.shape[0], 136:136 + a.shape[1]]
        v[:] = v & m | a
    return p


def pinta_campo(p):
    im = np.zeros(p.shape + (3,), np.uint8)
    t, f = colores_campo()
    im[p == 1], im[p == 0] = PALETA[t], PALETA[f]
    return Image.fromarray(im)


def colores_campo():
    """El color de los puntos y el del fondo: los que deja 0x8BB2 al llenar el hueco de espacios (ld a,020h: tinta 2, fondo 0, que se ve negro)."""
    c = F.A[0x8BB3 + 2] if F.A[0x8BB2] == 0x21 else 0x20
    for i in range(0x8BB2, 0x8BBD):                    # el numero del ld a,nn
        if F.A[i] == 0x3E:
            c = F.A[i + 1]
            break
    return c >> 4, max(1, c & 15)


def flecha(d, x0, y0, x1, y1, col):
    d.line((x0, y0, x1, y1), fill=col, width=2)


ROT = {"es": {"norte": "Portería del equipo 2", "sur": "Portería del equipo 1", "penalti": "Falta aquí: penalti", "tiro": "El ordenador tira desde aquí",
              "banda": "Banda: columnas 11 y 165", "fondo": "Línea de gol: 22", "fondo2": "Línea de gol: 457", "medio": "El 1 ataca hacia arriba"},
       "en": {"norte": "Team 2's goal", "sur": "Team 1's goal", "penalti": "Foul here: penalty", "tiro": "The computer shoots from here",
              "banda": "Touchlines: columns 11 and 165", "fondo": "Goal line: 22", "fondo2": "Goal line: 457", "medio": "Team 1 attacks upwards"}}


def campo_rotulado(lengua):
    t = ROT[lengua]
    base = pinta_campo(campo()).resize((736, 992), Image.NEAREST).convert("RGB")
    im = Image.new("RGB", (736 + 420, 992), (24, 26, 32))
    im.paste(base, (0, 0))
    d = ImageDraw.Draw(im, "RGBA")
    f = fuente(24)
    # un paso de columna son dos puntos; a escala 2, cuatro
    # las cuentas del juego son de la esquina del dibujo del balon: aqui se pinta donde esta su centro, 8 puntos mas alla
    X, Y = lambda x: 4 * (x + 4), lambda y: 2 * (y + 8)
    caja = lambda y0, y1, x0, x1, c: d.rectangle((X(x0), Y(y0) if y0 else 0, X(x1), min(991, Y(y1))), fill=c + (70,), outline=c + (255,), width=3)
    caja(0, 104, 36, 136, (255, 200, 0))
    caja(380, 480, 36, 136, (255, 200, 0))
    caja(30 + 38, 30 + 72, 73, 103, (255, 60, 60))
    caja(450 - 72, 450 - 38, 73, 103, (255, 60, 60))
    d.line((X(11), 0, X(11), 991), fill=(120, 220, 255, 255), width=3)
    d.line((X(165), 0, X(165), 991), fill=(120, 220, 255, 255), width=3)
    for y, k in ((22, "fondo"), (457, "fondo2")):
        d.line((0, Y(y), 735, Y(y)), fill=(255, 255, 255, 255), width=3)
        d.text((752, Y(y) - 14), t[k], fill=(255, 255, 255), font=f)
    d.text((752, 0), t["norte"], fill=(200, 200, 210), font=f)
    d.text((752, 960), t["sur"], fill=(200, 200, 210), font=f)
    for y, k, c in ((110, "tiro", (255, 110, 110)), (210, "penalti", (255, 210, 60)), (490, "medio", (200, 200, 210)), (560, "banda", (120, 220, 255))):
        d.text((752, y), t[k], fill=c, font=f)
        flecha(d, 748, y + 14, {"tiro": 428, "penalti": 560, "medio": 700, "banda": 678}[k], {"tiro": 186, "penalti": 200, "medio": y + 14, "banda": y + 14}[k], c + (255,))
    return im


SAQUES = {"es": ["Centro", "Puerta, izquierda", "Puerta, derecha", "Córner, izquierda", "Córner, derecha", "Banda", "Banda", "Banda", "Banda", "Penalti", "Falta", "Falta", "Falta", "Falta"],
          "en": ["Kick-off", "Goal kick, left", "Goal kick, right", "Corner, left", "Corner, right", "Throw-in", "Throw-in", "Throw-in", "Throw-in", "Penalty", "Free kick", "Free kick", "Free kick",
                 "Free kick"]}


def saques(lengua, equipo):
    """Las 14 formaciones cuando saca ese equipo (0x4000): primero las del 2 y luego las del 1, que lleva los corners antes que los saques de puerta."""
    peq = pinta_campo(campo()).resize((184, 248), Image.BOX)
    im = Image.new("RGB", (7 * 196 + 12, 2 * 284 + 12), (24, 26, 32))
    d = ImageDraw.Draw(im)
    rot = SAQUES[lengua]
    if equipo == 1:
        rot = [rot[0], rot[3], rot[4], rot[1], rot[2]] + rot[5:]
    for n in range(14):
        x0, y0 = 12 + n % 7 * 196, 34 + n // 7 * 284
        im.paste(peq, (x0, y0))
        k0 = n + 1 + (14 if equipo == 1 else 0)
        uno, dos, activos = F.formacion(k0)
        d.text((x0, y0 - 24), "%d. %s" % (k0, rot[n]), fill=(255, 255, 255), font=fuente(16))
        for quien, eq, col in ((1, uno, (240, 240, 240)), (2, dos, (255, 90, 90))):
            for k, (y, x) in enumerate(eq):
                cx, cy = x0 + x + 4, y0 + y // 2 + 4
                d.ellipse((cx - 5, cy - 5, cx + 5, cy + 5), fill=col, outline=(0, 0, 0))
                if quien == equipo and k + 1 == activos[quien - 1]:
                    d.ellipse((cx - 9, cy - 9, cx + 9, cy + 9), outline=(255, 230, 0), width=2)
    return im


# ---------------------------------------------------------------- las pruebas
def tira(mapa, filas, ancho):
    b = P.Bufer("b")
    b.prepara(mapa, 0x8EF2, ancho)
    p = np.zeros((16 * filas, 16 * ancho), np.uint8)
    for f in range(filas):
        for c in range(ancho):
            p[16 * f:16 * f + 16, 16 * c:16 * c + 16] = b.ficha(F.B[mapa + f * ancho + c])
    return p


def pega(p, d, y, x, m=None):
    D, M = P.bits(d.puntos), P.bits(d.mascara)
    y0, x0 = max(0, -y), max(0, -x)
    v = p[max(0, y):y + D.shape[0], max(0, x):x + D.shape[1]]
    D, M = D[y0:y0 + v.shape[0], x0:x0 + v.shape[1]], M[y0:y0 + v.shape[0], x0:x0 + v.shape[1]]
    v[:] = v & M | D


CONOS = {1: (60, 0x60, 0x4C), 2: (50, 0x62, 0x4A), 3: (42, 0x64, 0x48)}   # 0x53C0, 0x5446 y 0x5462


def campo_regates(dif):
    """Los 18 conos con su sombra, tal como los pone 0x53DE. El suelo son cuatro filas que se repiten."""
    paso, a, b = CONOS[dif]
    alto = 240 + 17 * paso + 60
    base = tira(0xB5DA, 4, 23)
    p = np.concatenate([base] * (alto // 64 + 2))[:alto].copy()
    conos = [(240 + paso * i, a if i % 2 == 0 else b) for i in range(18)]
    for y, x in conos:
        pega(p, F.dibujo("regates", 6 if x < 90 else 7), y - 11, 2 * ((x + (-8 if x < 90 else 8)) & ~1))
    for y, x in conos:
        pega(p, F.dibujo("regates", 4), y, 2 * x)
    for y, x in ((150, 0x36), (150, 0x4E), (150, 0x66)):
        pega(p, F.dibujo("regates", 8), y, 2 * x)
    return p[:, 32:336]


def verde(p):
    im = np.zeros(p.shape + (3,), np.uint8)
    im[p == 1], im[p == 0] = VERDE, NEGRO
    return Image.fromarray(im)


def campo_grande():
    """Las 18 filas de 10 fichas de los pases, los remates y los penaltis: se ve entre las lineas 0 y 288."""
    return tira(0xB636, 18, 10)


def camino(t, n):
    """El campo de los pases con el camino n dibujado encima: los puntos y la marca del final (0x5E44)."""
    q = F.palabra(F.B, t + 2 * n)
    k = F.B[q]
    pts = [(F.palabra(F.B, q + 6 + 4 * i), F.palabra(F.B, q + 8 + 4 * i)) for i in range(k)]
    p = campo_grande()[144:288].copy()
    pega(p, F.dibujo("grande", 20), 296 - 288, 64)
    pega(p, F.dibujo("grande", 15), 304 - 288, 64)
    for i, (y, x) in enumerate(pts):
        if i == 0:
            continue
        ult = i == k - 1
        pega(p, F.dibujo("grande", 21 if ult else 22), y - 288 - (6 if ult else 0), 2 * ((x - (1 if ult else 0) - 4) & ~1) )
    return verde(p[:, :144])


def pose(n):
    """Una pose del control de balon, montada trozo a trozo (0x66A3)."""
    p = campo_grande()[:144, :160].copy()
    q = F.palabra(F.B, 0x9750 + 2 * n)
    k, y0, x0 = F.B[q], F.palabra(F.B, q + 2), F.palabra(F.B, q + 4)
    s = lambda v: v - 65536 if v > 32767 else v
    for i in range(k):
        r = q + 6 + 8 * i
        pega(p, F.dibujo("michel", F.B[r]), y0 + s(F.palabra(F.B, r + 2)), 2 * ((x0 + s(F.palabra(F.B, r + 4))) & ~1))
    return verde(p[40:144, 0:144])


def letras(cara):
    li = P.Lienzo(cara)
    for i, c in enumerate([0x20] + list(range(0x2C, 0x5B))):
        li.letra(c, 1 + i // 16 * 2, i % 16 * 2, 0xF1, False)
    return a_imagen(li.puntos()[4:60], 3)


def pieza(n):
    d = 0x4F8D + F.palabra(F.A, 0x4F23 + 2 * n)
    al, an = F.A[d], F.A[d + 1] & 127
    li = P.Lienzo("a")
    li.pieza_con_colores(0, d + 2, al, an)
    return a_imagen(li.puntos()[:al, :8 * an]).convert("RGB")


def aviso(n):
    d = 0x93FE + F.palabra(F.B, 0x93F2 + 2 * n)
    li = P.Lienzo("b")
    li.pieza(0, d + 2, F.B[d], F.B[d + 1])
    c = F.palabra(F.B, 0x45F8 + 2 * n)
    li.atributos(0, c, F.B[d] // 8, F.B[d + 1])
    return a_imagen(li.puntos()[:F.B[d], :8 * F.B[d + 1]]).convert("RGB")


# ---------------------------------------------------------------- pantallas de los menus
def pantallas():
    from partida import (Espejo, PIDE_NOMBRE, PRESENTA, PRESENTA_A, TECLA_A, TITULO_B, Partido, Skills)

    def foto(g, n):
        p = g.li.puntos()
        assert not (p != g.indices()).any(), n
        guarda(a_imagen(p, 2), n)

    def al_automatico(g):
        g.pulsa("return")
        g.hasta_pc(0x8306)
        g.cuadros(3)
        g.pulsa()
        g.hasta_pc(0x82DF)

    g = Partido()
    foto(g, "menu_partido")
    g.menu("1")
    foto(g, "elegir_pais")
    g.pais(3)
    foto(g, "elegir_control")
    g.elige(1)
    g.pais(0)
    foto(g, "elegir_dificultad")
    g.elige(1)
    foto(g, "tiempo_de_juego")
    g = Partido()
    g.menu("3", 0x7246)
    foto(g, "redefinir_teclas_partido")
    g = Partido()
    g.menu("0")
    foto(g, "numero_de_jugadores")
    g.elige(1, PIDE_NOMBRE)
    foto(g, "nombre_de_jugador")
    g.escribe("MICHEL")
    g.pais(3)
    g.elige(1, 0x7604)
    foto(g, "datos_de_jugador")
    g.pulsa("s")
    g.hasta_pc(PRESENTA_A)
    g.pulsa()
    foto(g, "presentacion_del_partido")
    # los resultados de tres jornadas, sorteados: sin nadie que juegue (0xB973 a cero), el campeonato va solo hasta las semifinales
    g.mem[0xB973:0xB97B] = bytes(8)
    g.z.pc = 0x7772
    for n in ("resultados_1", "clasificacion_1", None, None, "resultados_3", "clasificacion_final"):
        g.hasta_pc(TECLA_A)
        if n:
            foto(g, n)
        g.tecla()
    g.hasta_pc(PRESENTA_A)
    foto(g, "presentacion_de_semifinal")
    al_automatico(g)
    foto(g, "ver_partido_automatico")
    for k in range(3):
        if k:
            g.hasta_pc(PRESENTA_A)
            al_automatico(g)
        g.pulsa("n")
        g.hasta_pc(0x8303)
        g.pulsa()
        g.hasta_pc(TECLA_A)
        if k == 0:
            foto(g, "partido_finalizado")
        g.tecla()
        g.hasta_pc(TECLA_A)
        foto(g, ("semifinales_1", "semifinales_2", "campeon")[k])
        g.tecla()

    # con la memoria sucia al encender (0xFF), el control del campeonato se apunta en otro sitio
    g = Partido(relleno=255)
    g.campeonato()
    g.hasta_pc(PRESENTA_A)
    foto(g, "campeonato_memoria_sucia")

    g = Skills()
    foto(g, "presentacion_de_prueba")
    g = Skills.__new__(Skills)
    Espejo.__init__(g, "b")
    g.cam = None
    g.hasta_pc(TITULO_B)
    foto(g, "titulo_pruebas")
    g.mem[0x4132], g.mem[0x4133] = 2, 0                # la paciencia, a punto de acabarse
    g.hasta_pc(0x43E5)
    foto(g, "records")
    g = Skills()
    g.mem[0x4135], g.mem[0x4136] = 0xE8, 3
    g.mem[0x53AE] = g.mem[0x5FEE] = 0
    g.z.pc = 0x40A9
    g.hasta_pc(0xBF0F, 0x41C6)
    if g.pc == 0x41C6:
        g.hasta_pc(0x41D9)
    foto(g, "game_over")
    for pr, sitio, nom in ((0, 0x49CC, "pantalla_regates"), (1, 0x6391, "pantalla_control"), (2, 0x558C, "pantalla_pase"), (3, 0x6079, "pantalla_remate"),
                                          (4, 0x6825, "pantalla_penaltis")):
        g = Skills()
        if pr:
            g.mem[0x4130] = pr
            g.z.pc = 0x4091
            g.hasta_pc(PRESENTA)
        g.entra()
        for _ in range(12):
            g.hasta_pc(sitio)
        foto(g, nom)


def main():
    DEST[0] = sys.argv[1] if len(sys.argv) > 1 else DEST[0]
    guarda(P.portada().resize((512, 384), Image.NEAREST), "portada")
    c = pinta_campo(campo())
    guarda(c, "campo", 0.75)
    for le, su in (("es", ""), ("en", "_en")):
        guarda(campo_rotulado(le), "campo_zonas" + su, 0.75)
        guarda(saques(le, 2), "saques_equipo_2" + su, 0.75)
        guarda(saques(le, 1), "saques_equipo_1" + su, 0.75)
    for d in (1, 2, 3):
        guarda(verde(campo_regates(d)), "campo_regates_%d" % d, 0.5)
    guarda(verde(campo_grande()), "campo_pruebas", 2)
    guarda(hoja([camino(0x6D1B, n) for n in range(8)], 4, rot=range(1, 9)), "caminos_de_pase", 1.5)
    guarda(hoja([camino(0x6D2B, n) for n in range(8)], 4, rot=range(1, 9)), "caminos_de_remate", 1.5)
    guarda(hoja([pieza(n).resize((72, 48), Image.NEAREST) for n in range(39, 47)], 8), "dibujos/banderas")
    guarda(hoja([pieza(n).resize((pieza(n).width * 3, pieza(n).height * 3), Image.NEAREST) for n in list(range(0, 39)) + list(range(48, 53))], 11), "dibujos/piezas_del_marco")
    guarda(pieza(47).resize((224, 128), Image.NEAREST), "dibujos/rotulo_dinamic")
    ti = F.A[0x6C30], F.A[0x6C31] & 127
    li = P.Lienzo("a")
    li.pieza_con_colores(0, 0x6C32, *ti)
    guarda(a_imagen(li.puntos()[:ti[0], :8 * ti[1]], 3), "dibujos/titulo_partido")
    J = lambda ns, cam=0: [color_dibujo(F.dibujo("partido", n // 2), cam, escala=3) for n in ns]
    rot = lambda ns: [str(n) for n in ns]
    for nom, ns in (("correr", range(0, 30, 2)), ("chutar", range(30, 40, 2)), ("entrar_al_suelo", range(40, 50, 2)), ("sacar_de_banda", range(50, 62, 2)),
                    ("en_el_suelo", list(range(62, 74, 2))), ("de_cabeza_salto", range(74, 90, 2)), ("porteros_partido", range(122, 132, 2)),
                    ("balon_partido", range(104, 120, 2))):
        ns = list(ns)
        guarda(hoja(J(ns), 8, rot=rot(ns)), "dibujos/" + nom)
    ns = list(range(0, 30, 2))
    guarda(hoja(J(ns, 1), 8, rot=rot(ns)), "dibujos/correr_otra_camiseta")
    guarda(hoja(J([100, 102, 132, 134]), 4), "dibujos/marcas_partido")
    guarda(color_dibujo(F.dibujo("partido", 60), escala=3), "dibujos/red_partido")
    C = lambda t, ns, e=3: [color_dibujo(F.dibujo(t, n), escala=e) for n in ns]
    guarda(hoja(C("regates_jugador", range(15)), 8, rot=range(15)), "dibujos/jugador_regates")
    guarda(hoja(C("regates", range(8), 4), 8, rot=range(8)), "dibujos/conos_y_balon")
    chicos = [n for n in range(29) if n not in (20, 21)]
    guarda(hoja(C("grande", chicos, 5), 9, rot=chicos), "dibujos/campo_grande_figuras")
    guarda(hoja(C("grande", (20, 21), 4), 2, rot=(20, 21)), "dibujos/porteria_y_marca")
    guarda(hoja(C("grande", range(29, 33), 2) + C("grande", range(46, 50), 2), 8), "dibujos/balon_penaltis")
    guarda(hoja(C("grande", range(33, 46), 2), 5, rot=range(33, 46)), "dibujos/portero_penaltis")
    guarda(hoja(C("michel", range(33), 2), 9, rot=range(33)), "dibujos/michel_a_trozos")
    guarda(hoja([pose(n) for n in (0, 1, 2, 3, 4, 6, 8, 13)], 4, rot=("0", "1", "2", "3", "5", "7", "12", "13")), "poses_de_control", 1.5)
    guarda(hoja([aviso(n).resize((aviso(n).width * 3, 96), Image.NEAREST) for n in range(5)], 5), "dibujos/avisos_pruebas")
    fi = lambda cara, n: verde(P.Bufer(cara).ficha(n)).resize((48, 48), Image.NEAREST)
    guarda(hoja([fi("a", n) for n in range(26)], 13), "dibujos/fichas_partido")
    b = P.Bufer("b")
    b.prepara(0xB636, 0x8EF2, 10)
    guarda(hoja([verde(b.ficha(n)).resize((48, 48), Image.NEAREST) for n in range(40)], 10), "dibujos/fichas_pruebas")
    guarda(letras("a"), "dibujos/letra_partido")
    guarda(letras("b"), "dibujos/letra_pruebas")
    # los dos dibujos a los que les faltan bytes, como los deja la cinta con la memoria a cero y como son
    malo = bytearray(F.B)
    malo[0x87D0:0x8800] = bytes(48)
    guarda(hoja([color_dibujo(F.dibujo("grande", 39, malo), escala=3), color_dibujo(F.dibujo("grande", 39), escala=3), color_dibujo(F.dibujo("grande", 40), escala=3)], 3,
                rot=("39", "39", "40")), "dibujos/lo_que_falta_en_la_cinta")
    pantallas()


if __name__ == "__main__":
    main()
