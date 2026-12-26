# El partido

![la pantalla de carga](../imagenes/portada.png)

*La pantalla de carga (0xA000 de `portada.asm`). La misma en las dos caras de la cinta.*

La cinta lleva **dos juegos**: el partido, en una cara, y [Super Skills](SUPER-SKILLS.html), cinco pruebas de habilidad, en la otra. El partido es fútbol visto desde arriba, **seis contra seis**, con ocho selecciones: amistosos contra el ordenador o entre dos personas, y un campeonato de hasta ocho.

![el menú](../imagenes/menu_partido.png)

![del menú al partido](../imagenes/menu_y_pais.gif)

## Las teclas

| | Acción | Arriba y abajo | Izquierda y derecha |
|---|---|---|---|
| Teclado 1 | espacio | Q y A | F y G |
| Teclado 2 | cursor abajo | RETURN y SHIFT | cursor arriba y derecha |
| Joystick 1 y 2 | botón | palanca | palanca |

La H para el partido, y la 9 cambia entre dos velocidades sin dejar de jugar. Con 0 y RETURN a la vez se puede abandonar.

![cambiar las teclas](../imagenes/redefinir_partido.gif)

![las dos velocidades](../imagenes/cambio_de_velocidad.gif)

![abandonar](../imagenes/abandonar.gif)

## Cómo se juega

- **Con el balón**, apretar el botón carga la fuerza; al soltarlo se chuta hacia donde se mira.
- **Sin el balón**, soltar el botón es tirarse al suelo a por él.
- **Con el balón alto**, tener el botón apretado hace saltar a rematar de cabeza.
- **El portero se mueve solo.** Con más dificultad, el del ordenador corre más.
- El partido dura de 2 a 90 minutos, y son **minutos de verdad**.

![un gol](../imagenes/gol.gif)

![la entrada](../imagenes/entrada_al_suelo.gif)

![de cabeza](../imagenes/de_cabeza.gif)

![una parada](../imagenes/parada.gif)

## Las faltas

![el campo, por zonas](../imagenes/campo_zonas.png)

*En amarillo, donde una falta es penalti. En rojo, desde donde tira el ordenador.*

**Entrar por detrás es falta solo en los tres primeros instantes; de frente, siempre; de lado, nunca** (0xA2C4 de `partido.asm`). No hay tarjetas.

![una falta](../imagenes/falta.gif)

![un penalti](../imagenes/penalti.gif)

![un penalti parado](../imagenes/penalti_parado.gif)

## Los saques

![córner](../imagenes/corner.gif)

![saque de puerta](../imagenes/saque_de_puerta.gif)

![saque de banda](../imagenes/saque_de_banda.gif)

Cada saque tiene su colocación guardada: 28 en total, 14 por equipo.

[![las del equipo 1](../imagenes/saques_equipo_1_peq.png)](../imagenes/saques_equipo_1.png)

[![las del equipo 2](../imagenes/saques_equipo_2_peq.png)](../imagenes/saques_equipo_2.png)

## Lo que hace el ordenador

- Corre por la banda hasta pasar del centro y luego se va hacia el medio.
- **Tira siempre desde el mismo rectángulo**, y al lado que el portero deja libre. A veces se equivoca a propósito: menos, cuanta más dificultad (0xB6A7).
- Pasa el balón al azar.
- Con la dificultad al máximo **no hace ni una falta**.
- Y desde la dificultad 5, [el palo le ayuda](SECRETOS-Y-FALLOS.html).

## El campeonato

![el campeonato](../imagenes/campeonato.gif)

Dos grupos de cuatro, a una vuelta; pasan dos de cada uno, y de ahí a semifinales y final. **La dificultad sube sola**: 1, 2 y 3 en las jornadas, 5 o 6 en semifinales y 7 en la final. Los partidos del ordenador se sortean.

![resultados](../imagenes/resultados_3.png)

![la clasificación](../imagenes/clasificacion_final.png)

![las semifinales y la final](../imagenes/campeon.png)

En una eliminatoria empatada hay prórroga, sin reloj: **el primero que marca, gana**.

![la prórroga](../imagenes/prorroga.gif)

## Un partido entero

![el descanso](../imagenes/descanso.gif)

![un partido de cuatro minutos](../imagenes/partido_entero.gif)

![la demostración](../imagenes/demostracion.gif)

*Los GIF de faltas, saques, parada, cabezazo, descanso, prórroga y campeonato están preparados escribiendo en la memoria el balón, los jugadores o el reloj. El gol, la entrada y el partido entero, solo con las teclas.*
