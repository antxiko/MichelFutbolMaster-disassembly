# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `michel_a.tsx` (46,228 bytes, sha1 `7b1948181e5ece4ec417ba1d2618a2435b75fba0`) and `michel_b.tsx` (48,105 bytes, sha1 `3589b37335e3f50257ff31d1523cf5909d03340b`):

    make              # trace, listings, the tapes put together byte by byte and checks
    make test         # the listing tests
    make test_juego   # the game tests (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the ten listings, puts both tapes together from them, bugs and all, and compares them whole with the originals.

## The figures

| | |
|---|---|
| bytes in the ten listings | 85,425 |
| of which, code | 35,703 |
| and data, named | 49,722 |
| unidentified bytes | 0 |
| instructions | 16,335 |
| commented instructions | 8,644 (52.9%) |
| routines and labels | 1,606 |

It has not been tried on a real MSX.

## The listings

| | What it is |
|---|---|
| `portada.asm` | the loading screen |
| `arranque.asm` | looks for RAM and moves the first half of the match |
| `partido.asm` | the match: data, menus, tournament and game |
| `pruebas.asm` | the five events |
| `programa.asm` | the drawings, the library and the painter of the events |
| `ranuras.asm`, `traslado_0.asm`, `traslado_1.asm` and `traslado_2.asm` | look for RAM and take each piece to its place |
| `sobra.asm` | one byte too many |

| In `partido.asm` | |
|---|---|
| `jornada_siguiente` (0x7772) | the next round |
| `juega_o_sortea` (0x7F98) | drawing a match by lot |
| `gol_de_oro` (0x9076) | the goal in extra time |
| `es_gol` (0x9B41) | it is a goal |
| `da_en_el_poste` (0x9B95) | it hits the post |
| `pita_falta` (0x9C54) | the foul |
| `marca_a_su_par` (0xAA29) | marking his man |
| `la_para` (0xAB85) | the keeper saves it |
| `va_a_la_banda` (0xB596) | the computer goes to the wing |
| `esta_para_tirar` (0xB609) | in a place to shoot |

| In `pruebas.asm` | |
|---|---|
| `prueba_acabada` (0x40A9) | adding up the points |
| `presenta_prueba` (0x4263) | announcing the event, with the cheat |
| `regates` (0x4913) | dribbling |
| `mide_la_caida` (0x5C38) | where the pass lands |
| `pausa_de_prueba` (0x5FEF) | 6 and 9 |
| `remates` (0x5FFD) | shots at goal |
| `control_de_balon` (0x6326) | ball control |
| `penaltis` (0x67D7) | penalties |
| `adonde_va_el_portero` (0x68FD) | where the keeper dives |

## One compiled and one by hand

**The match is not assembly written by hand: a compiler produced it.** It shows in that each statement always comes out as the same string of instructions. `tools/compilado.py` reads it back as statements. Super Skills, on the other hand, is hand-written assembly. Both sides share the library and almost the same painter.

## How it is painted

- **There are no sprites.** The pitch is built in memory from tiles of 16 by 16 dots, the players and the ball are mixed on top, and a picture of 144 by 144 is sent over (0xCEA7 in `partido.asm`).
- **The players move four dots at a time** and the camera follows the ball.
- **Each marker has his man**: 2 marks 4, 3 marks 3 and 4 marks 2 (0xAA29).
