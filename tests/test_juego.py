"""Lo que cuenta el informe, ejecutado: las dos cintas cargadas con la BIOS de un MSX1 y el juego en marcha (tools/partida.py). Donde se fuerza un
estado, se escriben las variables que dice el listado. Necesita numpy, PIL, gcc y la BIOS (MSX_BIOS): sin ella, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import jugadas as J  # noqa: E402
from partida import ACABADA, CUADRO_A, PRESENTA, PRESENTA_A, TITULO_B, V, Espejo, Partido  # noqa: E402

CUELGA = 4_000_000


class Dibujado(unittest.TestCase):
    """Lo dibujado desde las cintas contra la VRAM. tools/coteja.py lo hace con todas las escenas."""

    def test_pantallas_de_carga(self):
        self.assertEqual([coteja.portada(c) for c in "ab"], [0, 0])

    def test_escenas(self):
        for n in ("menu_y_pais", "gol", "penalti", "campeonato", "control_de_balon", "pase_largo", "remate", "penalti_gol", "fin_y_record"):
            k, malas = coteja.escena(n)
            self.assertGreater(k, 10, n)
            self.assertEqual(malas, 0, n)


class CintaDeLasPruebas(unittest.TestCase):
    """Los dos fallos de la cara B, con la cinta tal cual."""

    def penalti(self, relleno, arregla):
        """El portero, a la derecha y el tiro al extremo: True si el tiro acaba."""
        g = E.skills(4, arregla=arregla, relleno=relleno)
        g.entra()
        g.hasta_pc(0x6825)
        while g.mem[0x6AD9] != 4:
            g.pulsa("p")
            g.hasta_pc(0x6825)
        g.pulsa("p", "espacio")
        g.hasta_pc(0x6879)
        g.pulsa()
        g.mem[0x66A2], g.mem[0x6C69] = 1, 24
        if not arregla:
            g.li = None
        try:
            g.hasta_pc(0x6895, tope=CUELGA)
        except (RuntimeError, IndexError, AssertionError):
            return False
        return True

    def test_se_cuelga_con_la_memoria_a_cero(self):
        self.assertFalse(self.penalti(0, False))

    def test_no_se_cuelga_con_la_memoria_a_uno(self):
        self.assertTrue(self.penalti(255, False))

    def test_con_los_48_bytes_no_se_cuelga(self):
        self.assertTrue(self.penalti(0, True))

    def test_la_pila_del_cargador_pisa_26_bytes(self):
        g = Espejo("b", arregla=False)
        m = F._memoria("b")
        malos = [a for a in range(0x7000, 0x87D0) if g.mem[a] != m[a]]
        self.assertTrue(malos and 0x8199 <= malos[0] and malos[-1] <= 0x81B2, [hex(a) for a in malos])
        d = 0x7CA4 + F.palabra(m, 0x7C3E + 2 * 34)
        self.assertTrue(d <= malos[0] and malos[-1] < d + 2 + m[d] * m[d + 1])
        g = Espejo("b")
        self.assertEqual([a for a in range(0x7000, 0x8800) if g.mem[a] != F.B[a]], [])


class CintaDelPartido(unittest.TestCase):
    def test_memoria_sucia(self):
        """0xC1E9 borra cinco bytes: con 0xFF en la RAM, el campeonato apunta el pais y el control del jugador en otro sitio."""
        t = []
        for r in (0, 255):
            g = Partido(relleno=r)
            g.campeonato()
            g.hasta_pc(PRESENTA_A)
            t.append(g.indices().copy())
        self.assertTrue((t[0] != t[1]).any())


class Pruebas(unittest.TestCase):
    def test_puntos_por_acierto(self):
        """Los aciertos por lo que vale cada uno (0x44D1), y la siguiente prueba; tras la quinta, un nivel mas y la dificultad se queda en 3."""
        for d in (1, 2, 3):
            for p in range(5):
                g = E.skills(p, dificultad=d)
                g.mem[0x5FEE], g.mem[0x4135], g.mem[0x4136] = 7, 0, 0
                g.z.pc = ACABADA
                g.hasta_pc(PRESENTA)
                self.assertEqual(g.puntos, 7 * F.VALE[d - 1][p], (d, p))
                self.assertEqual((g.prueba, g.mem[0x4131], g.mem[0x53AD]), (p + 1, d, d) if p < 4 else (0, d + 1, min(3, d + 1)))

    def test_lo_que_pide_cada_prueba(self):
        """Lo que hace falta para seguir, en cada dificultad (0x5529)."""
        pide = []
        for d in (1, 2, 3):
            f = []
            for p, pc in enumerate((0x49CC, 0x638E, 0x558C, 0x6079, 0x6825)):
                g = E.skills(p, dificultad=d)
                g.entra()
                g.hasta_pc(pc)
                f.append(g.mem[0x5529])
            pide.append(f)
        self.assertEqual(pide, [[15, 25, 4, 8, 6], [15, 30, 4, 9, 8], [15, 35, 5, 9, 9]])

    def test_truco(self):
        g = E.skills()
        g.mem[0x53AE] = 2
        g.truco()
        self.assertEqual((g.prueba, g.puntos, g.vidas), (1, 20 * 35, 4))

    def test_escape_vuelve_al_titulo(self):
        for p in (0, 2, 4):
            g = E.skills(p)
            g.entra()
            g.cuadros(20)
            g.pulsa("esc")
            g.hasta_pc(0xC1FA)
            g.pulsa()
            g.hasta_pc(TITULO_B, tope=CUELGA * 5)

    def test_la_6_para_y_la_9_sigue(self):
        g = E.skills(0)
        g.entra()
        g.hasta_pc(0x49CC)
        g.pulsa("6")
        g.hasta_pc(0x5FF5)
        g.pulsa()
        with self.assertRaises(RuntimeError):
            g.hasta_pc(0x49CC, tope=CUELGA)
        g.pulsa("9")
        g.hasta_pc(0x5FFC)
        g.hasta_pc(0x49CC)

    def test_la_tecla_16_salta_el_control(self):
        g = E.skills(1)
        g.entra()
        g.hasta_pc(0x638E)
        g.pulsa(16)
        g.hasta_pc(0x63C0)
        g.pulsa()
        g.hasta_pc(PRESENTA)
        self.assertEqual((g.prueba, g.vidas), (2, 4))

    def test_tabla_de_penaltis(self):
        """Los cinco sitios por los cinco del portero: con la aguja a 0 nunca es gol, y a 24 para solo si acierta el sitio."""
        base = E.skills(4)
        base.entra()
        base.hasta_pc(0x6825)
        base.li = None
        f = base.guarda()
        for potencia in (0, 24, 40):
            for lado in range(5):
                for portero in range(5):
                    base.vuelve(f)
                    base.pulsa("espacio")
                    base.hasta_pc(0x6879)
                    base.pulsa()
                    base.mem[0x6C69], base.mem[0x6AD9] = potencia, lado
                    base.hasta_pc(0x68FD)
                    s = base.hasta_pc(0x69CC)
                    self.assertEqual(s, 0x69CC)
                    while True:
                        base.mem[0x6A74], base.mem[0x6AD9], base.mem[0x6C69] = portero, lado, potencia
                        if base.hasta_pc(0x69CC, 0x6895) == 0x6895:
                            break
                    gol = potencia >= 8 and portero != lado
                    self.assertEqual(bool(base.mem[0x6A75]), gol, (potencia, lado, portero))


class ElPartido(unittest.TestCase):
    def al_palo(self, dificultad, x, cae):
        """Un tiro del ordenador que da por dentro en un palo de la porteria de abajo. Devuelve si acaba en gol."""
        g = Partido()
        g.amistoso(dificultad=dificultad)
        E.centro(g)
        E.pon(g, saca=0, dueno=0, en_vuelo=1, ultimo_equipo=2, balon_y=450, balon_x=x, antes_y=450, antes_x=x, cae_y=470, cae_x=cae, rumbo_balon=4 | 2,
              vuelo=0xB8B7, camara_y=340, camara_x=20)
        for i in range(1, 6):
            E.pon_jugador(g, 1, i, 200, 30 * i)
            E.pon_jugador(g, 2, i, 220, 30 * i)
        for _ in range(8):
            g.cuadro()
        return g.v("gol") == 2

    def test_el_palo_ayuda_al_ordenador(self):
        """0x9B95: con dificultad 4 o menos rebota; con 5 o mas, entra."""
        self.assertEqual([self.al_palo(d, 68, 62) for d in (1, 4, 5, 7)], [False, False, True, True])

    def test_segundos_de_verdad(self):
        """La interrupcion cuenta cuadros (0xBE07) y cada 50 es un segundo; se mira una vez por cuadro del juego y lo que sobra no se pierde."""
        g = Partido()
        g.amistoso()
        E.centro(g)
        t0, vistos = g.mem[0xBE06], []
        for k in range(1, 1100):
            g.cuadros(1)
            if g.mem[0xBE06] != t0:
                vistos.append(k)
                t0 = g.mem[0xBE06]
        self.assertGreaterEqual(len(vistos), 20)
        self.assertAlmostEqual((vistos[-1] - vistos[0]) / (len(vistos) - 1), 50, delta=0.5)

    def test_la_prorroga_se_acaba_al_marcar(self):
        g = Partido()
        g.amistoso()
        E.centro(g)
        E.pon(g, hay_prorroga=1, parte=1, goles_1=1, goles_2=1)
        g.mem[0xBE05], g.mem[0xBE06] = 0, 1
        n = 0
        while not g.v("en_prorroga"):
            self.assertEqual(g.hasta_pc(CUADRO_A, 0x91F0), CUADRO_A)
            n += 1
            self.assertLess(n, 200)
        g.hasta_pc(CUADRO_A)
        g.mem[V["goles_1"]] = 2
        g.z.pc = 0x9076
        self.assertEqual(g.hasta_pc(0x91F0, 0x908B), 0x91F0)

    def test_empate_sorteado_en_eliminatoria(self):
        """0x8554: si empatan, un gol de regalo para el primero. Fuera de las eliminatorias, no."""
        for elim, a in ((1, 3), (0, 2)):
            g = Partido()
            E.pon(g, eliminatoria=elim, es_la_final=0, goles_a=2, goles_b=2)
            g.z.pc = 0x8554
            g.hasta_pc(0x8574)
            self.assertEqual((g.v("goles_a") & 255, g.v("goles_b") & 255), (a, 2))

    def test_un_partido_entero(self):
        """Cuatro minutos con las teclas, sin tocar la memoria."""
        k, malas = coteja.escena("partido_entero")
        self.assertEqual(malas, 0)
        self.assertGreater(k, 900)


class CincoPruebas(unittest.TestCase):
    def test_el_primer_nivel_con_las_teclas(self):
        _g, r = J.partida(1, avisa=lambda t: None)
        self.assertEqual([(p, ac, vi, mal) for _n, p, ac, vi, _pt, mal in r], [(0, 18, 4, 0), (1, 25, 4, 0), (2, 4, 4, 0), (3, 10, 4, 0), (4, 7, 4, 0)])
        self.assertEqual(18 * 35 + 25 * 25 + 4 * 60 + 10 * 40 + 7 * 75, 2420)


if __name__ == "__main__":
    unittest.main()
