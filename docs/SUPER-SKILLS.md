# Super Skills

![the title](imagenes/titulo_pruebas.png)

Five events, always in the same order. After the fifth it goes back to the first, at a higher level. There are four lives.

**Beware: with this tape it hangs in the penalties.** 48 bytes of drawings are missing: [Secrets and bugs](SECRETS-AND-BUGS.html). The GIFs on this page have that mended in the memory.

| | Dribbling | Control | Long pass | Shots | Penalties |
|---|---|---|---|---|---|
| Attempts | 18 cones | touches | 6 | 10 | 10 |
| To pass, level 1 | 15 | 25 | 4 | 8 | 6 |
| Level 2 | 15 | 30 | 4 | 9 | 8 |
| Level 3 and up | 15 | 35 | 5 | 9 | 9 |
| Points per hit, level 1 | 35 | 25 | 60 | 40 | 75 |

The keys are Q, A, O, P and space, or the joystick; H pauses, and **ESC goes back to the title at any moment**.

![changing the keys](imagenes/redefinir_pruebas.gif)

## 1. Dribbling

![the dribbling](imagenes/regates.gif)

*You have to take the ball round the outside of each cone, and touch it in time so that it does not run away.*

![knocking down the cones](imagenes/cono_tirado.gif)

![losing the ball](imagenes/balon_perdido.gif)

[![the course](imagenes/campo_regates_1_peq.png)](imagenes/campo_regates_1.png)

*The course of the first level. In the other two the cones are closer together: [the second](imagenes/campo_regates_2.png) and [the third](imagenes/campo_regates_3.png).*

## 2. Ball control

![the control](imagenes/control_de_balon.gif)

The arrows say which way the ball goes. **Button and up, head and chest; button alone, knee; button and down, foot.** Each touch is faster.

![dropping it](imagenes/control_se_cae.gif)

[![the poses](imagenes/poses_de_control_peq.png)](imagenes/poses_de_control.png)

## 3. Long pass

![a pass](imagenes/pase_largo.gif)

For a moment you see where your team-mate is going to run. Then you aim and charge the power so that the ball lands where he is.

![a bad pass](imagenes/pase_malo.gif)

[![the eight runs](imagenes/caminos_de_pase_peq.png)](imagenes/caminos_de_pase.png)

*There are only eight runs.*

## 4. Shots at goal

![a shot](imagenes/remate.gif)

The other way round: somebody else passes, and you take the forward to where the ball lands.

![a missed shot](imagenes/remate_fallado.gif)

[![the eight runs](imagenes/caminos_de_remate_peq.png)](imagenes/caminos_de_remate.png)

## 5. Penalties

![goal](imagenes/penalti_gol.gif)

You choose one of five places and stop the power needle. We took all 325 possible penalties with the game's own routine:

- **With the needle right down it is never a goal.**
- **A little higher, both ends are always a goal**: the keeper does not get there.
- With more power he only saves it if he dives to the same place. And **he dives the way he is swaying**: you can see it coming (0x68FD in `pruebas.asm`).

![he saves it](imagenes/penalti_para_portero.gif)

![too weak](imagenes/penalti_flojo.gif)

## All five in a row

![the whole first level](imagenes/pruebas_enteras.gif)

*The first level, played with the keys and without losing a life: 2,420 points.*

![adding up the points](imagenes/cuenta_de_puntos.gif)

![a record](imagenes/fin_y_record.gif)
