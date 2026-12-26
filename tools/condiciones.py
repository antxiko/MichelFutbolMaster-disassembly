"""Lee las condiciones: sigue lo que lleva cada registro dentro de un tramo recto y, en cada salto, ret o call con condicion, dice de que depende.

Lo usa tools/anota.py. Solo dice lo que se puede asegurar leyendo el tramo; si no se sabe que lleva un registro, no dice nada.
"""

CC = ("nz", "z", "nc", "c", "po", "pe", "p", "m")
R8 = ("b", "c", "d", "e", "h", "l", "(hl)", "a")


def num(x):
    return isinstance(x, int)


def dice(x):
    return str(x) if num(x) else x


class Lector:
    def __init__(self, c, nombres, ficha, saltos, tras, rutinas=()):
        """c, el Codigo de anota.py; nombres {direccion: nombre}; ficha, una funcion que da {desplazamiento: nombre} en cada direccion; saltos, los destinos (ahi se olvida todo);
        tras {rutina: (que lleva A, de que habla Z, de que habla el acarreo)}."""
        self.c, self.v, self.campos, self.saltos, self.tras = c, nombres, ficha, saltos, tras
        self.rutinas = dict(rutinas)

    def mem(self, x):
        if num(x):
            return self.v.get(x)
        return None

    def lee(self):
        """{direccion: comentario}"""
        out = {}
        self.olvida()
        fin = None
        for a in self.c.ini:
            if a != fin or a in self.saltos:
                self.olvida()
            n = self.c.t.ilen(a)
            fin = a + n
            b = self.c.raw[a - self.c.org:a - self.c.org + n]
            t = self.una(a, b)
            if t:
                out[a] = t
        return out

    def olvida(self):
        self.r = {k: None for k in "abcdehl"}
        self.hl = self.de = self.bc = None
        self.z = self.cy = None                                # (izquierda, derecha) de la ultima comparacion, o una frase

    def par(self, n):
        return ("bc", "de", "hl")[n] if n < 3 else None

    def cambia(self, q):
        """Un registro de 8 bits deja de saberse."""
        self.r[q] = None
        if q in "hl":
            self.hl = None
        if q in "de":
            self.de = None
        if q in "bc":
            self.bc = None

    def fuente(self, n):
        return self.mem(self.hl) if n == 6 else self.r[R8[n]]

    def compara(self, x, y):
        self.z = self.cy = (x, y) if x is not None and y is not None else None

    def frase(self, cc):
        q = self.z if cc < 2 else self.cy if cc < 4 else None
        if q is None:
            return None
        if len(q) == 1:                                        # lo que dice una rutina: ("frase si", "frase si no")
            return q[0][cc & 1]
        x, y = q
        if num(x) and num(y):
            return None
        if num(x):
            return "si %s %s %s" % (dice(y), {0: "no es", 1: "es", 2: "<=", 3: ">"}[cc], x)
        return "si %s %s %s" % (x, {0: "no es", 1: "es", 2: ">=", 3: "<"}[cc], dice(y))

    def pide(self, n):
        """Que se le pide a una rutina, si se sabe lo que llevan los registros."""
        a = self.r["a"]
        if n == "mira_tecla" and a is not None:
            return "la tecla %s" % a if num(a) else "la de su sitio en teclas"
        return None

    def una(self, a, b):
        op = b[0]
        w = b[1] | b[2] << 8 if len(b) >= 3 else None
        r = self.r
        self.ficha = self.campos(a)
        if op in (0xDD, 0xFD):
            o2 = b[1]
            if o2 == 0xCB:
                f = self.ficha.get(b[2]) if op == 0xDD else None
                if b[3] >> 6 == 1 and f:
                    k = b[3] >> 3 & 7
                    self.z = (("si el bit %d de %s es 1" % (k, f), "si el bit %d de %s es 0" % (k, f)),)
                else:
                    self.z = None
                self.cy = None
                return None
            if o2 & 0xC7 == 0x46 and o2 != 0x76:
                q = R8[o2 >> 3 & 7]
                self.cambia(q)
                r[q] = self.ficha.get(b[2]) if op == 0xDD else None
            elif o2 == 0xBE:
                self.compara(r["a"], self.ficha.get(b[2]) if op == 0xDD else None)
            elif o2 in (0x34, 0x35):
                f = self.ficha.get(b[2]) if op == 0xDD else None
                self.z, self.cy = ((f, 0) if f else None), None
            elif o2 in (0x86, 0x96, 0xA6, 0xAE, 0xB6):
                f = self.ficha.get(b[2]) if op == 0xDD else None
                x = r["a"]
                r["a"] = "%s %s %s" % (dice(x), {0x86: "+", 0x96: "-"}[o2], f) if x is not None and f and o2 in (0x86, 0x96) and len(str(x)) < 40 else None
                self.z, self.cy = ((r["a"], 0) if r["a"] else None), None
            return None
        if op == 0xED:
            o2 = b[1]
            if o2 in (0x4B, 0x5B, 0x7B):
                v = self.v.get(b[2] | b[3] << 8)
                q = {0x4B: "bc", 0x5B: "de"}.get(o2)
                if q:
                    for k in q:
                        self.cambia(k)
                    setattr(self, q, v)
            elif o2 in (0x42, 0x52):
                x, y = self.hl, self.bc if o2 == 0x42 else self.de
                self.compara(x, y)
                self.cambia("h"), self.cambia("l")
                if x is not None and y is not None:
                    self.hl = "%s - %s" % (dice(x), dice(y)) if len(dice(x) + dice(y)) < 40 else None
                    r["l"] = self.hl
            elif o2 == 0x5F:
                self.cambia("a")
                r["a"] = "un numero al azar"
            elif o2 == 0x44:
                x = r["a"]
                r["a"] = "-(%s)" % x if x is not None and len(str(x)) < 40 else None
                self.z = self.cy = None
            else:
                self.olvida()
            return None
        if op == 0xCB:
            o2 = b[1]
            n, k = o2 & 7, o2 >> 3 & 7
            if o2 >> 6 == 1:
                f = self.fuente(n)
                self.z = (("si el bit %d de %s es 1" % (k, f), "si el bit %d de %s es 0" % (k, f)),) if f and not num(f) else None
                return None
            if o2 >> 6 == 0:
                self.z = self.cy = None
                if n != 6:
                    self.cambia(R8[n])
            return None                                        # res y set: se sigue llamando igual
        if op in (0x01, 0x11, 0x21):
            q = self.par(op >> 4)
            for k in q:
                self.cambia(k)
            setattr(self, q, w)
            r[q[0]], r[q[1]] = w >> 8, w & 255
        elif op == 0x2A:
            self.cambia("h"), self.cambia("l")
            self.hl = self.v.get(w)
        elif op == 0x3A:
            r["a"] = self.v.get(w)
        elif op in (0x32, 0x22, 0x12, 0x02, 0xF5, 0xC5, 0xD5, 0xE5, 0xF3, 0xFB, 0x00, 0xD3, 0x08, 0xD9) or 0x70 <= op <= 0x77 and op != 0x76 or op == 0x36:
            if op in (0x08, 0xD9):
                self.olvida()
        elif op & 0xC7 == 0x06:
            q = R8[op >> 3 & 7]
            self.cambia(q)
            r[q] = b[1]
        elif 0x40 <= op < 0x80:
            q, v = R8[op >> 3 & 7], self.fuente(op & 7)
            self.cambia(q)
            r[q] = v
        elif op == 0xEB:
            self.hl, self.de = self.de, self.hl
            r["d"], r["h"], r["e"], r["l"] = r["h"], r["d"], r["l"], r["e"]
        elif op == 0xAF:
            r["a"] = 0
            self.z = self.cy = None
        elif op in (0xB7, 0xA7):
            self.compara(r["a"], 0)
            self.cy = None
        elif op == 0xFE:
            self.compara(r["a"], b[1])
        elif 0xB8 <= op < 0xC0:
            self.compara(r["a"], self.fuente(op & 7))
        elif op in (0xC6, 0xD6):
            x = r["a"]
            r["a"] = "%s %s %d" % (x, "+" if op == 0xC6 else "-", b[1]) if x is not None and not num(x) and len(x) < 60 else None
            self.z = self.cy = None
            if op == 0xD6 and x is not None and not num(x):
                self.cy = self.z = (x, b[1])
        elif 0x80 <= op < 0x88 or 0x90 <= op < 0x98:
            x, y = r["a"], self.fuente(op & 7)
            s = "+" if op < 0x90 else "-"
            r["a"] = "%s %s %s" % (dice(x), s, dice(y)) if x is not None and y is not None and len(dice(x) + dice(y)) < 60 and not (num(x) and num(y)) else None
            self.z = self.cy = None
        elif op == 0xE6:
            x = r["a"]
            r["a"] = "%s (de 0 a %d)" % (x, b[1]) if x == "un numero al azar" else None
            self.z, self.cy = ((r["a"], 0) if r["a"] else None), None
        elif op == 0x0F and r["a"] == "un numero al azar":
            self.cy = None
        elif op & 0xC6 == 0x04:                                # inc y dec de 8 bits
            n = op >> 3 & 7
            f = self.fuente(n)
            if n != 6:
                q = R8[n]
                s = "%s %s 1" % (f, "+-"[op & 1]) if f is not None and not num(f) and len(f) < 60 else f + (-1 if op & 1 else 1) if num(f) else None
                self.cambia(q)
                r[q] = s
                self.z = (s, 0) if s is not None and not num(s) else None
            else:
                self.z = (f, 0) if f else None
        elif op & 0xCF in (0x03, 0x0B, 0x09):                  # inc, dec y add de 16
            q = self.par(op >> 4) if op & 0xCF != 0x09 else "hl"
            if q:
                v = getattr(self, q)
                for k in q:
                    self.cambia(k)
                if op & 0xCF != 0x09 and num(v):
                    setattr(self, q, v + (1 if op & 8 == 0 else -1))
        elif op == 0xC3:
            return self.pide(self.rutinas.get(w, ""))
        elif op == 0xCD or op & 0xC7 == 0xC4:
            t = self.frase(op >> 3 & 7) if op != 0xCD else None
            q = self.tras.get(w)
            guarda = (self.hl, self.de, dict(r))
            if op == 0xCD:
                t = self.pide(self.rutinas.get(w, ""))
            if op == 0xCD:
                x, y = self.hl, self.de
                self.olvida()
                if q == "compara":
                    self.hl, self.de, _r = guarda
                    self.compara(x, y)
                elif q:
                    r = self.r
                    r["a"], z, cy = q
                    self.z, self.cy = z and (z,), cy and (cy,)
            return t
        elif op & 0xC7 in (0xC2, 0xC0) or op in (0x20, 0x28, 0x30, 0x38):
            cc = op >> 3 & 7 if op >= 0xC0 else (op - 0x20) >> 3
            return self.frase(cc)
        elif op in (0x10,):
            self.cambia("b")
        elif op in (0xC1, 0xD1, 0xE1):
            for k in self.par(op - 0xC1 >> 4):
                self.cambia(k)
        elif op == 0xF1:
            r["a"] = None
            self.z = self.cy = None
        elif op == 0x2F:
            r["a"] = None
        elif op in (0x07, 0x0F, 0x17, 0x1F, 0x3F, 0x37):
            self.cy = None
            if op not in (0x3F, 0x37):
                r["a"] = None
        else:
            self.olvida()
        return None
