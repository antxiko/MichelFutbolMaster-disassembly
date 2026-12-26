# Secretos y fallos

## FAFULIN FAFULON

![el truco](../imagenes/truco_fafulin.gif)

En Super Skills, en la pantalla que anuncia cada prueba, escribe **`FAFULIN FAFULON`**, con el espacio. **La da por superada con 20 aciertos y deja las vidas en cuatro** (0x4263 de `pruebas.asm`). Vale en todas. Una letra mal y empieza la prueba.

El programador firma Javier Fafula, y el primero de la lista de récords es FAFULA.

## Los 48 bytes que faltan

![la cinta sin arreglar](../imagenes/cinta_sin_arreglar.gif)

*La cinta tal cual: el portero sale roto, y al estirarse a la derecha el juego se cuelga.*

A uno de los ficheros de Super Skills **le falta el final**. Los dibujos seguían 48 bytes más, y ahí estaba el portero estirado a la derecha (0x7CA4). Como su tamaño también falta, el juego lee lo que haya en la memoria: si hay ceros, se pone a copiar 64 KB y **se cuelga**; con otra cosa, el portero simplemente no se ve.

![lo que falta](../imagenes/lo_que_falta_en_la_cinta.png)

*Cómo sale, y cómo tendría que salir. **Se puede rehacer con la propia cinta**: los trozos que faltan son otros dibujos del mismo portero, uno de ellos en un espejo.*

Además, la carga escribe encima del portero cuando se balancea. Es el mismo descuido que en [Cosmic Sheriff](https://antxiko.github.io/CosmicSheriff-disassembly/es/): vuelven las interrupciones un paso antes de tiempo.

## El palo ayuda al ordenador

Un tiro al palo rebota hacia atrás. **Pero desde la dificultad 5, si tira el ordenador, el balón cambia de lado y sigue para dentro** (0x9B95 de `partido.asm`). Hemos repetido el mismo tiro con cuatro dificultades: con 1 y con 4 rebota; con 5 y con 7, gol.

## El sorteo que siempre gana el mismo

En una eliminatoria entre dos selecciones del ordenador, el resultado se sortea. Si sale empate, **se le da un gol más al que se nombra primero** (0x8554).

## Un campeonato con ORDENADOR

![el control cambiado](../imagenes/campeonato_memoria_sucia.png)

El partido no pone a cero todas sus variables. Según lo que hubiera en la memoria, quien juega el campeonato puede salir como ORDENADOR en vez de TECLADO 1. Se arregla pulsando la A o la B antes de empezar.

## La pausa es un mirador

![la pausa](../imagenes/pausa_y_camara.gif)

Con el partido parado, las teclas de moverse **llevan la cámara por todo el campo** (0x9218).

## Teclas que no se anuncian

- En las pruebas, **la 6 lo para todo y la 9 lo reanuda**.
- En el control de balón, la tecla del apóstrofo de un teclado internacional **salta a la prueba siguiente**. Suponemos que es un resto de las pruebas.

## Lo que se quedó en la cinta

- El programa que hablaba con el ordenador donde lo hacían, con su aviso: **`PDS ENGANCHADO EN LA 40002-2`** (0xB86E de `programa.asm`).
- Un trozo de los mensajes de un PC, `Bad command or file name` (0xD195 de `partido.asm`).
- La lectura de un joystick del Spectrum, que nadie usa.
- La palabra BALON y dos sonidos que no pide nadie.
