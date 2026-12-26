"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
from modulos import MODULOS  # noqa: E402

A, B = F.A, F.B


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


def org(m):
    return int(re.search(r"^ORG_%s\s*= (0x\w+)" % m, lee("Makefile"), re.M).group(1), 16)


def instrucciones(m):
    return [x for x in lee("src", m + ".asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        """Cada byte es codigo trazado o esta en un bloque de datos con su nota."""
        for m in MODULOS:
            o, n = org(m), len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - o:b - o] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    a, b = max(a, o), min(b, o + n)
                    hecho[a - o:b - o] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_segunda_linea(self):
        for m in MODULOS:
            self.assertTrue(lee("src", m + ".asm").splitlines()[1].startswith("; MICHEL FUTBOL MASTER - MSX (Dinamic) - "), m)

    def test_no_sobra_ningun_listado(self):
        self.assertEqual(sorted(os.path.basename(f)[:-4] for f in glob.glob(os.path.join(RAIZ, "src", "*.asm"))), sorted(MODULOS))

    def test_comentarios(self):
        for m, minimo in (("partido", 50), ("pruebas", 50), ("programa", 46)):
            ins = instrucciones(m)
            con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
            self.assertGreaterEqual(100 * len(con) / len(ins), minimo, m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in MODULOS:
            self.assertEqual(re.findall(r"call [Ll]_?[0-9a-fA-F]{4}\b", lee("src", m + ".asm")), [], m)

    def test_nada_de_otros_juegos(self):
        """Ni nombres de los desensamblados de donde viene la maquinaria, ni el MSX con el nombre de otra cosa."""
        malos = ["asp" + "ar", "after" + "war", "after the " + "war", "army " + "moves", "mega" + "nova", "phan" + "tis", "fred" + "dy", "hun" + "dra", "nona" + "med",
                 "dus" + "tin", "gree" + "nshot", "arke" + "os", "true" + "no", "navy " + "moves", "basket" + "exec", "circu" + "ito", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and os.path.basename(f) not in ("make_web.py", "estilo_web.py", "jekyll.py"):       # las tres son de la web
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotIn(x, t, os.path.basename(f))


class Cintas(unittest.TestCase):
    def test_las_dos_caras_llevan_la_misma_portada(self):
        self.assertEqual(F.BINES["a"]["scr"], F.BINES["b"]["scr"])

    def test_faltan_48_bytes(self):
        """skil1 acaba en 0x87CF y skill2 empieza en 0x8800; el dibujo 40 tiene la cabecera en medio."""
        crudos = F._memoria("b")
        self.assertEqual(bytes(crudos[0x87D0:0x8800]), bytes(48))
        d = 0x7CA4 + F.palabra(B, 0x7C3E + 80)
        self.assertTrue(0x87D0 <= d < 0x8800)
        self.assertEqual((crudos[d], crudos[d + 1]), (0, 0))

    def test_los_48_salen_de_la_propia_cinta(self):
        """Los dibujos 39 y 40 son el 42 y el 37 en un espejo: los bytes que si trae la cinta coinciden."""
        crudos, vistos = F._memoria("b"), 0
        for malo, bueno in ((39, 42), (40, 37)):
            o, p = F.dibujo("grande", bueno), 0x7CA4 + F.palabra(B, 0x7C3E + 2 * malo)
            d = bytes([o.alto, o.bytes]) + b"".join(F._reves(a) + F._reves(b) for a, b in zip(o.puntos, o.mascara))
            for i, v in enumerate(d):
                if not 0x87D0 <= p + i < 0x8800:
                    self.assertEqual(crudos[p + i], v, hex(p + i))
                    vistos += 1
        self.assertGreater(vistos, 100)

    def test_cabeceras_de_los_dibujos(self):
        """La mitad de cada linea es dibujo y la otra mitad, mascara; menos en cinco del partido, del 45 al 49, que estan vacios."""
        for t in F.TABLAS:
            raros = []
            for n in range(F.TABLAS[t][3]):
                d = F.dibujo(t, n)
                self.assertTrue(0 < d.alto <= 80 and 0 < d.bytes <= 40, (t, n, d.alto, d.bytes))
                if d.bytes % 2:
                    raros.append(n)
            self.assertEqual(raros, [45, 46, 47, 48, 49] if t == "partido" else [], t)


class Datos(unittest.TestCase):
    def test_paises_y_plantillas(self):
        self.assertEqual(len(F.PAISES), 8)
        self.assertEqual([len(p) for p in F.PLANTILLAS], [6] * 8)
        self.assertEqual(len({x for p in F.PLANTILLAS for x in p}), 48)

    def test_calendario(self):
        """Tres jornadas; en cada una juegan los ocho, y dentro de cada grupo de cuatro todos contra todos."""
        parejas = set()
        for j in F.CALENDARIO:
            self.assertEqual(sorted(x for p in j for x in p), list(range(8)))
            parejas |= {tuple(sorted(p)) for p in j}
        self.assertEqual(len(parejas), 12)
        grupos = {frozenset({x} | {y for p in parejas for y in p if x in p}) for x in range(8)}
        self.assertEqual([len(g) for g in grupos], [4, 4])

    def test_lo_que_vale_cada_acierto(self):
        self.assertEqual(F.VALE, [[35, 25, 60, 40, 75], [50, 40, 75, 55, 100], [65, 55, 100, 75, 125]])

    def test_records(self):
        self.assertEqual(F.RECORDS[0][0], 8000)
        self.assertEqual([v for v, _n in F.RECORDS], sorted((v for v, _n in F.RECORDS), reverse=True))

    def test_saques(self):
        for n in range(1, 29):
            uno, dos, activos = F.formacion(n)
            self.assertEqual((len(uno), len(dos), len(activos)), (5, 5, 2))
        # el que saca un corner esta junto a la linea contraria; el que saca de puerta, en su area
        self.assertEqual([F.formacion(n)[1][F.formacion(n)[2][1] - 1] for n in (4, 5)], [(448, 12), (448, 164)])
        self.assertEqual([F.formacion(n)[0][F.formacion(n)[2][0] - 1] for n in (16, 17)], [(30, 16), (30, 160)])
        self.assertEqual([F.formacion(n)[0][F.formacion(n)[2][0] - 1] for n in (18, 19)], [(420, 56), (420, 120)])

    def test_el_informe_no_tiene_huecos(self):
        t = lee("work", "INFORME-WEB.md")
        for x in ("TO" + "DO", "FIX" + "ME", "PEND" + "IENTE", "XX" + "X", "???"):
            self.assertNotIn(x, t)


class Inventario(unittest.TestCase):
    def test_ficheros_sin_repetir_y_con_su_linea(self):
        """Ningun nombre se repite entre las carpetas y todos salen en el informe."""
        t, vistos = lee("work", "INFORME-WEB.md"), {}
        for d, _s, fs in os.walk(os.path.join(RAIZ, "work", "web")):
            for f in fs:
                r = os.path.splitext(f)[0]
                self.assertNotIn(r, vistos, d)
                vistos[r] = d
                self.assertIn(re.sub(r"(_en)?(_peq)?$", "", r), t, f)
        self.assertGreater(len(vistos), 100)

    def test_los_sonidos_no_estan_vacios(self):
        fs = glob.glob(os.path.join(RAIZ, "work", "web", "audio", "*.mp3"))
        self.assertEqual(len(fs), 19)
        for f in fs:
            self.assertGreater(os.path.getsize(f), 1000, f)

    def test_escenas_comparadas(self):
        e = json.loads(lee("work", "escenas.json"))
        gifs = {os.path.basename(f)[:-4] for f in glob.glob(os.path.join(RAIZ, "work", "web", "gif", "*.gif"))}
        self.assertEqual(set(e), gifs)
        self.assertEqual({n for n, x in e.items() if x["distintas"]}, set())


if __name__ == "__main__":
    unittest.main()
