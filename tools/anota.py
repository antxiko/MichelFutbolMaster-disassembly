#!/usr/bin/env python3
"""Hace src/<listado>.notes, lo que lee tools/mkasm.py, de lo escrito a mano en src/*.mano.

  xxxx =nombre titulo    nombre de una rutina, o de un sitio de dentro
  xxxx == texto          cabecera
  xxxx texto             comentario de esa instruccion
  = xxxx a|b||c          comentarios de esa instruccion y de las que siguen; un hueco se salta una
  D ini fin nombre txt   datos
  F dir anchura          como se escriben

A lo escrito a mano se le suma lo que se puede decir leyendo el codigo: en el programa compilado, la orden entera (tools/compilado.py); en lo
demas, que variable toca cada instruccion, de que depende cada salto (tools/condiciones.py), que dato de su ficha lee cada jugador y que
instruccion cambia cada escritura.

Uso: anota.py [--repasa listado]    con --repasa escribe cada instruccion con su comentario
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import compilado  # noqa: E402
from condiciones import Lector  # noqa: E402
from modulos import MODULOS, raw, traza  # noqa: E402
from z80trace import Tracer  # noqa: E402

S = os.path.join(RAIZ, "src")
MANO = {n: [n] for n in MODULOS}
MANO.update({"partido": ["partido", "biblioteca_a", "datos_a"], "pruebas": ["pruebas", "pruebas_mas", "datos_b"], "programa": ["programa", "datos_b2"]})
VARS = {"partido": "variables_a.txt", "arranque": None, "pruebas": "variables_b.txt", "programa": "variables_b.txt"}
# los campos de una ficha de las pruebas (IX): 14 bytes en las que se mueven y 8 en las quietas
FICHA = {0: "su dibujo", 1: "sus marcas", 2: "su linea", 3: "su linea, el byte alto", 4: "su columna", 5: "su columna, el byte alto",
         6: "lo que se mueve de largo", 7: "lo que se mueve de lado", 8: "su linea en la ventana", 9: "su linea en la ventana, el byte alto", 10: "del reves", 12: "su paso"}
# donde IX no apunta a una ficha: que es lo que lee ahi ({}: nada que decir)
PUNTO = {0: "su linea", 1: "su linea, el byte alto", 2: "su columna", 3: "su columna, el byte alto", 4: "la linea del siguiente", 5: "el byte alto",
         6: "la columna del siguiente", 7: "el byte alto"}
CUADRO = {0: "la primera linea que se ve", 1: "la ultima linea que se ve", 2: "la primera columna que se ve", 3: "la ultima columna que se ve"}
PAREJA = {0: "de lado", 1: "el byte alto", 2: "de largo", 3: "el byte alto"}
OTRAS_IX = {"pruebas": [(0x419E, 0x4210, {0: "sus puntos", 1: "el byte alto"}), (0x4402, 0x4460, {0: "sus puntos", 1: "el byte alto"}), (0x4540, 0x4580, {}),
                        (0x47D2, 0x4860, {0: "la tecla de esa funcion"}), (0x4BA9, 0x4C27, PAREJA), (0x4DEE, 0x4DFB, {1: "sus marcas: pasado", 6: "lo que falta para pasarlo", 7: "el byte alto"}),
                        (0x4E01, 0x4E05, {1: "sus marcas: sin pasar"}), (0x53E3, 0x5439, {0: "su dibujo", 1: "sus marcas", 2: "su linea", 3: "el byte alto", 4: "su columna", 5: "el byte alto", 6: "lo que falta para pasarlo", 7: "el byte alto"}),
                        (0x5B4A, 0x5B80, {}), (0x5C78, 0x5C90, {0: "los mandos", 1: "y el byte de al lado"}), (0x5CA0, 0x5CB8, {0: "los mandos"}),
                        (0x5CCF, 0x5D11, {0: "los mandos"}), (0x5D83, 0x5DB0, PUNTO), (0x5E27, 0x5EC2, PUNTO), (0x5F17, 0x5F33, {}), (0x61B6, 0x61E4, PUNTO), (0x6240, 0x6270, {}),
                        (0x62F5, 0x6320, {1: "con cuantos por andar acaba", 3: "el byte alto", 5: "el byte alto"}), (0x65D3, 0x65F0, {0: "la linea", 1: "la columna"}), (0x66B6, 0x66C4, {})],
            "programa": [(0xB7CE, 0xB828, {0: "de donde sale", 1: "el byte alto", 2: "donde va", 3: "el byte alto", 4: "sus lineas", 6: "su ancho", 8: "sus colores", 9: "el byte alto"}),
                         (0xBA72, 0xBAAD, {}), (0xC3E0, 0xC480, {}), (0xC561, 0xC608, CUADRO), (0xC6C0, 0xC6E8, {})],
            "partido": [(0xC0A0, 0xC0F8, {}), (0xCBB0, 0xCC20, {}), (0xCD20, 0xCDC8, CUADRO), (0xCDC8, 0xCEA8, {})]}


def campos_ix(m, a):
    """Los nombres de lo que se lee con IX o IY en esa instruccion."""
    for ini, fin, d in OTRAS_IX.get(m, ()):
        if ini <= a < fin:
            return d
    return CANAL if 0xC160 <= a < 0xC1D9 or 0xC12E <= a < 0xC15F or m == "partido" else FICHA


CANAL = {0: "suena?", 1: "cuadros que le quedan al paso", 2: "por donde va", 3: "por donde va", 4: "su registro de tono", 5: "su registro de volumen",
         6: "abre el tono en el mezclador", 7: "o lo cierra", 8: "cuadros por paso"}


class Codigo:
    """Las instrucciones de un listado, en orden."""

    def __init__(self, n):
        self.org, self.raw, self.tr = MODULOS[n][0], raw(n), traza(n)
        self.t, self.ini, self.de = Tracer(self.raw, self.org), [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                m = self.t.ilen(a)
                self.ini.append(a)
                for i in range(m):
                    self.de[a + i] = a
                a += m
        self.k = {a: i for i, a in enumerate(self.ini)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def w(self, a, i=1):
        return self.b(a, i) | self.b(a, i + 1) << 8

    def oper(self, a):
        """La direccion o el numero de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.w(a)
        if n == 4 and (op == 0xED or self.b(a, 1) in (0x21, 0x22, 0x2A)):
            return self.w(a, 2)
        return None


def lee(m, c):
    """(nombres, comentarios, cabeceras, datos, anchuras) de todos los ficheros a mano de un listado."""
    L, C, B, D, F = {}, {}, [], [], []
    fin = c.org + len(c.raw)

    def pon(donde, a, t, f, n):
        if a in donde:
            raise SystemExit("%s.mano:%d: repetido en %04X" % (f, n, a))
        donde[a] = t
    for f in MANO[m]:
        r = os.path.join(S, f + ".mano")
        if not os.path.exists(r):
            continue
        with open(r, encoding="utf-8") as h:
            for n, ln in enumerate(h, 1):
                ln = ln.rstrip()
                if not ln or ln.startswith("#"):
                    continue
                k = re.match(r"^D ([0-9a-f]{4}) ([0-9a-f]{4,5}) (\S+) ?(.*)$", ln)
                if k:
                    D.append((int(k[1], 16), int(k[2], 16), k[3], k[4]))
                    continue
                k = re.match(r"^F ([0-9a-f]{4}) (\S+)$", ln)
                if k:
                    F.append((int(k[1], 16), k[2]))
                    continue
                k = re.match(r"^= ([0-9a-f]{4}) (.*)$", ln)
                if k:
                    a = int(k[1], 16)
                    if a not in c.k:
                        raise SystemExit("%s.mano:%d: %04X no empieza una instruccion" % (f, n, a))
                    for i, t in enumerate(k[2].split("|")):
                        if t.strip():
                            pon(C, c.ini[c.k[a] + i], t.strip(), f, n)
                    continue
                k = re.match(r"^([0-9a-f]{4}) (.*)$", ln)
                if not k:
                    raise SystemExit("%s.mano:%d: no la entiendo: %s" % (f, n, ln))
                a, t = int(k[1], 16), k[2]
                if not c.org <= a < fin:
                    raise SystemExit("%s.mano:%d: %04X no es de este listado" % (f, n, a))
                if t.startswith("=="):
                    B.append((a, t[3:]))
                elif t.startswith("="):
                    p = t[1:].split(None, 1)
                    pon(L, a, (p[0], p[1] if len(p) > 1 else ""), f, n)
                else:
                    if a not in c.k:
                        raise SystemExit("%s.mano:%d: %04X no empieza una instruccion: %s" % (f, n, a, t))
                    pon(C, a, t, f, n)
    return L, C, B, D, F


def variables(m):
    """{direccion: que es}, de src/variables_X.txt"""
    f, v = VARS.get(m), {}
    if f:
        with open(os.path.join(S, f), encoding="utf-8") as h:
            for ln in h:
                k = re.match(r"0x([0-9A-F]{4}) (\S+)", ln)
                if k:
                    v[int(k[1], 16)] = k[2].replace("_", " ")
    return v


def guarda(c, a):
    op, o2 = c.b(a), c.b(a, 1) if c.t.ilen(a) > 1 else 0
    return op in (0x32, 0x22) or op == 0xED and o2 in (0x43, 0x53, 0x73) or op in (0xDD, 0xFD) and o2 == 0x22


def automaticos(m, c, C, D, L, compi):
    """Lo que se dice solo, donde no hay nada a mano."""
    quien = {a: n.replace("_", " ") for a, _f, n, _t in D}
    quien.update(variables(m))
    escribe = {}
    for a in c.ini:
        v = c.oper(a)
        if v in c.de and guarda(c, a):
            escribe.setdefault(c.de[v], []).append(a)
    alto = False
    for i, a in enumerate(c.ini):
        op, o2 = c.b(a), c.b(a, 1) if c.t.ilen(a) > 1 else 0
        v, t = c.oper(a), None
        sig = c.ini[i + 1] if i + 1 < len(c.ini) else None
        if op == 0xD3 and o2 == 0x99:
            alto = not alto
            t = "al VDP: el byte bajo de la direccion, o el valor" if alto else "y el alto, o el numero de registro"
        elif op == 0xD3 and o2 == 0x98:
            t = "a la VRAM"
        elif op == 0xDB and o2 == 0x98:
            t = "de la VRAM"
        elif op in (0x06,) and sig and False:
            t = None
        elif op in (0xDD, 0xFD) and o2 not in (0x21, 0x22, 0x2A) and c.t.ilen(a) >= 3:
            f = campos_ix(m, a)
            t = f.get(c.b(a, 2)) if op == 0xDD or f is CANAL else None
        elif v is not None and op not in (0xC3, 0xCD) and op & 0xC7 not in (0xC2, 0xC4):
            if v in quien:
                t = quien[v]
            elif v in c.de and guarda(c, a) and v != c.de[v]:
                t = "cambia la instruccion de 0x%04X" % c.de[v]
        if a in escribe and a not in C and not any(x <= a < y for x, y in compi):
            q = "lo escribe 0x%04X" % escribe[a][0] + (" o 0x%04X" % escribe[a][1] if len(escribe[a]) > 1 else "")
            t = q
        if t and a not in C:
            C[a] = t


def condiciones(m, c, C, L):
    """De que depende cada salto, ret o call con condicion, fuera del programa compilado."""
    class V:
        org, raw, ini, t = c.org, c.raw, c.ini, c.t
    nom = variables(m)
    nom = {a: n for a, n in nom.items()}
    tras = {}
    for a, (n, _t) in L.items():
        if n == "mira_tecla":
            tras[a] = (None, ("si no esta pulsada", "si esta pulsada"), None)
    for a, t in Lector(V, nom, lambda a: campos_ix(m, a) if m != "partido" else {}, set(c.tr["entries"]), tras).lee().items():
        C.setdefault(a, t)


def posiciones(c, C):
    """En el compilado y en las pruebas, la fila y la columna de cada texto: ld hl,nn / ld (posicion),hl."""
    for i, a in enumerate(c.ini[:-1]):
        b = c.ini[i + 1]
        if c.b(a) == 0x21 and c.b(b) == 0x22 and c.w(b) in (0xB820, 0xB8C0):
            C.setdefault(a, "fila %d, columna %d" % (c.b(a, 1), c.b(a, 2)))


def hace(m):
    c = Codigo(m)
    L, C, B, D, F = lee(m, c)
    compi = compilado.TRAMOS if m == "partido" else ()
    if compi:
        for a, t in compilado.comentarios(L).items():
            C.setdefault(a, t)
    posiciones(c, C)
    automaticos(m, c, C, D, L, compi)
    if m in ("partido", "pruebas", "programa"):
        C2 = {}
        condiciones(m, c, C2, L)
        for a, t in C2.items():
            if not any(x <= a < y for x, y in compi):
                C.setdefault(a, t)
    for a, b in c.tr["params"]:
        t = bytes(c.b(a, i) for i in range(b - a - 1)).decode("latin1")
        D.append((a, b, "texto_%04x" % a, ('Texto: "%s"' % t) if t.strip() else "%d espacio%s, para borrar" % (len(t), "s" if len(t) > 1 else "")))
        F.append((a, "32"))
    out = ["# Generado por tools/anota.py a partir de src/*.mano. No se edita."]
    out += ["L 0x%04x %s %s" % (a, n, t) for a, (n, t) in sorted(L.items())]
    out += ["B 0x%04x %s" % x for x in B]
    out += ["C 0x%04x %s" % x for x in sorted(C.items())]
    out += ["D 0x%04x 0x%04x %s %s" % x for x in sorted(D)]
    out += ["F 0x%04x %s" % x for x in F]
    return "\n".join(x.rstrip() for x in out) + "\n"


def main():
    if "--repasa" in sys.argv:
        m = sys.argv[-1]
        with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
            for ln in f:
                k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})(.*)", ln)
                if k:
                    print(k[2], k[1].replace("\t", " ").ljust(26), k[3].strip(" ;"))
                elif re.match(r"^\w+:", ln):
                    print(ln.strip())
        return
    for m in MODULOS:
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write(hace(m))


if __name__ == "__main__":
    main()
