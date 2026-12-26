# Super Skills

![el título](../imagenes/titulo_pruebas.png)

Cinco pruebas, siempre en el mismo orden. Tras la quinta se vuelve a la primera, con más nivel. Hay cuatro vidas.

**Ojo: con esta cinta se cuelga en los penaltis.** Le faltan 48 bytes de dibujos: [Secretos y fallos](SECRETOS-Y-FALLOS.html). Los GIF de esta página llevan ese arreglo puesto en la memoria.

| | Regates | Control | Pase largo | Remates | Penaltis |
|---|---|---|---|---|---|
| Intentos | 18 conos | toques | 6 | 10 | 10 |
| Para pasar, nivel 1 | 15 | 25 | 4 | 8 | 6 |
| Nivel 2 | 15 | 30 | 4 | 9 | 8 |
| Nivel 3 y siguientes | 15 | 35 | 5 | 9 | 9 |
| Puntos por acierto, nivel 1 | 35 | 25 | 60 | 40 | 75 |

Las teclas son Q, A, O, P y espacio, o el joystick; H para, y **ESC vuelve al título en cualquier momento**.

![cambiar las teclas](../imagenes/redefinir_pruebas.gif)

## 1. Regates

![los regates](../imagenes/regates.gif)

*Hay que pasar cada cono con el balón por fuera, y tocarlo a tiempo para que no se vaya.*

![tira los conos](../imagenes/cono_tirado.gif)

![pierde el balón](../imagenes/balon_perdido.gif)

[![el recorrido](../imagenes/campo_regates_1_peq.png)](../imagenes/campo_regates_1.png)

*El recorrido del primer nivel. En los otros dos, los conos están más juntos: [el segundo](../imagenes/campo_regates_2.png) y [el tercero](../imagenes/campo_regates_3.png).*

## 2. Control de balón

![el control](../imagenes/control_de_balon.gif)

Las flechas dicen a qué lado va el balón. **Botón y arriba, cabeza y pecho; solo botón, rodilla; botón y abajo, pie.** Cada toque va más deprisa.

![se cae](../imagenes/control_se_cae.gif)

[![las posturas](../imagenes/poses_de_control_peq.png)](../imagenes/poses_de_control.png)

## 3. Pase largo

![un pase](../imagenes/pase_largo.gif)

Se ve un momento por dónde va a correr el compañero. Luego hay que apuntar y cargar la fuerza para que el balón caiga donde él.

![un pase malo](../imagenes/pase_malo.gif)

[![los ocho caminos](../imagenes/caminos_de_pase_peq.png)](../imagenes/caminos_de_pase.png)

*Solo hay ocho caminos.*

## 4. Remates

![un remate](../imagenes/remate.gif)

Al revés: pasa el otro, y hay que llevar al delantero adonde cae el balón.

![un remate fallado](../imagenes/remate_fallado.gif)

[![los ocho caminos](../imagenes/caminos_de_remate_peq.png)](../imagenes/caminos_de_remate.png)

## 5. Penaltis

![gol](../imagenes/penalti_gol.gif)

Se elige uno de cinco sitios y se para la aguja de la potencia. Hemos tirado los 325 penaltis posibles con la rutina del juego:

- **Con la aguja abajo del todo no es gol nunca.**
- **Un poco más arriba, a los dos extremos es gol siempre**: el portero no llega.
- Con más fuerza, solo lo para si se tira al mismo sitio. Y **se tira hacia donde se está balanceando**: se le ve venir (0x68FD de `pruebas.asm`).

![lo para](../imagenes/penalti_para_portero.gif)

![demasiado flojo](../imagenes/penalti_flojo.gif)

## Las cinco seguidas

![el primer nivel entero](../imagenes/pruebas_enteras.gif)

*El primer nivel, jugado con las teclas y sin perder una vida: 2.420 puntos.*

![la cuenta de puntos](../imagenes/cuenta_de_puntos.gif)

![un récord](../imagenes/fin_y_record.gif)
