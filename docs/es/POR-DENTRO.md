# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `michel_a.tsx` (46.228 bytes, sha1 `7b1948181e5ece4ec417ba1d2618a2435b75fba0`) y `michel_b.tsx` (48.105 bytes, sha1 `3589b37335e3f50257ff31d1523cf5909d03340b`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los diez listados, vuelve a montar las dos cintas con ellos, con sus fallos, y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los diez listados | 85.425 |
| de ellos, código | 35.703 |
| y datos, con nombre | 49.722 |
| bytes sin identificar | 0 |
| instrucciones | 16.335 |
| instrucciones comentadas | 8.644 (52,9 %) |
| rutinas y etiquetas | 1.606 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `portada.asm` | la pantalla de carga |
| `arranque.asm` | busca RAM y muda la primera mitad del partido |
| `partido.asm` | el partido: datos, menús, campeonato y juego |
| `pruebas.asm` | las cinco pruebas |
| `programa.asm` | los dibujos, la biblioteca y el dibujante de las pruebas |
| `ranuras.asm`, `traslado_0.asm`, `traslado_1.asm` y `traslado_2.asm` | buscan RAM y llevan cada trozo a su sitio |
| `sobra.asm` | un byte de más |

| En `partido.asm` | |
|---|---|
| `jornada_siguiente` (0x7772) | la jornada siguiente |
| `juega_o_sortea` (0x7F98) | sortear un partido |
| `gol_de_oro` (0x9076) | el gol de la prórroga |
| `es_gol` (0x9B41) | es gol |
| `da_en_el_poste` (0x9B95) | da en el palo |
| `pita_falta` (0x9C54) | la falta |
| `marca_a_su_par` (0xAA29) | marcar a su par |
| `la_para` (0xAB85) | la para el portero |
| `va_a_la_banda` (0xB596) | el ordenador va a la banda |
| `esta_para_tirar` (0xB609) | está para tirar |

| En `pruebas.asm` | |
|---|---|
| `prueba_acabada` (0x40A9) | la cuenta de puntos |
| `presenta_prueba` (0x4263) | anunciar la prueba, con el truco |
| `regates` (0x4913) | regates |
| `mide_la_caida` (0x5C38) | dónde cae el pase |
| `pausa_de_prueba` (0x5FEF) | la 6 y la 9 |
| `remates` (0x5FFD) | remates |
| `control_de_balon` (0x6326) | control de balón |
| `penaltis` (0x67D7) | penaltis |
| `adonde_va_el_portero` (0x68FD) | adónde se tira el portero |

## Uno compilado y otro a mano

**El partido no está escrito a mano en ensamblador: lo sacó un compilador.** Se nota en que cada orden sale siempre con la misma ristra de instrucciones. `tools/compilado.py` lo vuelve a leer como órdenes. Super Skills, en cambio, sí es ensamblador escrito a mano. Las dos caras comparten la biblioteca y casi el mismo dibujante.

## Cómo se pinta

- **No hay sprites.** El campo se monta en memoria con fichas de 16 por 16 puntos, se le mezclan encima los jugadores y el balón, y se manda un cuadro de 144 por 144 (0xCEA7 de `partido.asm`).
- **Los jugadores se mueven de cuatro en cuatro puntos** y la cámara va con el balón.
- **Cada marcador saca al suyo**: el 2 marca al 4, el 3 al 3 y el 4 al 2 (0xAA29).
