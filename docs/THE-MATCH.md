# The match

![the loading screen](imagenes/portada.png)

*The loading screen (0xA000 in `portada.asm`). The same on both sides of the tape.*

The tape holds **two games**: the match, on one side, and [Super Skills](SUPER-SKILLS.html), five skill events, on the other. The match is football seen from above, **six a side**, with eight national teams: friendlies against the computer or between two people, and a tournament for up to eight.

![the menu](imagenes/menu_partido.png)

*TOURNAMENT, FRIENDLY FOR 1 PLAYER, FRIENDLY FOR 2 PLAYERS, REDEFINE, DEMO.*

![from the menu to the match](imagenes/menu_y_pais.gif)

## The keys

| | Action | Up and down | Left and right |
|---|---|---|---|
| Keyboard 1 | space | Q and A | F and G |
| Keyboard 2 | cursor down | RETURN and SHIFT | cursor up and right |
| Joystick 1 and 2 | button | stick | stick |

H stops the match, and 9 switches between two speeds as you play. 0 and RETURN together let you quit.

![changing the keys](imagenes/redefinir_partido.gif)

![the two speeds](imagenes/cambio_de_velocidad.gif)

![quitting](imagenes/abandonar.gif)

## How it is played

- **With the ball**, holding the button charges the power; letting go kicks it the way you are facing.
- **Without the ball**, letting go of the button is a sliding tackle.
- **With the ball in the air**, holding the button makes you jump and head it.
- **The keeper moves by himself.** At higher difficulty the computer's runs faster.
- A match lasts from 2 to 90 minutes, and they are **real minutes**.

![a goal](imagenes/gol.gif)

![the tackle](imagenes/entrada_al_suelo.gif)

![a header](imagenes/de_cabeza.gif)

![a save](imagenes/parada.gif)

## The fouls

![the pitch, by zones](imagenes/campo_zonas_en.png)

*In yellow, where a foul is a penalty. In red, where the computer shoots from.*

**A tackle from behind is a foul only in the first three instants; from the front, always; from the side, never** (0xA2C4 in `partido.asm`). There are no cards.

![a foul](imagenes/falta.gif)

![a penalty](imagenes/penalti.gif)

![a penalty saved](imagenes/penalti_parado.gif)

## The set pieces

![corner](imagenes/corner.gif)

![goal kick](imagenes/saque_de_puerta.gif)

![throw-in](imagenes/saque_de_banda.gif)

Each one has its own line-up on file: 28 in all, 14 per team.

[![team 1's](imagenes/saques_equipo_1_en_peq.png)](imagenes/saques_equipo_1_en.png)

[![team 2's](imagenes/saques_equipo_2_en_peq.png)](imagenes/saques_equipo_2_en.png)

## What the computer does

- It runs along the wing until past the halfway line and then heads for the middle.
- **It always shoots from the same rectangle**, to the side the keeper leaves open. Now and then it gets it wrong on purpose: less so, the higher the difficulty (0xB6A7).
- It passes the ball at random.
- At top difficulty **it does not commit a single foul**.
- And from difficulty 5 on, [the post helps it](SECRETS-AND-BUGS.html).

## The tournament

![the tournament](imagenes/campeonato.gif)

Two groups of four, playing each other once; two go through from each, and then semi-finals and final. **The difficulty goes up by itself**: 1, 2 and 3 in the rounds, 5 or 6 in the semi-finals and 7 in the final. The computer's own matches are drawn by lot.

![results](imagenes/resultados_3.png)

![the table](imagenes/clasificacion_final.png)

![the semi-finals and the final](imagenes/campeon.png)

A drawn knock-out match goes to extra time, with no clock: **the first to score wins**.

![extra time](imagenes/prorroga.gif)

## A whole match

![half-time](imagenes/descanso.gif)

![a four-minute match](imagenes/partido_entero.gif)

![the demo](imagenes/demostracion.gif)

*The GIFs of fouls, set pieces, save, header, half-time, extra time and tournament are set up by writing the ball, the players or the clock into the memory. The goal, the tackle and the whole match, with the keys only.*
