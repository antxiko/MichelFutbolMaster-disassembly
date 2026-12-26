# Secrets and bugs

## FAFULIN FAFULON

![the cheat](imagenes/truco_fafulin.gif)

In Super Skills, on the screen that announces each event, type **`FAFULIN FAFULON`**, with the space. **It counts the event as passed with 20 hits and sets the lives to four** (0x4263 in `pruebas.asm`). It works in all of them. One wrong letter and the event starts.

The programmer signs as Javier Fafula, and the first name on the list of records is FAFULA.

## The 48 missing bytes

![the tape as it is](imagenes/cinta_sin_arreglar.gif)

*The tape as it is: the keeper comes out broken, and when he dives to the right the game hangs.*

One of the files of Super Skills **is missing its end**. The drawings went on for 48 more bytes, and there was the keeper diving to the right (0x7CA4). As his size is missing too, the game reads whatever is in the memory: if there are zeros it sets about copying 64 KB and **hangs**; with anything else, the keeper simply is not seen.

![what is missing](imagenes/lo_que_falta_en_la_cinta.png)

*How he comes out, and how he should. **He can be rebuilt from the tape itself**: the missing pieces are other drawings of the same keeper, one of them in a mirror.*

On top of that, loading writes over the keeper as he sways. It is the same slip as in [Cosmic Sheriff](https://antxiko.github.io/CosmicSheriff-disassembly/): the interrupts come back one step too early.

## The post helps the computer

A shot against the post bounces back. **But from difficulty 5 on, if the computer shoots, the ball changes side and goes on in** (0x9B95 in `partido.asm`). We repeated the same shot at four difficulties: at 1 and 4 it bounces back; at 5 and 7, goal.

## The draw that the same one always wins

In a knock-out match between two of the computer's teams the result is drawn by lot. If it comes out level, **the one named first is given an extra goal** (0x8554).

## A tournament with COMPUTER

![the wrong control](imagenes/campeonato_memoria_sucia.png)

The match does not set all its variables to zero. Depending on what was in the memory, whoever plays the tournament may come out as ORDENADOR (computer) instead of TECLADO 1 (keyboard 1). Pressing A or B before starting puts it right.

## The pause is a lookout

![the pause](imagenes/pausa_y_camara.gif)

With the match stopped, the movement keys **take the camera all over the pitch** (0x9218).

## Keys that are not announced

- In the events, **6 stops everything and 9 sets it going again**.
- In the ball control, the apostrophe key of an international keyboard **jumps to the next event**. We suppose it is left over from testing.

## What was left on the tape

- The program that talked to the computer it was made on, with its message: **`PDS ENGANCHADO EN LA 40002-2`** ("PDS hooked at 40002-2", 0xB86E in `programa.asm`).
- A scrap of a PC's messages, `Bad command or file name` (0xD195 in `partido.asm`).
- The reading of a Spectrum joystick, which nobody uses.
- The word BALON (ball) and two sounds nobody asks for.
