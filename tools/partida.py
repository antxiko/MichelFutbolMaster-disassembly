#!/usr/bin/env python3
"""Las dos caras jugadas con las teclas en el emulador (tools/maquina.py), y al lado lo mismo dibujado desde la cinta (tools/pintor.py).

Espejo ejecuta el juego y, cada vez que el juego pinta algo (una pieza, una letra, el campo, un dibujo, un volcado), lo repite con el pintor
en otra pantalla. Del juego solo toma que pinta y donde. mira() cuenta los puntos distintos entre las dos.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from maquina import CUADRO, HZ, Maquina, TECLA  # noqa: E402,F401

ORDENES = {
    "a": {0xC313: "borra", 0xC341: "enciende", 0xC352: "apaga", 0xBFE3: "hueco", 0xC033: "pieza", 0xC6D9: "letra", 0xCB1E: "prepara", 0xCB34: "monta",
          0xCC87: "dibujo", 0xCEA7: "vuelca"},
    "b": {0xBC74: "borra", 0xBCA2: "enciende", 0xBCB5: "apaga", 0xB98A: "hueco", 0xB9E4: "pieza", 0xBA4A: "colores", 0xBFBE: "letra", 0x4EA5: "byte",
          0xC384: "prepara", 0xC39A: "monta", 0x52C5: "guarda_campo", 0x52D1: "compone", 0xC4D9: "dibujo", 0xC6E4: "vuelca"}}
P1 = {"a": 0xE204, "b": 0xC9D2}
_INICIO = {}


class Espejo(Maquina):
    """arregla (solo la cara B): los 48 bytes que no trae la cinta y la pila fuera de los dibujos, como si el cargador no llevara el CLEAR. Se
    hace al acabar la carga, antes de arrancar el juego; despues no se toca nada."""

    def __init__(self, cara, arregla=True, relleno=0):
        self.cara, self.li = cara, None
        k = (cara, arregla, relleno if isinstance(relleno, int) else hash(relleno))
        super().__init__(relleno)
        if k not in _INICIO:
            if cara == "b" and arregla:
                self.carga(cara, 0xDB47)               # todo cargado: falta traer skil1 y arrancar
                self.z.sp = 0xF000
                self.mem[0x87D0:0x8800] = F.lo_que_falta(F.B)
                self.hasta_pc(0x4000)
            else:
                self.carga(cara)
            _INICIO[k] = self.guarda()
        self.vuelve(_INICIO[k])
        self.pulsa()
        self.sonido()
        self.li, self.bu = P.Lienzo(cara), P.Bufer(cara)
        self.fotos = None

    # ---------------------------------------------------------------- el espejo
    def hasta_pc(self, *pcs, tope=400_000_000):
        if self.li is None:
            return super().hasta_pc(*pcs, tope=tope)
        o = ORDENES[self.cara]
        while True:
            p = super().hasta_pc(*pcs, *o, tope=tope)
            if p in o:
                getattr(self, "_" + o[p])()
            if p in pcs:
                return p

    def p(self, n):
        """El parametro n (1 a 8) que se pasan las rutinas."""
        return self.w(P1[self.cara] + 2 * (n - 1))

    def _borra(self):
        self.li.borra()

    def _enciende(self):
        self.li.enc = True

    def _apaga(self):
        self.li.enc = False

    def _hueco(self):
        if self.cara == "b":
            self.li.hueco(self.p(1), self.p(5) & 255, self.p(6) & 255)
        else:
            self.li.hueco(self.p(1), self.p(5) & 255, self.p(6) & 127)

    def _pieza(self):
        if self.cara == "b":
            self.li.pieza(self.p(1), self.origen(self.p(2)), self.p(5) & 255, self.p(6) & 255)
            return
        a = self.p(6) & 255
        (self.li.pieza_con_colores if a & 128 else self.li.pieza)(self.p(1), self.p(2), self.p(5) & 255, a & 127)

    @staticmethod
    def origen(d):
        """Los dibujos del marco de las pruebas se leen de donde los deja 0x400A; en la cinta estan 0x1260 antes."""
        return d - 0x1260 if d >= 0xDC9A else d

    def _colores(self):
        self.li.atributos(self.p(1), self.origen(self.z.h << 8 | self.z.l), self.z.b, self.z.c)

    def _letra(self):
        c, pos, col, dob = self.z.a, *((0xB820, 0xB81F, 0xB822) if self.cara == "a" else (0xB8C0, 0xB8BF, 0xB8FF))
        if c not in (7, 8, 9, 13):
            self.li.letra(c, self.mem[pos], self.mem[pos + 1], self.mem[col], bool(self.mem[dob] & 1))

    def _byte(self):
        d, v = self.z.h << 8 | self.z.l, self.z.a
        t = self.li.pat if d < 0x2000 else self.li.col
        d &= 0x1FFF
        t[(d >> 8) * 8 + (d & 7), d >> 3 & 31] = v

    def _prepara(self):
        self.bu.prepara(self.p(1), self.p(2), self.p(3) & 255)

    def _monta(self):
        self.bu.monta(self.p(1), self.p(2))

    def _guarda_campo(self):
        self.bu.guarda()

    def _compone(self):
        self.bu.compone(self.w(0x52A9))

    def _dibujo(self):
        s = lambda v: v - 65536 if v > 32767 else v
        self.bu.pon(s(self.p(1)), s(self.p(2)), F.Dibujo(F.MEM[self.cara], self.p(3)), self.p(4) & 255)

    def _vuelca(self):
        self.bu.vuelca(self.li)

    def mira(self):
        """Puntos distintos entre el juego y lo dibujado."""
        return int((self.li.puntos() != self.indices()).sum())

    # ---------------------------------------------------------------- jugar
    def cuadros(self, n):
        """Deja pasar n interrupciones."""
        for _ in range(n):
            self.hasta_pc({"a": 0xC304, "b": 0xBC61}[self.cara])

    def toca(self, *t, dura=6, suelta=6):
        """Aprieta, espera y suelta, contando cuadros."""
        self.pulsa(*t)
        self.cuadros(dura)
        self.pulsa()
        self.cuadros(suelta)


# ------------------------------------------------------------------ la cara B
PRESENTA, TITULO_B, ACABADA, VOLCADO_B = 0x4272, 0x4033, 0x40A9, 0xC73B
PRUEBAS = (0x4913, 0x6326, 0x552B, 0x5FFD, 0x67D7)       # regates, control, pase, remates, penaltis
CUADRO_PRUEBA = (0x49CC, 0x638E, 0x558C, 0x6079, 0x6825)
TRUCO = "fafulin fafulon"


class Skills(Espejo):
    """La cara B: en la presentacion de la primera prueba, tras apretar la 0."""

    def __init__(self, arregla=True, relleno=0, cam=None):
        super().__init__("b", arregla, relleno)
        self.cam = cam
        self.hasta_pc(TITULO_B)
        self.foto()
        self.cuadros_sueltos(0)
        self.pulsa("0")
        self.hasta_pc(0x4078)
        self.pulsa()
        self.hasta_pc(PRESENTA)
        self.foto()

    def cuadros_sueltos(self, n):
        pass

    def foto(self):
        if self.cam:
            self.cam(self)

    vidas = property(lambda s: s.mem[0x53AE])
    prueba = property(lambda s: s.mem[0x4130])
    aciertos = property(lambda s: s.mem[0x5FEE])
    puntos = property(lambda s: s.w(0x4135))

    def truco(self):
        """Escribe FAFULIN FAFULON en la presentacion: la prueba queda hecha con 20 aciertos. Sigue hasta la presentacion siguiente."""
        for i, c in enumerate(TRUCO):
            self.pulsa("espacio" if c == " " else c)
            self.hasta_pc(0x42D8 if i < len(TRUCO) - 1 else 0x42F1)
            self.pulsa()
            self.hasta_pc(PRESENTA if i < len(TRUCO) - 1 else ACABADA)
        self.hasta_pc(PRESENTA)

    def entra(self):
        """Cualquier tecla que no sea la F: a jugar."""
        self.pulsa("espacio")
        self.hasta_pc(PRUEBAS[self.prueba])
        self.pulsa()

    def hasta_la_prueba(self, n):
        while self.prueba != n:
            self.truco()
        self.entra()


# ------------------------------------------------------------------ la cara A
MENU_A, LISTA, PAIS, PRESENTA_A, CUADRO_A, PIDE_NOMBRE = 0x6F4D, 0x70A5, 0x8C8E, 0x815A, 0x947A, 0xC55D
TECLA_A = 0xC641                                       # espera_tecla, ya sin ninguna pulsada
V = {}
with open(os.path.join(F.RAIZ, "src", "variables_a.txt"), encoding="utf-8") as _f:
    for _ln in _f:
        if _ln.startswith("0x"):
            V[_ln.split()[1]] = int(_ln.split()[0], 16)


class Partido(Espejo):
    """La cara A, en el menu principal."""

    def __init__(self, relleno=0, cam=None):
        super().__init__("a", True, relleno)
        self.cam = cam
        self.hasta_pc(MENU_A)
        self.foto()

    def foto(self):
        if self.cam:
            self.cam(self)

    def v(self, n):
        """El valor de una variable (src/variables_a.txt)."""
        x = self.w(V[n])
        return x - 65536 if x > 32767 else x

    def menu(self, tecla, *sitios):
        """Una opcion del menu principal, hasta el primer sitio donde el juego espera algo."""
        self.pulsa(tecla)
        self.hasta_pc(0x6F56, 0x6F65, 0x6F79, 0x6F8D, 0x6F9F)
        self.cuadros(2)
        self.pulsa()
        return self.hasta_pc(*(sitios or (LISTA, PAIS)))

    def elige(self, n, *sitios):
        """En una lista de numeros o de nombres: espacio hasta el valor n y RETURN."""
        self.foto()
        while self.v("i") != n:
            self.pulsa("espacio")
            self.hasta_pc(0x7166)
            self.cuadros(2)
            self.pulsa()
            self.hasta_pc(LISTA)
            self.foto()
        self.cuadros(20)
        self.foto()
        self.pulsa("return")
        self.hasta_pc(0x70DF)
        self.cuadros(2)
        self.pulsa()
        return self.hasta_pc(*(sitios or (LISTA, PAIS, PRESENTA_A, CUADRO_A)))

    def pais(self, n, *sitios):
        """Espacio hasta que el cursor vaya al pais n; al llegar, RETURN."""
        while True:
            self.hasta_pc(PAIS)
            self.foto()
            if self.v("en_camino") == 0:
                if self.v("pais") == n:
                    break
                self.pulsa("espacio")
                self.hasta_pc(0x8CA1)
                self.pulsa()
        self.pulsa("return")
        self.hasta_pc(0x8CF0)
        self.foto()
        self.cuadros(2)
        self.pulsa()
        return self.hasta_pc(*(sitios or (LISTA, PRESENTA_A, 0x7604)))

    def empieza(self, minutos=2):
        """Desde la presentacion del partido: RETURN, los minutos de cada parte y al campo."""
        self.foto()
        self.pulsa("return")
        self.hasta_pc(0x8306)
        self.pulsa()
        self.hasta_pc(LISTA)
        self.cuadros(4)
        return self.elige(minutos, CUADRO_A)

    def amistoso(self, a=3, b=0, control=1, dificultad=1, minutos=2):
        """Un jugador: su pais, su control, el rival y la dificultad."""
        self.menu("1")
        self.pais(a)
        self.elige(control)
        self.pais(b)
        self.elige(dificultad)
        return self.elige(minutos, CUADRO_A)

    def dos_jugadores(self, a=3, b=0, control_a=1, control_b=2, minutos=2):
        self.menu("2")
        self.pais(a)
        self.elige(control_a)
        self.pais(b)
        self.elige(control_b)
        return self.elige(minutos, CUADRO_A)

    def escribe(self, t):
        """Un nombre, letra a letra, y RETURN (0xC54C)."""
        for c in list(t) + ["\r"]:
            self.hasta_pc(PIDE_NOMBRE)
            self.cuadros(3)
            self.foto()
            self.pulsa({" ": "espacio", "\r": "return"}.get(c, c.lower()))
            self.hasta_pc(0xC567)
            self.cuadros(2)
            self.pulsa()
            self.cuadros(2)

    def campeonato(self, nombres=(("MICHEL", 3),)):
        """Hasta que empieza la primera jornada: cuantos juegan, y de cada uno su nombre, su pais y su control."""
        self.menu("0")
        self.elige(len(nombres), PIDE_NOMBRE)
        for i, (n, p) in enumerate(nombres):
            self.escribe(n)
            self.pais(p)
            self.elige(1 + i % 4, 0x7604)
            self.foto()
            self.pulsa("s")
            self.hasta_pc(0x763A)
            self.cuadros(3)
            self.pulsa()
            if i + 1 < len(nombres):
                self.hasta_pc(PIDE_NOMBRE)

    def espera(self):
        """Corre hasta el siguiente sitio donde el juego espera una tecla o pinta un cuadro."""
        return self.hasta_pc(MENU_A, LISTA, PRESENTA_A, CUADRO_A, TECLA_A, 0x82DF)

    def tecla(self, t="espacio"):
        """Una pausa de las que se quitan con cualquier tecla (0xC63A)."""
        self.cuadros(3)
        self.pulsa(t)
        self.hasta_pc(0xC648)
        self.pulsa()
        self.cuadros(3)

    def jugador(self, equipo, n):
        """(linea, columna, dibujo, accion, cuadro) del jugador n de un equipo, de su ficha."""
        d = (0xE164 if equipo == 1 else 0xE1B4) + 16 * (n - 1)
        return self.w(d), self.mem[d + 2], self.mem[d + 3], self.mem[d + 9], self.mem[d + 7]

    def cuadro(self, *teclas):
        """Un cuadro del partido con esas teclas. Devuelve donde ha parado: 0x947A, o el final."""
        self.pulsa(*teclas)
        return self.hasta_pc(CUADRO_A, 0x91F0, 0x90DB)


MANDOS_1 = {8: "q", 4: "a", 2: "f", 1: "g", 16: "espacio"}


class Piloto:
    """Lleva al equipo del jugador con las teclas. Mira lo mismo que mira el ordenador del juego (0xB567): donde esta el balon, quien lo
    tiene y donde esta el portero; y decide con las reglas del listado: 0xB1AE (la fuerza), 0xAB85 (lo que para el portero) y 0x9B20 (los palos)."""

    def __init__(self, g, equipo=None):
        self.g, self.carga, self.teclas = g, 0, MANDOS_1

    def mio(self):
        """En que campo juega el equipo de la persona: el que no lleva el ordenador."""
        return 2 if self.g.v("maquinas") & 1 else 1

    def mandos(self):
        g, e = self.g, self.mio()
        arriba = e == 1
        frente, atras = (8, 4) if arriba else (4, 8)
        act = g.mem[V["activo_1"] if arriba else V["activo_2"]]
        by, bx = g.v("balon_y"), g.v("balon_x") & 255
        if g.v("saca") == e or g.v("lo_tiene_portero") == e:
            self.carga += 1                                    # saca largo hacia delante: 8 cuadros de boton y soltar
            lado = 2 if bx > 88 else 1
            return frente | lado | (16 if 2 < self.carga % 10 < 8 else 0)
        if not 1 <= act <= 5:
            return 0
        y, x, _d, accion, _c = g.jugador(e, act)
        meta = 30 if arriba else 450
        falta = abs(y - meta)
        if g.v("dueno") == e:
            px = g.v("portero_2" if arriba else "portero_1") & 255
            if falta < 78 and 60 < x < 116:
                self.carga += 1
                # recto si el portero no llega a tapar; si no, hacia el otro lado
                d = frente if abs(px + 2 - x) > 9 and 74 < x < 102 else frente | (1 if x < 88 else 2)
                return d | (16 if self.carga < 5 else 0)
            self.carga = 0
            m = frente
            if falta < 170:
                m |= 1 if x < 80 else 2 if x > 96 else 0
            return m
        self.carga = max(0, self.carga - 1) if g.v("dueno") == 0 else self.carga
        m = 0
        dy, dx = by + (0 if arriba else 0) - y, bx - x
        if abs(dy) > 4:
            m |= 4 if dy > 0 else 8
        if abs(dx) > 2:
            m |= 1 if dx > 0 else 2
        if g.v("dueno") == 3 - e and abs(dy) < 22 and abs(dx) < 11:
            self.t = getattr(self, "t", 0) + 1
            return m | (16 if self.t % 3 else 0)
        return m

    def paso(self):
        m = self.mandos()
        s = self.g.cuadro(*[t for b, t in self.teclas.items() if m & b])
        if s != CUADRO_A:
            self.g.pulsa()
        return s
