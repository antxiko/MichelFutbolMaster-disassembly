#!/usr/bin/env python3
"""Relee la parte compilada del partido (0x6D64-0x8E99 y 0x8EC6-0xB776) como el programa que fue.

Esa mitad no esta escrita a mano: es lo que saca un compilador. Cada instruccion del programa original se convierte siempre en la
misma ristra de cargas (variables de dos bytes desde 0xE204), una cuenta y un `ld` o un salto. Aqui se siguen los registros con su
expresion dentro y se vuelve a escribir cada instruccion.

  compilado.py lista [ini fin]    el programa releido, por la salida

tools/anota.py se lleva de aqui los comentarios de esa parte del listado.

Los nombres de variables, campos y rutinas salen de src/variables_a.txt y de los .mano de la cara A.
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace  # noqa: E402

ORG = 0x4000
TRAMOS = ((0x6D64, 0x8E9A), (0x8EC6, 0xB777))


def carga():
    with open(os.path.join(RAIZ, "work", "partido.raw"), "rb") as f:
        raw = f.read()
    with open(os.path.join(RAIZ, "work", "partido.trace.json"), encoding="utf-8") as f:
        t = json.load(f)
    return raw, t


def lineas(f):
    with open(os.path.join(RAIZ, "src", f), encoding="utf-8") as h:
        return h.read().splitlines()


def nombres():
    var, rut = {}, {}
    for ln in lineas("variables_a.txt"):
        m = re.match(r"0x([0-9A-Fa-f]{4})\s+(\S+)", ln)
        if m:
            var[int(m.group(1), 16)] = m.group(2)
    for f in ("partido.mano", "biblioteca_a.mano", "datos_a.mano"):
        for ln in lineas(f):
            m = re.match(r"D ([0-9a-f]{4}) [0-9a-f]{4} (\S+)", ln)
            if m:
                var.setdefault(int(m.group(1), 16), m.group(2))
            m = re.match(r"([0-9a-f]{4}) =(\w+)", ln)
            if m:
                rut[int(m.group(1), 16)] = m.group(2)
    return var, rut


class Lector:
    def __init__(self):
        self.raw, self.t = carga()
        self.var, self.rut = nombres()
        self.tr = z80trace.Tracer(self.raw, ORG)
        self.cod = bytearray(65536)
        for k, a, b in self.t["blocks"]:
            if k == "c":
                for i in range(a, b):
                    self.cod[i] = 1
        self.ent_set = set(self.t["entries"])
        self.par = {a: b for a, b in self.t["params"]}

    def tr_inicios(self):
        """Donde empieza cada instruccion trazada."""
        if not hasattr(self, "_ini"):
            self._ini, a = set(), ORG
            fin = {x: y for x, y in self.t["params"]}
            while a < ORG + len(self.raw):
                if a in fin or not self.cod[a]:
                    a = fin.get(a, a + 1)
                    continue
                self._ini.add(a)
                a += self.tr.ilen(a)
        return self._ini

    def b(self, a):
        return self.raw[a - ORG]

    def w(self, a):
        return self.b(a) | self.b(a + 1) << 8

    def v(self, a):
        return self.var.get(a, "v%04X" % a)

    def r(self, a):
        # por la tabla de saltos
        if 0xB798 <= a < 0xB81C and self.b(a) == 0xC3:
            a = self.w(a + 1)
        return self.rut.get(a, "%04X" % a)

    def num(self, n):
        return str(n) if n < 0x3000 else "0x%04X" % n

    def par_(self, s):
        return "(" + s + ")" if re.search(r" [-+*/&|^] ", s) else s

    def bloques(self, ini, fin):
        """[(direccion, texto)] de cada instruccion del programa original."""
        out = []
        a = ini
        R = {}

        def suelta():
            R.clear()
        suelta()
        start = None
        self.parcial = {}              # la cuenta a medias, en la instruccion que la hace
        self.numeros = []              # (direccion del ld, numero, expresion o variable con la que se junta)
        lit = {}
        while a < fin:
            if not self.cod[a]:
                suelta(); start = None
                a += 1
                continue
            if a in self.ent_set:
                suelta(); start = None
                out.append((a, None, ""))
            if start is None:
                start = a
            n = self.tr.ilen(a)
            op = self.raw[a - ORG:a - ORG + n]
            o = op[0]
            nn = op[-2] | op[-1] << 8 if n >= 3 else 0
            em = None
            g = lambda x: R.get(x, x)
            antes = (R.get("hl"), R.get("a"))
            if o in (0x21, 0x01, 0x3E, 0x0E): lit[{0x21: "hl", 0x01: "bc", 0x3E: "a", 0x0E: "c"}[o]] = (a, nn if n == 3 else op[1])
            if o == 0x5F and "a" in lit: lit["e"] = lit.pop("a")
            if o == 0xEB and "hl" in lit: lit["de"] = lit.pop("hl")
            if o == 0x21: R["hl"] = self.num(nn); R["hlk"] = nn
            elif o == 0x2A: R["hl"] = self.v(nn); R["hlk"] = None
            elif o == 0x01: R["bc"] = self.num(nn); R["bck"] = nn; R["b"] = "hi"; R["c"] = "lo"
            elif op[:2] == b"\xed\x4b": R["bc"] = self.v(nn); R["bck"] = None
            elif op[:2] == b"\xed\x5b": R["de"] = self.v(nn)
            elif o == 0x11: R["de"] = self.num(nn)
            elif o == 0x3E: R["a"] = str(op[1])
            elif o == 0x3A: R["a"] = self.v(nn)
            elif o == 0x0E: R["c"] = str(op[1])
            elif o == 0x5F: R["e"] = g("a")
            elif o == 0x57: R["d"] = g("a")
            elif o == 0x4E: R["c"] = self.v(R["hlk"]) if R.get("hlk") else "[%s]" % g("hl")
            elif o == 0xEB: R["de"], R["hl"] = g("hl"), g("de"); R["hlk"] = None; R["e"] = R["de"]
            elif o == 0x09:
                x, y = g("hl"), g("bc")
                R["hl"] = "%s + %s" % (x, y)
                R["hlk"] = None
            elif op == b"\xed\x42":
                R["hl"] = "%s - %s" % (g("hl"), self.par_(g("bc"))); R["hlk"] = None
            elif op == b"\xed\x52":
                R["cmp"] = (g("hl"), g("de"), 16)
            elif o == 0xBB: R["cmp"] = (g("a"), g("e"), 8)
            elif op == b"\xed\x78": R["a"] = "puerto(%s)" % g("bc")
            elif o == 0xAF: R["a"] = "0"
            elif o == 0xB7: R["cmp"] = (g("a"), "0", 0)
            elif o == 0x7C: R["a"] = "hi(%s)" % g("hl"); R["t"] = g("hl")
            elif o == 0xB5 and R.pop("_or", None): R["hl"] = "%s | %s" % (self.par_(g("hl")), g("bc")); R["hlk"] = None; R["or2"] = 1
            elif o == 0xB5: R["cmp"] = (R.get("t", g("hl")), "0", 0)
            elif o == 0x78: pass
            elif o == 0xA4: pass
            elif o == 0x67: pass
            elif o == 0x79: pass
            elif o == 0xA5: R["hl"] = "%s & %s" % (self.par_(g("hl")), g("bc")); R["hlk"] = None
            elif o == 0x6F:
                if R.get("peek"): R["hl"] = R.pop("peek"); R["hlk"] = None
                elif self.raw[a - ORG - 1] in (0xA5, 0xB5): pass
                else: R["hl"] = g("a")
            elif o in (0x81, 0x91, 0xA1, 0xB1, 0xA9):
                s = {0x81: "+", 0x91: "-", 0xA1: "&", 0xB1: "|", 0xA9: "^"}[o]
                x = g("a")
                if o in (0xA1, 0xA9): x = self.par_(x)
                R["a"] = "%s %s %s" % (x, s, g("c"))
            elif o == 0x7E:
                R["a"] = "[%s]" % (self.v(R["hlk"]) if R.get("hlk") else g("hl")); R["peek"] = "[%s]" % (self.v(R["hlk"]) if R.get("hlk") else g("hl"))
            elif o == 0x23: R["hl"] = g("hl") + " + 1"; R["hlk"] = None
            elif o == 0x34: em = "%s = %s + 1" % ((self.v(R["hlk"]),) * 2)
            elif o == 0xBE: R["cmp"] = (g("a"), self.v(R["hlk"]), 1)
            elif o == 0xB4: R["_or"] = 1
            elif o == 0x66: pass
            elif o == 0x6E: R["hl"] = "[%s].b" % (self.v(R["hlk"]) if R.get("hlk") else g("hl")); R["hlk"] = None
            elif o == 0x26: pass
            elif o == 0x22: em = "%s = %s" % (self.v(nn), g("hl"))
            elif o == 0x32: em = "%s = %s" % (self.v(nn), g("a"))
            elif op[:2] == b"\xed\x53":
                em = "posicion = columna %s, fila %s" % (g("d"), g("e")) if nn == 0xB820 else "%s = %s" % (self.v(nn), g("de"))
            elif o == 0x12: em = "[%s] = %s" % (g("de"), g("a"))
            elif o == 0x13: pass
            elif op == b"\xed\xb0": em = "copia %s bytes de %s a %s" % (g("bc"), g("hl"), g("de"))
            elif o == 0xCD:
                f = self.r(nn)
                if nn == 0xB7C5: R["hl"] = "%s * %s" % (self.par_(g("hl")), g("bc")); R["hlk"] = None
                elif nn == 0xB7CB: R["hl"] = "%s / %s" % (self.par_(g("hl")), g("bc")); R["hlk"] = None
                elif nn == 0xB7C8: R["a"] = "%s * %s" % (self.par_(g("a")), g("c"))
                elif nn == 0xB7CE: R["a"] = "%s / %s" % (self.par_(g("a")), g("c"))
                elif nn == 0xB7B3: R["a"] = "tecla(%s)" % g("a")
                elif nn == 0xB7B6: R["a"] = "azar()"; R["hl"] = "azar()"; R["hlk"] = None
                elif nn == 0xB7BC: em = "[%s].w = %s" % (g("de"), g("hl")); R["de"] = g("de") + "+2"
                elif a + 3 in self.par:
                    e = self.par[a + 3]
                    em = 'escribe "%s"' % self.raw[a + 3 - ORG:e - 1 - ORG].decode("latin1"); n = e - a
                else:
                    em = "%s(%s)" % (f, ", ".join("%s=%s" % (k, R[k]) for k in ("a", "hl", "de", "bc") if k in R and not em) if nn in (0xB7D1, 0xB7D7, 0xB7DA, 0xB7E0, 0xB7AD) else "")
            elif o == 0xC3: em = "ve a %s" % self.r(nn)
            elif o in (0xC2, 0xCA, 0xD2, 0xDA):
                x, y, t = R.get("cmp", ("?", "?", 0))
                if x == "0x8000":              # comparar con 0x8000 es mirar el signo
                    em = "si %s es %s  [si no: %s]" % (y, "negativo" if o == 0xD2 else "0 o positivo", self.r(nn))
                    out.append((start, a, em)); start = None; suelta(); a += n
                    continue
                # el salto se da si NO se cumple: se escribe lo que se cumple al seguir
                c = {0xC2: "=", 0xCA: "<>", 0xD2: "<", 0xDA: ">="}[o]
                em = "si %s %s %s  [si no: %s]" % (x, c, y, self.r(nn))
                if c in "<>=" and x.isdigit() and not y.isdigit():
                    c2 = {"=": "=", "<>": "<>", "<": ">", ">=": "<="}[c]
                    em = "si %s %s %s  [si no: %s]" % (y, c2, x, self.r(nn))
            elif o == 0xC9: em = "vuelve"
            else: em = "?? " + op.hex()
            if o in (0x09, 0x81, 0x91, 0xA1, 0xB1, 0xA9, 0xA5) or op == b"\xed\x42" or nn in (0xB7C5, 0xB7C8, 0xB7CB, 0xB7B3, 0xB7B6) and o == 0xCD:
                e = R.get("hl") if R.get("hl") != antes[0] else R.get("a")
                self.parcial[a] = e
            if "cmp" in R and o in (0xBB, 0x52, 0xED):
                x, y = R["cmp"][:2]
                for r in ("a", "hl"):
                    if r in lit: self.numeros.append((lit[r][0], lit[r][1], y))
            if o == 0xA1 and "c" in lit: self.numeros.append((lit["c"][0], lit["c"][1], "&" + (antes[1] or "")))
            if em and o in (0x22, 0x32, 0x12) and (o != 0x12 or "de" in R):
                for r in ("hl",) if o == 0x22 else ("a",):
                    if r in lit: self.numeros.append((lit[r][0], lit[r][1], self.v(nn) if o != 0x12 else g("de")))
            if em: lit.clear()
            if em:
                em = em.replace("[efectos]", "[efectos + 0]")
                out.append((start, a, em)); start = None
                if o in (0xCD,): 
                    keep = {k: R[k] for k in ("de",) if k in R and nn == 0xB7BC}
                    suelta(); R.update(keep)
                elif o == 0x34:
                    keep = {k: R[k] for k in ("hl", "hlk")}; suelta(); R.update(keep)
                elif o == 0x22:                                # lo guardado se sigue usando desde HL
                    suelta(); R["hl"] = self.v(nn)
                elif o in (0x12,):
                    keep = {"de": g("de") + "+1"}; suelta(); R.update(keep)
                else: suelta()
            a += n
        return out


QUE_ES = {
    "saque": {1: "de centro, el 2", 4: "corner", 6: "de banda", 8: "de banda, abajo", 10: "penalti", 15: "de centro, el equipo 1", 255: "se acabo el tiempo"},
    "accion": {0: "corre", 1: "se para", 2: "chuta", 3: "entra al suelo", 4: "salta a rematar de cabeza", 5: "en el suelo", 6: "saca", 7: "saca en largo",
               9: "saca de banda"},
    "en_vuelo": {0: "ya no", 1: "en el aire", 2: "recien chutado"},
    "&mando": {1: "derecha", 2: "izquierda", 4: "abajo", 8: "arriba", 3: "de lado", 12: "de largo"},
    "cual_pantalla": {0: "la portada", 2: "el recuadro", 4: "el partido", 6: "los resultados", 8: "la clasificacion", 10: "las finales"},
    "equipo": {1: "el que ataca hacia arriba", 2: "el que ataca hacia abajo"},
    "p1": {},
    "activo": {6: "el portero"},
    "dificultad": {},
    "[cinco_teclas]": {},
}


def comentarios(rut):
    """{direccion: comentario} de la parte compilada, para las notas. rut: {direccion: (nombre, titulo)}."""
    L = Lector()
    L.rut.update({k: v[0] for k, v in rut.items()})
    titulo = {v[0]: v[1] for v in rut.values() if v[1]}
    C = {}
    for x, y, s in (z for t in TRAMOS for z in L.bloques(*t)):
        if y is None:
            continue
        m = re.match(r"(si .*)  \[si no: (\S+)\]$", s)
        if m:
            C[x] = m.group(1) + "..."
            C[y] = "si no, a " + (m.group(2) if not re.match(r"[0-9A-F]{4}$", m.group(2)) else "0x" + m.group(2))
        elif s.endswith("()"):
            t = titulo.get(s[:-2], "").split(". ")[0]
            if t and t != "y":
                C[x] = t[0].lower() + t[1:]
        elif s != "vuelve" and not s.startswith("ve a "):
            C[x] = s.replace("()", "")
    todas = {t.split(" = ", 1)[-1] for t in C.values()} | set(C.values())
    for a, e in L.parcial.items():
        if e and not re.fullmatch(r"\S+ \+ 0", e) and e.replace("()", "") not in todas:
            C.setdefault(a, e.replace("()", ""))
    for a, k, e in L.numeros:
        q = QUE_ES.get(e, {}).get(k)
        if q:
            C.setdefault(a, "%d: %s" % (k, q))
    return C


def main():
    L = Lector()
    tr = [[int(x, 16) for x in sys.argv[2:4]]] if len(sys.argv) > 3 else TRAMOS
    for x, y, s in (z for t in tr for z in L.bloques(*t)):
        if y is None:
            print("%04X %s:" % (x, L.rut.get(x, "")))
        else:
            print("  %04X  %s" % (x, s))


if __name__ == "__main__":
    main()
