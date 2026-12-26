#!/usr/bin/env python3
"""Michel Futbol Master ejecutado en un MSX1 pequeno escrito en C (tools/z80msx.c), que se compila solo la primera vez con gcc.

Se enciende con la BIOS de verdad (la ROM de un MSX1, variable MSX_BIOS) y se carga la cinta como en el MSX: se escribe RUN"CAS:" y las
rutinas de cinta de la BIOS (TAPION, TAPIN, TAPIOF) reciben los bytes de work/cinta_X. Lo demas lo hacen el BASIC y el cargador.

El tiempo son ciclos de 3.579.545 Hz; el VDP interrumpe cada 71.364 (313 lineas de 228 ciclos, 50 cuadros por segundo).
"""
import ctypes
import json
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

HZ = 3579545
CUADRO = 71364
# tecla: fila y bit del teclado (numero = fila x 8 + bit, que es lo que usan los programas)
TECLA = {c: i for i, c in enumerate("0123456789")}
TECLA.update({c: 22 + i for i, c in enumerate("abcdefghijklmnopqrstuvwxyz")})
TECLA.update({"-": 10, "shift": 48, "ctrl": 49, "graph": 50, "esc": 58, "return": 63, "espacio": 64, "izquierda": 68, "arriba": 69, "abajo": 70, "derecha": 71})
MANDO = {"joy_arriba": 0, "joy_abajo": 1, "joy_izquierda": 2, "joy_derecha": 3, "joy_boton": 4}


class _Z(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint16) for n in ("pc", "sp", "ix", "iy")] + \
               [(n, ctypes.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


def bios():
    r = os.environ.get("MSX_BIOS") or "C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom"
    if not os.path.exists(r):
        raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")
    with open(r, "rb") as f:
        return f.read()[:0x8000]


def _dll():
    c, o = os.path.join(AQUI, "z80msx.c"), os.path.join(RAIZ, "work", "z80msx.dll" if os.name == "nt" else "z80msx.so")
    if not os.path.exists(o) or os.path.getmtime(o) < os.path.getmtime(c):
        gcc = next((g for g in ("C:/msys64/mingw64/bin/gcc.exe",) if os.path.exists(g)), "gcc")
        env = dict(os.environ, PATH=os.path.dirname(gcc) + os.pathsep + os.environ["PATH"], TMP=os.path.dirname(o), TEMP=os.path.dirname(o))
        subprocess.run([gcc, "-O2", "-shared", "-static-libgcc", "-o", o, c], check=True, env=env)
    return ctypes.CDLL(o)


L = _dll()
L.corre.argtypes, L.corre.restype = [ctypes.c_int64], ctypes.c_int64


def _tira(n, tam, tipo=ctypes.c_uint8):
    return (tipo * tam).in_dll(L, n)


class Maquina:
    """Solo puede haber una a la vez: la memoria es la de la DLL."""

    def __init__(self, relleno=0):
        """relleno: lo que hay en la RAM al encender (un byte, o 65.536)."""
        L.prepara()
        self.mem, self.rom, self.vram, self.vr = _tira("ram", 65536), _tira("rom", 32768), _tira("vram", 16384), _tira("vr", 8)
        self.psg, self.teclas, self.para = _tira("psg", 16), _tira("teclas", 16), _tira("para", 65536)
        self.fue, self.leida, self.escrita = _tira("fue", 65536), _tira("leida", 65536), _tira("escrita", 65536)
        self._log = _tira("log_psg", 1 << 20, ctypes.c_int64)
        ent = {"n_psg": ctypes.c_int, "reloj": ctypes.c_int64, "mando": ctypes.c_uint8, "a8": ctypes.c_uint8, "refresco": ctypes.c_int,
               "desconocida": ctypes.c_int, "parado": ctypes.c_int, "prox_cuadro": ctypes.c_int64, "fvdp": ctypes.c_uint8, "reg_i": ctypes.c_uint8}
        self._v = {n: t.in_dll(L, n) for n, t in ent.items()}
        self.z = _Z.in_dll(L, "z")
        for t in (self.mem, self.vram, self.vr, self.psg, self.para, self.fue, self.leida, self.escrita, self.z):
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        for n in self._v:
            self._v[n].value = 0
        self._v["prox_cuadro"].value, self._v["desconocida"].value = CUADRO, -1
        self.mem[:] = relleno if isinstance(relleno, (bytes, bytearray)) else bytes([relleno]) * 65536
        self.rom[:] = bios()
        L.mete(bytes(6))
        self.pulsa()

    ciclos = property(lambda s: s._v["reloj"].value)
    pc = property(lambda s: s.z.pc)

    def hasta_pc(self, *pcs, tope=400_000_000):
        """Hasta que toque ejecutar una de esas direcciones; si ya esta en ella, hasta la proxima vez."""
        for p in pcs:
            self.para[p] = 2 if p >= 0x4000 else 1              # el juego corre en la RAM de la pagina 1, donde al cargar esta el BASIC
        try:
            L.corre(tope)
        finally:
            for p in pcs:
                self.para[p] = 0
        if not self._v["parado"].value:
            raise RuntimeError("no llega: pc=%04X, opcode sin hacer %X" % (self.z.pc, self._v["desconocida"].value & 0xFFFFF))
        return self.z.pc

    def instrucciones(self, n):
        L.corre(n)

    def _vuelve(self, carry=0, a=None):
        """Un ret, con lo que devuelve la rutina de la BIOS."""
        if a is not None:
            self.z.a = a
        self.z.f = self.z.f & 0xFE | carry
        sp = self.z.sp
        self.z.pc = self.mem[sp] | self.mem[sp + 1] << 8
        self.z.sp = sp + 2

    def enciende(self):
        """La BIOS desde cero hasta que el BASIC espera una orden (el gancho H.CHGE, 0xFDC2)."""
        self.z.pc = 0
        self.hasta_pc(0xFDC2)
        return self

    def carga(self, cara, hasta=None):
        """RUN"CAS:" y la cinta entera, hasta la primera instruccion del juego de esa cara."""
        hasta = hasta or {"a": 0x6D64, "b": 0x4000}[cara]
        self.enciende()
        orden = b'RUN"CAS:"\r'
        self.mem[0xFBF0:0xFBF0 + len(orden)] = orden          # KEYBUF
        self.mem[0xF3FA], self.mem[0xF3FB] = 0xF0, 0xFB
        put = 0xFBF0 + len(orden)
        self.mem[0xF3F8], self.mem[0xF3F9] = put & 255, put >> 8
        d = os.path.join(RAIZ, "work", "cinta_" + cara)
        with open(os.path.join(d, "manifest.json"), encoding="utf-8") as f:
            man = json.load(f)
        self.bloques = []
        for b in man["blocks"]:
            if b.get("data"):
                with open(os.path.join(d, b["data"]), "rb") as f:
                    self.bloques.append(f.read())
        self.leidos, k, pos = 0, -1, 0
        while True:
            p = self.hasta_pc(0x00E1, 0x00E4, 0x00E7, hasta)
            if p == hasta:
                return self
            if p == 0x00E1:                                   # TAPION: el siguiente tono
                k, pos = k + 1, 0
                self._vuelve(0)
            elif p == 0x00E4:                                 # TAPIN
                self._vuelve(0, self.bloques[k][pos])
                pos += 1
                self.leidos += 1
            else:
                self._vuelve(0)

    def llama(self, d):
        """call d, hasta que vuelve; el programa se queda donde estaba."""
        z, pc = self.z, self.z.pc
        z.sp -= 2
        self.mem[z.sp], self.mem[z.sp + 1] = 0xF6, 0xFF
        z.pc = d
        self.hasta_pc(0xFFF6)
        z.pc = pc

    def guarda(self):
        o = ctypes.create_string_buffer(6)
        L.saca(o)
        return (ctypes.string_at(self.mem, 65536), ctypes.string_at(self.vram, 16384), bytes(self.vr), bytes(self.psg), bytes(self.z), o.raw,
                {n: self._v[n].value for n in self._v if n not in ("n_psg", "parado")})

    def vuelve(self, f):
        for t, b in zip((self.mem, self.vram, self.vr, self.psg), f):
            ctypes.memmove(ctypes.addressof(t), b, len(b))
        ctypes.memmove(ctypes.addressof(self.z), f[4], len(f[4]))
        L.mete(f[5])
        for n, v in f[6].items():
            self._v[n].value = v
        self._v["n_psg"].value = 0
        return self

    def pulsa(self, *teclas):
        self.teclas[:] = bytes([0xFF]) * 16
        self._v["mando"].value = 0xFF
        for t in teclas:
            if t in MANDO:
                self._v["mando"].value &= ~(1 << MANDO[t]) & 0xFF
            else:
                n = TECLA[t] if isinstance(t, str) else t
                self.teclas[n >> 3] &= ~(1 << (n & 7)) & 0xFF

    def sonido(self, vacia=True):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        v = [(x >> 16, x >> 8 & 255, x & 255) for x in self._log[:self._v["n_psg"].value]]
        if vacia:
            self._v["n_psg"].value = 0
        return v

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def pon(self, a, v):
        self.mem[a] = v & 255

    def indices(self):
        import pantalla
        return pantalla.indices(self.vram, self.vr)

    def imagen(self, escala=1):
        import pantalla
        return pantalla.a_imagen(self.indices(), escala)


if __name__ == "__main__":
    import time
    for cara in "ab":
        t = time.time()
        g = Maquina().carga(cara)
        print("cara %s: %d bytes de cinta, pc=%04X, %.1f s de maquina, ha costado %.1f s" % (cara, g.leidos, g.pc, g.ciclos / HZ, time.time() - t))
