#!/usr/bin/env python3
"""Los GIF de las dos caras. Cada imagen la dibuja tools/pintor.py desde la cinta; el juego ejecutado (tools/maquina.py) dice que pinta y cuando,
y en cada cuadro acabado se compara: tienen que ser iguales punto a punto.

Se juega con las teclas donde sale a la primera; donde no, se fuerza el estado escribiendo en las variables del listado, y cada escena dice cuales
(work/web/gif/escenas.json).

Uso: escenas.py <carpeta> [escena ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugadas as J  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import (ACABADA, CUADRO_A, HZ, LISTA, MENU_A, PIDE_NOMBRE, PRESENTA, PRESENTA_A, TECLA_A, TITULO_B, V, Partido, Piloto,  # noqa: E402
                     Skills)

NADA = "no"
ESCENAS = {}


def escena(memoria=NADA, escala=2):
    def pon(f):
        ESCENAS[f.__name__] = (f, memoria, escala)
        return f
    return pon


class Camara:
    def __init__(self):
        self.im, self.t, self.malas, self.miradas = [], [], 0, 0

    def __call__(self, g):
        """Un cuadro acabado: se compara."""
        self.miradas += 1
        self.malas += bool(g.mira())
        self.sin_mirar(g)

    def sin_mirar(self, g):
        self.im.append(g.li.puntos())
        self.t.append(g.ciclos)

    def sigue(self, g, *sitios, cada=5, tope=1500):
        """Hasta uno de esos sitios, con una imagen cada tantos cuadros. La mitad de un dibujo no se compara; el final, si."""
        cu = {"a": 0xC304, "b": 0xBC61}[g.cara]
        n = 0
        while n < tope:
            s = g.hasta_pc(cu, *sitios)
            if s != cu:
                self(g)
                return s
            n += 1
            if n % cada == 0:
                self.sin_mirar(g)
        return None

    def guarda(self, ruta, escala, cola=1.5):
        t0 = self.t[0]
        t = [(x - t0) * 100 / HZ for x in self.t]
        t.append(t[-1] + cola * 100)
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k]))
        ini.append(round(t[-1]))
        ok, oi = [], []
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:                       # menos de dos centesimas no las respetan los navegadores
                ok.append(a_imagen(p, escala))
                oi.append(ini[k])
        oi.append(ini[-1])
        ok[0].save(ruta, save_all=True, append_images=ok[1:], duration=[10 * (b - a) for a, b in zip(oi, oi[1:])], loop=0, disposal=1, optimize=False)
        return len(ok), oi[-1] / 100


# ================================================================= la cara A
def partido(cam=None, **k):
    g = Partido()
    g.amistoso(**k)
    return g


def juega(g, c, n, p=None, hasta=None, antes=0):
    """n cuadros con el piloto (o quieto), hasta que se cumpla algo; luego, los que falten."""
    for k in range(n):
        s = p.paso() if p else g.cuadro()
        if s == 0x90DB:                                # se prepara un saque: hay un rato quieto
            s = c.sigue(g, CUADRO_A, 0x91F0, tope=900)
        else:
            c(g)
        if s == 0x91F0:
            return False
        if hasta and hasta(g):
            return True
    return hasta is None


def pon(g, **k):
    """Escribe variables del partido (src/variables_a.txt)."""
    for n, v in k.items():
        d = V[n]
        g.mem[d], g.mem[d + 1] = v & 255, v >> 8 & 255


def pon_jugador(g, equipo, n, y, x):
    d = (0xE164 if equipo == 1 else 0xE1B4) + 16 * (n - 1)
    g.mem[d], g.mem[d + 1], g.mem[d + 2] = y & 255, y >> 8, x
    for i in range(7, 12):
        g.mem[d + i] = 0


def centro(g, c=None, n=200):
    """Hasta que el balon esta en juego tras el saque de centro."""
    p = Piloto(g)
    for _ in range(n):
        p.paso()
        if g.v("saca") == 0 and g.v("dueno") != 0 and g.v("saque") == 0:
            break
    g.pulsa()
    return p


@escena()
def menu_y_pais(c):
    """Del menu al partido: el pais, el control, el rival, la dificultad y los minutos."""
    g = Partido(cam=c)
    c.sigue(g, MENU_A, cada=5, tope=50)
    g.menu("1")
    g.pais(3)
    g.elige(1)
    g.pais(0)
    g.elige(2)
    g.elige(4, CUADRO_A)
    c(g)


@escena()
def gol(c):
    """Saque de centro, jugada y gol, con las teclas."""
    g = partido(minutos=4)
    p = Piloto(g)
    juega(g, c, 400, p, lambda g: g.v("goles_1") + g.v("gol") > 0)
    c.sigue(g, CUADRO_A, tope=400)
    juega(g, c, 12, p)


@escena(escala=1)
def partido_entero(c):
    """Un amistoso de cuatro minutos entero, con las teclas."""
    g = partido(minutos=4)
    p = Piloto(g)
    while p.paso() != 0x91F0:
        c(g)
    c.sigue(g, TECLA_A)


@escena("falta = 2, ultimo_equipo = 2, dueno = 2, saca y en_vuelo a 0, antes_x = 60 (0xE38C, 0xE394, 0xE38A, 0xE35A, 0xE372, 0xE388)")
def falta(c):
    """El ordenador hace una falta; se saca apuntando y cargando la fuerza."""
    g = partido()
    p = centro(g)
    juega(g, c, 4, p)
    y, x = g.v("balon_y"), 60
    pon(g, saca=0, falta=2, ultimo_equipo=2, en_vuelo=0, dueno=2)
    pon(g, antes_y=y, antes_x=x)
    juega(g, c, 3)
    c.sigue(g, CUADRO_A, tope=300)
    juega(g, c, 45, p)


@escena("falta = 2, ultimo_equipo = 2, dueno = 2, antes_y = 70, antes_x = 88 (0xE38C, 0xE394, 0xE38A, 0xE386, 0xE388)")
def penalti(c):
    """Falta dentro del area: penalti, y gol."""
    g = partido()
    p = centro(g)
    juega(g, c, 3, p)
    pon(g, saca=0, dueno=2, en_vuelo=0, falta=2, ultimo_equipo=2, antes_y=70, antes_x=88)
    juega(g, c, 3)
    c.sigue(g, CUADRO_A, tope=300)
    tira_penalti(g, c)
    juega(g, c, 14)


def tira_penalti(g, c, lado="g"):
    for k in range(40):
        t = ["q", lado] + (["espacio"] if 3 < k < 10 else [])
        g.cuadro(*t)
        c(g)
        if k > 10 and g.v("saca") == 0:
            break
    g.pulsa()


@escena("falta = 2, ultimo_equipo = 2, dueno = 2, antes_y = 70, antes_x = 88 (0xE38C, 0xE394, 0xE38A, 0xE386, 0xE388)")
def penalti_parado(c):
    """El penalti, flojo y al centro: lo para el portero."""
    g = partido()
    p = centro(g)
    pon(g, saca=0, dueno=2, en_vuelo=0, falta=2, ultimo_equipo=2, antes_y=70, antes_x=88)
    juega(g, c, 3)
    c.sigue(g, CUADRO_A, tope=300)
    juega(g, c, 30, None, lambda g: g.v("saca") == 1)
    for _ in range(5):
        g.cuadro("q", "espacio")
        c(g)
    g.cuadro("q")
    c(g)
    g.pulsa()
    juega(g, c, 22)
    _ = p


def fuera(g, c, y, x, ultimo, vy=0, vx=0):
    """El balon suelto junto a una linea, para que salga solo."""
    pon(g, saca=0, dueno=0, en_vuelo=1, ultimo_equipo=ultimo, balon_y=y, balon_x=x, antes_y=y, antes_x=x, cae_y=max(0, y + 3 * vy), cae_x=max(0, x + 3 * vx))
    pon(g, rumbo_balon=(8 if vy < 0 else 4 if vy > 0 else 0) | (2 if vx < 0 else 1 if vx > 0 else 0), vuelo=0xB8B7)


@escena("balon suelto en la linea 44, columna 40, tocado por el 2 y hacia arriba: balon_y, balon_x, antes, cae, rumbo_balon, vuelo, en_vuelo, dueno y "
        "ultimo_equipo (0xE3A6, 0xE3A8, 0xE386, 0xE388, 0xE3E4, 0xE3E6, 0xE3F4, 0xE3F2, 0xE372, 0xE38A, 0xE394)")
def corner(c):
    g = partido()
    p = centro(g)
    fuera(g, c, 44, 40, 2, vy=-12)
    juega(g, c, 12, None, lambda g: g.v("saque") != 0)
    c.sigue(g, CUADRO_A, tope=300)
    juega(g, c, 50, p)


@escena("balon suelto en la linea 44, columna 40, tocado por el 1 y hacia arriba: las mismas variables que en corner")
def saque_de_puerta(c):
    g = partido()
    p = centro(g)
    fuera(g, c, 44, 40, 1, vy=-12)
    juega(g, c, 12, None, lambda g: g.v("saque") != 0)
    c.sigue(g, CUADRO_A, tope=300)
    juega(g, c, 40, p)


@escena("balon suelto en la linea 240, columna 24, tocado por el 2 y hacia la izquierda: las mismas variables que en corner")
def saque_de_banda(c):
    g = partido()
    p = centro(g)
    fuera(g, c, 240, 24, 2, vx=-6)
    juega(g, c, 14, None, lambda g: g.v("saque") != 0)
    c.sigue(g, CUADRO_A, tope=300)
    juega(g, c, 45, p)


@escena("el balon y el jugador que lo lleva, en la linea 90 y la columna 88; el portero, en la 86 (0xE164, 0xE3A6, 0xE3A8, 0xE390); los rivales cercanos, apartados, y la camara, sobre el balon")
def parada(c):
    """Un tiro recto al portero."""
    g = partido()
    centro(g)
    con_balon(g, 90, 88)
    pon(g, portero_2=86)
    for k in range(9):
        g.cuadro(*(["q"] + (["espacio"] if k < 4 else [])))
        c(g)
    g.pulsa()
    juega(g, c, 45)


def con_balon(g, y, x):
    n = g.v("activo_1")
    n = n if 1 <= n <= 5 else 2
    pon_jugador(g, 1, n, y, x)
    pon(g, activo_1=n, dueno=1, ultimo_equipo=1, ultimo_jugador=n, en_vuelo=0, saca=0, altura=0, balon_y=y, balon_x=x, antes_y=y, antes_x=x)
    for i in range(1, 6):                              # los rivales, lejos
        if g.jugador(2, i)[0] < y + 60:
            pon_jugador(g, 2, i, y + 90, 40 + 20 * i)
    pon(g, camara_y=max(0, y - 62), camara_x=max(0, min(113, x - 32)))


@escena("balon suelto y alto junto al jugador 2, que esta en la linea 100 y la columna 78: altura, vuelo, balon, cae y su ficha; los rivales cercanos, apartados, y la camara, sobre el balon")
def de_cabeza(c):
    """Con el balon alto y el boton apretado, salta a rematar de cabeza."""
    remata(c, 78)


def remata(c, x):
    g = partido()
    centro(g)
    con_balon(g, 100, x)
    juega(g, c, 2)
    pon(g, dueno=0, en_vuelo=1, vuelo=0xB8CD, rumbo_balon=0, altura=6, cae_y=100, cae_x=x)
    for _ in range(7):
        g.cuadro("espacio")
        c(g)
    for _ in range(10):
        g.cuadro("q")
        c(g)
    g.pulsa()
    juega(g, c, 12)


@escena()
def entrada_al_suelo(c):
    """Sin el balon, soltar el boton es tirarse al suelo a por el."""
    g = partido()
    p = Piloto(g)
    juega(g, c, 200, p, lambda g: any(g.jugador(1, i)[3] == 3 for i in range(1, 6)))
    del c.im[:-14], c.t[:-14]
    juega(g, c, 14, p)


@escena("minutos y segundos del reloj a 0:04 (0xBE05, 0xBE06)")
def descanso(c):
    """Se acaba la primera parte y se cambia de campo."""
    g = partido()
    p = centro(g)
    g.mem[0xBE05], g.mem[0xBE06] = 0, 4
    juega(g, c, 45, p, lambda g: g.v("saque") == 255)
    c.sigue(g, CUADRO_A, tope=800)
    juega(g, c, 12, Piloto(g))


@escena("hay_prorroga = 1, parte = 1, goles 1 a 1 y el reloj a 0:03 (0xE36E, 0xE3AC, 0xE3AA, 0xE382, 0xBE05)")
def prorroga(c):
    """Empate en una eliminatoria: prorroga sin reloj, y el primero que marca gana."""
    g = partido()
    p = centro(g)
    pon(g, hay_prorroga=1, parte=1, goles_1=1, goles_2=1)
    g.mem[0xBE05], g.mem[0xBE06] = 0, 3
    s = juega(g, c, 45, p, lambda g: g.v("saque") == 255)
    c.sigue(g, CUADRO_A, tope=900)
    p = Piloto(g)
    while s and p.paso() != 0x91F0 and len(c.im) < 600:
        c(g)
    c.sigue(g, TECLA_A)


@escena()
def pausa_y_camara(c):
    """Con la H se para, y las teclas de moverse llevan la camara por el campo."""
    g = partido()
    p = centro(g)
    juega(g, c, 6, p)
    pulsa_h(g)
    for t in (["q"] * 9 + ["g"] * 5 + ["a"] * 16 + ["f"] * 9):
        g.cuadro(t)
        c(g)
    g.pulsa()
    pulsa_h(g)
    juega(g, c, 8, p)


def pulsa_h(g):
    """La pausa se toma al apretar, y el juego espera a que se suelte (0x9218 o 0x9DBC)."""
    g.pulsa("h")
    g.hasta_pc(0x9218, 0x9DBC)
    while not g.v("pausa") and g.hasta_pc(0x9218, 0x9DBC, CUADRO_A) == CUADRO_A:
        pass
    g.pulsa()
    g.hasta_pc(CUADRO_A)


@escena()
def abandonar(c):
    """0 y RETURN a la vez: A abandona y C sigue."""
    g = partido()
    p = centro(g)
    juega(g, c, 4, p)
    g.pulsa("0", "return")
    c.sigue(g, 0x9ED1, tope=100)
    g.pulsa()
    c.sigue(g, CUADRO_A, tope=60)
    g.pulsa("c")
    c.sigue(g, CUADRO_A, tope=200)
    g.pulsa()
    juega(g, c, 8, p)


@escena()
def cambio_de_velocidad(c):
    """La tecla 9 cambia entre las dos velocidades."""
    g = partido()
    p = centro(g)
    juega(g, c, 14, p)
    g.pulsa("9")
    c.sigue(g, 0x926C, tope=300)
    g.pulsa()
    juega(g, c, 22, p)


@escena()
def demostracion(c):
    """La demostracion: Italia contra Espania, los dos del ordenador."""
    g = Partido(cam=c)
    c(g)
    g.menu("4", PRESENTA_A)
    c.sigue(g, CUADRO_A, tope=900)
    juega(g, c, 90)


@escena("en el partido, parte = 1, goles 2 a 1 y el reloj a 0:02 (0xE3AC, 0xE3AA, 0xE382, 0xBE05)")
def campeonato(c):
    """El campeonato: el nombre, el pais, el control, una jornada y la clasificacion."""
    g = Partido(cam=c)
    g.campeonato()
    c.sigue(g, PRESENTA_A)
    g.pulsa("return")
    g.hasta_pc(0x8306)
    g.pulsa()
    c.sigue(g, LISTA, tope=100)
    g.elige(2, CUADRO_A)
    g.mem[V["parte"]], g.mem[0xBE05], g.mem[0xBE06] = 1, 0, 2
    pon(g, goles_1=2, goles_2=1)
    juega(g, c, 60)
    for _ in range(3):
        c.sigue(g, TECLA_A, tope=900)
        g.tecla()
    c.sigue(g, PRESENTA_A, tope=600)


@escena()
def redefinir_partido(c):
    g = Partido(cam=c)
    c(g)
    g.menu("3", 0x7246)
    c(g)
    g.pulsa("1")
    g.hasta_pc(0x724F)
    g.cuadros(3)
    g.pulsa()
    for t in ("m", "i", "k", "j", "l"):
        g.hasta_pc(0x7365)
        c.sigue(g, 0x7365, cada=8, tope=30)
        c(g)
        g.pulsa(t)
        g.hasta_pc(0x73CC)
        g.pulsa()
    c.sigue(g, MENU_A, tope=400)


# ================================================================= la cara B
def skills(prueba=0, dificultad=1, vidas=4, arregla=True, relleno=0):
    """En la presentacion de esa prueba. Se llega escribiendo prueba, dificultad y nivel (0x4130, 0x53AD, 0x4131)."""
    g = Skills(arregla, relleno)
    if prueba or dificultad > 1 or vidas != 4:
        g.mem[0x4130], g.mem[0x53AD], g.mem[0x4131], g.mem[0x53AE] = prueba, dificultad, dificultad, vidas
        g.z.pc = 0x4091
        g.hasta_pc(PRESENTA)
    return g


def SALTA(n):
    return "prueba = %d (0x4130), para entrar por ella" % n


class Corta(Exception):
    pass


def graba_prueba(c, g, f, hasta, cola=0, entrada=True, **k):
    """La prueba f con la camara puesta hasta que se cumpla hasta(g), y cola cuadros mas."""
    n = [None]

    def cam(g):
        c(g)
        if n[0] is None and hasta(g):
            n[0] = cola
        elif n[0] is not None:
            n[0] -= 1
        if n[0] is not None and n[0] <= 0:
            raise Corta
    if entrada:
        c.sigue(g, PRESENTA, tope=60)
    g.entra()
    try:
        f(g, cam, **k)
    except Corta:
        pass
    g.pulsa()


@escena(escala=1)
def regates(c):
    """Los 18 conos de la primera prueba, con las teclas."""
    g = skills()
    J_entra(c, g, J.regates)
    c.sigue(g, PRESENTA, tope=1500)


def J_entra(c, g, f, **k):
    c.sigue(g, PRESENTA, tope=60)
    g.pulsa("espacio")
    c.sigue(g, *(0x4913, 0x6326, 0x552B, 0x5FFD, 0x67D7))
    g.pulsa()
    f(g, c, **k)


@escena()
def cono_tirado(c):
    """Todo recto: tira los conos y no pasa ninguno."""
    g = skills()
    g.entra()
    for _ in range(45):
        g.hasta_pc(0x49CC)
        c(g)
        by, y = g.w(0xB4E0), g.w(0xB4D2)
        g.pulsa(*(["o"] if g.w(0xB4D4) > 74 else []), *(["q"] if by < y + 10 else []), *(["espacio"] if g.mem[0x4C8D] > 3 else []))
    g.pulsa()


@escena()
def balon_perdido(c):
    """Sin tocarlo a tiempo, el balon se va: se enciende el aviso y hay que volver al cono anterior."""
    g = skills()
    g.entra()
    n = 0
    while n < 150:
        s = g.hasta_pc(0x49CC, 0x4A69)
        c(g)
        n += 1
        if s == 0x4A69:
            break
        g.pulsa("q")
    c.sigue(g, 0x49CC, cada=2, tope=400)
    g.pulsa()


@escena(SALTA(1), escala=1)
def control_de_balon(c):
    """Los 25 toques, con las teclas."""
    g = skills(1)
    J_entra(c, g, J.control)
    c.sigue(g, PRESENTA, tope=1500)


@escena(SALTA(1))
def control_se_cae(c):
    g = skills(1)
    graba_prueba(c, g, J.control, lambda g: g.vidas == 3, 0, falla_en=3)
    c.sigue(g, 0x6391, tope=600)


@escena(SALTA(2))
def pase_largo(c):
    """Un pase: se ve el camino, se apunta, se carga la fuerza y el companiero marca."""
    g = skills(2)
    camino(c, g)
    J.pase(g, c)
    c.sigue(g, 0x554F, tope=200)


def camino(c, g):
    g.pulsa("espacio")
    g.hasta_pc(0x4913, 0x6326, 0x552B, 0x5FFD, 0x67D7)
    g.pulsa()
    g.hasta_pc(0x557E, 0x6070)
    c.sigue(g, 0x558C, 0x6079, cada=4, tope=1500)


@escena(SALTA(2))
def pase_malo(c):
    g = skills(2)
    camino(c, g)
    J.pase(g, c, falla=True)
    c.sigue(g, 0x554F, tope=200)


@escena(SALTA(3))
def remate(c):
    g = skills(3)
    camino(c, g)
    J.remate(g, c)
    c.sigue(g, 0x6028, tope=300)


@escena(SALTA(3))
def remate_fallado(c):
    g = skills(3)
    camino(c, g)
    J.remate(g, c, falla=True)
    c.sigue(g, 0x6028, tope=300)


@escena(SALTA(4))
def penalti_gol(c):
    g = skills(4)
    g.entra()
    J.penalti(g, c, lado=4)
    c.sigue(g, 0x6811, tope=200)


@escena(SALTA(4) + "; el balanceo del portero, a la derecha, en el cuadro del tiro (0x66A2 = 1)")
def penalti_para_portero(c):
    g = skills(4)
    g.entra()
    tira_skills(g, c, 1, 24)


@escena(SALTA(4) + "; potencia = 0 en el cuadro del tiro (0x6C69)")
def penalti_flojo(c):
    """Con la aguja abajo del todo el balon no llega."""
    g = skills(4)
    g.entra()
    tira_skills(g, c, 0, 0)


def tira_skills(g, c, balanceo, potencia):
    g.hasta_pc(0x6825)
    while g.mem[0x6AD9] != 4:
        g.pulsa("p")
        g.hasta_pc(0x6825)
        c(g)
    g.pulsa("p", "espacio")
    while g.hasta_pc(0x6825, 0x6879) != 0x6879:
        c(g)
    g.pulsa()
    g.mem[0x66A2], g.mem[0x6C69] = balanceo, potencia
    while g.hasta_pc(0xC73B, 0x6895) == 0xC73B:
        c(g)
    c.sigue(g, 0x6811, tope=200)


@escena(SALTA(4) + ". Es la cinta tal cual, con la memoria a cero al encender: el portero sale roto al balancearse y el juego se cuelga al estirarse el portero "
        "a la derecha. En la cola se fuerza el balanceo (0x66A2 = 1)")
def cinta_sin_arreglar(c):
    """No se compara con lo dibujado desde el momento en que se rompe."""
    g = skills(4, arregla=False)
    g.entra()
    cam = lambda: (c.im.append(g.indices().copy()), c.t.append(g.ciclos))
    for _ in range(40):
        g.hasta_pc(0x6825)
        cam()
        g.pulsa("p")
    g.pulsa("p", "espacio")
    while g.hasta_pc(0x6825, 0x6879) != 0x6879:
        cam()
    g.pulsa()
    g.mem[0x66A2], g.mem[0x6C69] = 1, 24
    try:
        for _ in range(30):
            if g.hasta_pc(0xC73B, 0x6895, tope=4_000_000) != 0xC73B:
                break
            cam()
    except (RuntimeError, IndexError, AssertionError):
        pass
    for _ in range(6):
        g.li = None
        g.instrucciones(400_000)
        try:
            cam()
        except AssertionError:
            break


@escena("vidas = 1 y puntos = 7.200 (0x53AE, 0x4135), en la prueba 1 (0x4130)")
def fin_y_record(c):
    """Se acaban las vidas, los puntos entran en la lista y se escribe el nombre."""
    g = skills(1, vidas=1)
    g.mem[0x4135], g.mem[0x4136] = 7200 & 255, 7200 >> 8
    graba_prueba(c, g, J.control, lambda g: g.vidas == 0, 0, entrada=False, falla_en=2)
    del c.im[:-6], c.t[:-6]
    c.sigue(g, 0xBE43, tope=1500)
    for t in ("m", "i", "c", "h", "e", "l", "return"):
        g.pulsa(t)
        g.hasta_pc(0xBE4D)
        g.cuadros(2)
        g.pulsa()
        c.sigue(g, 0xBE43, 0x4230, cada=4, tope=12)
    c.sigue(g, 0xBF17, tope=60)
    c.sigue(g, 0xBF17, tope=60)


@escena("prueba = 4 y aciertos (0x4130, 0x5FEE): se entra en la cuenta de puntos con 7 goles")
def cuenta_de_puntos(c):
    g = skills(4)
    g.mem[0x5FEE] = 7
    g.z.pc = ACABADA
    c.sigue(g, PRESENTA, tope=900)


@escena()
def truco_fafulin(c):
    """FAFULIN FAFULON en la presentacion: la prueba, superada con 20 aciertos."""
    g = skills()
    c.sigue(g, PRESENTA, tope=60)
    for i, t in enumerate(J_TRUCO):
        g.pulsa("espacio" if t == " " else t)
        c.sigue(g, 0x42D8 if i < len(J_TRUCO) - 1 else 0x42F1, tope=60)
        g.pulsa()
        c.sigue(g, PRESENTA if i < len(J_TRUCO) - 1 else ACABADA, tope=60)
    c.sigue(g, PRESENTA, tope=1500)


J_TRUCO = "fafulin fafulon"


@escena()
def redefinir_pruebas(c):
    g = Skills.__new__(Skills)
    from partida import Espejo
    Espejo.__init__(g, "b")
    g.cam = None
    g.hasta_pc(TITULO_B)
    c(g)
    g.pulsa("3")
    g.hasta_pc(0x47C9)
    g.pulsa()
    for t in ("w", "s", "n", "m", "return", "z"):
        g.hasta_pc(0x4815)
        c.sigue(g, 0x4815, cada=8, tope=30)
        g.pulsa(t)
        g.hasta_pc(0x483B)
        g.pulsa()
    c.sigue(g, 0xBF0F, tope=300)
    g.pulsa("espacio")
    g.hasta_pc(0xBF16)
    g.pulsa()
    c.sigue(g, TITULO_B, tope=100)


@escena(escala=1)
def pruebas_enteras(c):
    """Las cinco pruebas del primer nivel seguidas, con las teclas y sin tocar nada."""
    g = Skills()
    for k in range(5):
        c.sigue(g, PRESENTA, tope=60)
        g.entra()
        J.TODAS[k](g, c)
        c.sigue(g, PRESENTA, tope=1500)


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    jr = os.path.join(d, "..", "..", "escenas.json")
    todo = {}
    if os.path.exists(jr):
        with open(jr, encoding="utf-8") as f:
            todo = json.load(f)
    for n in sys.argv[2:] or list(ESCENAS):
        f, memoria, escala = ESCENAS[n]
        c = Camara()
        f(c)
        k, s = c.guarda(os.path.join(d, n + ".gif"), escala)
        todo[n] = {"que": (f.__doc__ or "").strip(), "memoria": memoria, "imagenes": k, "segundos": round(s, 1), "comparadas": c.miradas, "distintas": c.malas}
        print("%-24s %4d imagenes %6.1f s %6d KB  comparadas %4d, distintas %d" % (n, k, s, os.path.getsize(os.path.join(d, n + ".gif")) // 1024, c.miradas, c.malas), flush=True)
        with open(jr, "w", encoding="utf-8", newline="\n") as h:
            json.dump(todo, h, indent=1, ensure_ascii=False)


if __name__ == "__main__":
    main()
