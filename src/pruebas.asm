; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - las cinco pruebas de habilidad (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Lo que este listado usa de fuera: rutinas de los otros y variables que no estan en este fichero.
; ----------------------------------------------------------------------
espera_cuadro:	equ 0x0b76f	; programa: Un cuadro y un poco mas
pinta_pantalla_de_prueba:	equ 0x0b77a	; programa: El marco, si no estaba, los aciertos que hacen falta y los que lleva
pinta_titulo:	equ 0x0b7a6	; programa
borra_pieza:	equ 0x0b98a	; programa: p1 = linea y columna, p5 lineas, p6 bytes de ancho: llena de ceros
pinta_puntos:	equ 0x0b9e4	; programa: p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
pinta_colores:	equ 0x0ba4a	; programa: Los atributos, uno por caracter, con el formato del Spectrum
arranque_maquina:	equ 0x0bb41	; programa: RAM en la pagina 1, el VDP, la interrupcion y la memoria. Solo la primera vez hace lo ultimo
borra_y_quita_el_marco:	equ 0x0bc70	; programa
lee_filas:	equ 0x0bd07	; programa: Las nueve filas del teclado y los dos mandos
que_tecla:	equ 0x0bd9a	; programa: La primera tecla pulsada y su letra. 0xFF si no hay
mira_tecla:	equ 0x0bdc8	; programa: Z si la tecla A esta pulsada
tecla_pulsada:	equ 0x0bde2	; programa: A y HL = 0 si esta pulsada; 0xFF si no
azar:	equ 0x0bded	; programa: HL y A al azar: la semilla mas R, por 105
lee_texto:	equ 0x0be32	; programa: p1 letras como mucho, en p2: RETURN acaba y la de borrar vuelve atras
multiplica:	equ 0x0bead	; programa: HL = HL x BC. 0xB8D4 dice si se ha pasado
divide:	equ 0x0bed9	; programa: HL = HL / BC; el resto, en 0xB8D5
espera_tecla:	equ 0x0bf08	; programa: Espera a que no haya ninguna y luego a que se pulse una. A = su letra
tecla_ahora:	equ 0x0bf17	; programa: La que este pulsada, tras una espera corta
escribe_byte:	equ 0x0bf4d	; programa: El numero A, con dos o tres cifras
escribe_letra:	equ 0x0bfa7	; programa: El caracter 3 sale rojo
prepara_sonido:	equ 0x0c102	; programa: Los tres canales parados y los efectos en la interrupcion
lanza_efecto:	equ 0x0c12e	; programa: p1 = lo que dura cada paso, p2 = los datos. Alterna los canales A y B
prepara_campo:	equ 0x0c384	; programa: p1 el mapa, p2 las fichas y p3 el ancho: lo escribe dentro de la rutina que monta el campo
monta_campo:	equ 0x0c39a	; programa: p1 = la linea y p2 = la columna de la esquina que se ve. Diez por diez fichas de 16 x 16 en el bufer, y lo corre lo que falte
pinta_dibujo:	equ 0x0c4d9	; programa: p1 = linea, p2 = columna, p3 = el dibujo (lineas, bytes y datos: cada byte de mascara lleva detras el suyo), p4 bit 7: de abajo arriba; bits 0 y 6: camiseta del color del campo. Lo recorta por los cuatro lados y lo escribe todo dentro de sus instrucciones
vuelca_campo:	equ 0x0c6e4	; programa: 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, desde la fila 1 y la columna 5

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l5a03h:	equ 0x05a03

; ======================================================================
; CODIGO 0x4000..0x40e1  (225 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== SUPER SKILLS: LAS CINCO PRUEBAS =====
; Regates, control de balon, pase largo, remates y penaltis, en ese orden y otra vez desde el principio con un nivel mas. La dificultad
; sube hasta el nivel 3 y ahi se queda. Las variables van metidas entre las rutinas (src/variables_b.txt).
; Estas direcciones son las de la pagina 1 (0x4000-0x7FFF) y las primeras de la 2; el resto, en src/programa.asm.
; ----------------------------------------------------------------------
pruebas:
	di			;4000
	ld hl,0ca3ah		;4001   ; los ultimos dibujos, de donde los deja la cinta...
	ld de,0dc9ah		;4004   ; ...a despues del bufer del campo, que va a ocupar su sitio
	ld bc,00f98h		;4007   ; 3.992 bytes
	ldir		;400a
de_nuevo:
	di			;400c   ; la pila, la RAM y la interrupcion
	call arranque_maquina		;400d
	di			;4010
	call prepara_sonido		;4011   ; los sonidos
titulo:
	di			;4014
	ld a,000h		;4015   ; sin pausa
	ld (0b8bdh),a		;4017   ; jugando
	call marca_mando		;401a   ; marca el mando que hay elegido
	call arranque_maquina		;401d
	halt			;4020   ; dos cuadros
	halt			;4021
	di			;4022
	call pinta_titulo		;4023   ; el marco
escribe_titulo:
	ld hl,04740h		;4026   ; texto menu
	call escribe		;4029
	di			;402c   ; sin interrupciones: el teclado se lee aqui mismo
	ld hl,0ffdch		;402d   ; la paciencia, 65.500 vueltas
	ld (04132h),hl		;4030   ; paciencia
espera_en_titulo:
	ld hl,(04132h)		;4033   ; paciencia
	dec hl			;4036   ; una vuelta menos
	ld (04132h),hl		;4037   ; paciencia
	ld a,h			;403a   ; a cero?
	or l			;403b
	jp z,pantalla_records		;403c   ; nadie toca nada: los records
	call lee_filas		;403f   ; las filas del teclado
	ld a,000h		;4042   ; la 0: a jugar
	call tecla_pulsada		;4044
	jr z,empieza		;4047
	ld a,001h		;4049   ; la 1: teclado
	call tecla_pulsada		;404b
	ld a,000h		;404e   ; 0: teclado
	jp z,cambia_mando		;4050
	ld a,002h		;4053   ; la 2: joystick
	call tecla_pulsada		;4055
	ld a,001h		;4058   ; 1: joystick
	jp z,cambia_mando		;405a
	ld a,003h		;405d   ; la 3: redefinir
	call tecla_pulsada		;405f
	jp z,redefinir		;4062
	ld a,(0412dh)		;4065   ; con el joystick, el boton tambien empieza
	and a			;4068
	jr z,L_4075		;4069   ; si con joystick es 0
	ld hl,(0412eh)		;406b   ; teclas elegidas
	call lee_mandos		;406e
	bit 4,e		;4071   ; el bit 4 es el boton
	jr nz,empieza		;4073
L_4075:
	jp espera_en_titulo		;4075
empieza:
	ei			;4078
	ld a,004h		;4079   ; cuatro vidas
	ld (053aeh),a		;407b   ; vidas
	ld hl,00000h		;407e   ; y ni un punto
	ld (04135h),hl		;4081   ; puntos
	ld a,001h		;4084   ; nivel 1
	ld (04131h),a		;4086   ; nivel
	ld (053adh),a		;4089   ; dificultad
primera_prueba:
	ld a,000h		;408c   ; la primera
	ld (04130h),a		;408e   ; prueba
siguiente_prueba:		; Dice cual toca y salta a ella metiendo su direccion en la pila
	call presenta_prueba		;4091
	ld a,(04130h)		;4094   ; prueba
	add a,a			;4097   ; dos bytes por prueba
	ld c,a			;4098
	ld b,000h		;4099
	ld hl,040e1h		;409b   ; la tabla de las pruebas
	add hl,bc			;409e   ; la direccion
	ld e,(hl)			;409f
	inc hl			;40a0
	ld d,(hl)			;40a1
	push de			;40a2   ; se la deja a la pila, y el ret salta alli
	ld a,001h		;40a3   ; ya vale la pausa
	ld (0b8bdh),a		;40a5   ; jugando
	ret			;40a8   ; a la prueba
prueba_acabada:		; Aqui vuelven todas: cuenta los puntos y, si quedan vidas, a por la siguiente
	call arranque_maquina		;40a9   ; la pila y la pantalla, como al principio
	ei			;40ac
	ld a,000h		;40ad
	ld (0b8bdh),a		;40af   ; jugando
	call cuenta_puntos		;40b2   ; los puntos
	ld a,(053aeh)		;40b5   ; vidas
	cp 001h		;40b8   ; sin vidas?
	jp c,se_acabo		;40ba   ; si vidas < 1
	ld a,(04130h)		;40bd   ; la siguiente
	inc a			;40c0
	ld (04130h),a		;40c1   ; prueba
	cp 005h		;40c4   ; cinco pruebas
	jr c,siguiente_prueba		;40c6   ; si prueba + 1 < 5
	ld a,(04131h)		;40c8   ; y otra vuelta, un nivel mas
	inc a			;40cb
	ld (04131h),a		;40cc   ; nivel
	cp 004h		;40cf   ; la dificultad no pasa de 3
	jr c,L_40D5		;40d1   ; si nivel + 1 < 4
	ld a,003h		;40d3
L_40D5:
	ld (053adh),a		;40d5   ; dificultad
	jp primera_prueba		;40d8
se_acabo:		; GAME OVER, y los records si toca
	call mira_record		;40db
	jp titulo		;40de

; ----------------------------------------------------------------------
; DATOS tabla_pruebas: Las cinco rutinas, en el orden en que se juegan:
;   regates, control de balon, pase largo, remates y penaltis
;   0x40e1..0x40eb  (10 bytes)
DATA_tabla_pruebas:
	defw 04913h,06326h,0552bh,05ffdh,067d7h	; 40e1

; ======================================================================
; CODIGO 0x40eb..0x412d  (66 bytes)
; ======================================================================


cambia_mando:
	ld (0412dh),a		;40eb   ; con joystick
	call marca_mando		;40ee   ; lo marca en el menu
	jp escribe_titulo		;40f1   ; y repinta el texto
marca_mando:		; El elegido, en azul celeste; y pone su tecla de pausa en la interrupcion
	ld bc,02005h		;40f4   ; magenta y dos espacios
	ld (04746h),bc		;40f7   ; los dos sin marcar
	ld (04758h),bc		;40fb
	ld a,(0412dh)		;40ff   ; con joystick
	ld de,04900h		;4102   ; las teclas del teclado
	ld hl,04746h		;4105   ; su texto
	and a			;4108
	jr z,L_4111		;4109   ; si con joystick es 0
	ld hl,04758h		;410b   ; el del joystick
	ld de,04906h		;410e   ; o las del joystick
L_4111:
	ld (0412eh),de		;4111   ; teclas elegidas
	push hl			;4115   ; HL = el texto que se marca
	ex de,hl			;4116   ; la sexta es la de la pausa
	ld bc,00005h		;4117
	add hl,bc			;411a
	ld c,(hl)			;411b
	ld b,000h		;411c   ; la letra de su pausa
	ld hl,0b924h		;411e   ; su letra
	add hl,bc			;4121
	ld a,(hl)			;4122
	ld (0bd48h),a		;4123   ; al cp de 0xBD47
	pop hl			;4126
	ld (hl),007h		;4127   ; celeste
	inc hl			;4129   ; y una coma, que es una flecha
	ld (hl),02ch		;412a
	ret			;412c

; ----------------------------------------------------------------------
; DATOS con_teclado: 0, teclado; 1, joystick
;   0x412d..0x412e  (1 bytes)
DATA_con_teclado:
	defb 000h	; 412d

; ----------------------------------------------------------------------
; DATOS de_donde_se_leen: Las seis teclas que se miran: 0x4900 o 0x4906
;   0x412e..0x4130  (2 bytes)
DATA_de_donde_se_leen:
	defw 04900h	; 412e  -> DATA_teclas_teclado

; ----------------------------------------------------------------------
; DATOS prueba_actual: De 0 a 4
;   0x4130..0x4131  (1 bytes)
DATA_prueba_actual:
	defb 000h	; 4130

; ----------------------------------------------------------------------
; DATOS nivel_escrito
;   0x4131..0x4132  (1 bytes)
DATA_nivel_escrito:
	defb 001h	; 4131

; ----------------------------------------------------------------------
; DATOS lo_que_se_espera
;   0x4132..0x4134  (2 bytes)
DATA_lo_que_se_espera:
	defw 003e8h	; 4132

; ----------------------------------------------------------------------
; DATOS marco_pintado: 1 si el marco ya esta en la pantalla
;   0x4134..0x4135  (1 bytes)
DATA_marco_pintado:
	defb 000h	; 4134

; ----------------------------------------------------------------------
; DATOS puntuacion
;   0x4135..0x4137  (2 bytes)
DATA_puntuacion:
	defw 00000h	; 4135

; ----------------------------------------------------------------------
; DATOS el_record: 8.000 de salida, como el primero de la lista
;   0x4137..0x4139  (2 bytes)
DATA_el_record:
	defw 01f40h	; 4137

; ----------------------------------------------------------------------
; DATOS records: Los diez: puntos y nombre de ocho letras. En la cinta, FAFULA
;   8.000, OSCAR 7.500, SERGIO 7.000, IGNACIO 6.500... JOSE 1.000
;   0x4139..0x419d  (100 bytes)
DATA_records:
	defb 040h,01fh,046h,041h,046h,055h,04ch,041h,02eh,02eh	; 4139  @.FAFULA..
	defb 04ch,01dh,04fh,053h,043h,041h,052h,02eh,02eh,02eh	; 4143  L.OSCAR...
	defb 058h,01bh,053h,045h,052h,047h,049h,04fh,02eh,02eh	; 414d  X.SERGIO..
	defb 064h,019h,049h,047h,04eh,041h,043h,049h,04fh,02eh	; 4157  d.IGNACIO.
	defb 070h,017h,041h,04ch,042h,045h,052h,054h,04fh,02eh	; 4161  p.ALBERTO.
	defb 088h,013h,046h,045h,052h,04eh,041h,04eh,044h,04fh	; 416b  ..FERNANDO
	defb 0a0h,00fh,052h,04fh,042h,045h,052h,054h,04fh,02eh	; 4175  ..ROBERTO.
	defb 0b8h,00bh,04dh,041h,052h,043h,04fh,053h,02eh,02eh	; 417f  ..MARCOS..
	defb 0d0h,007h,04ch,04fh,052h,045h,04eh,05ah,04fh,02eh	; 4189  ..LORENZO.
	defb 0e8h,003h,04ah,04fh,053h,045h,02eh,02eh,02eh,02eh	; 4193  ..JOSE....

; ======================================================================
; CODIGO 0x419d..0x4253  (182 bytes)
; ======================================================================


mira_record:		; El primero que tenga menos puntos deja su sitio
	ei			;419d
	ld ix,04139h		;419e   ; el primer puesto
	ld b,00ah		;41a2   ; diez puestos
L_41A4:
	push bc			;41a4   ; los que quedan
	ld de,(04135h)		;41a5   ; los puntos de ahora
	ld l,(ix+000h)		;41a9   ; los del puesto
	ld h,(ix+001h)		;41ac   ; el byte alto
	and a			;41af   ; sin acarreo, para restar
	sbc hl,de		;41b0   ; tiene menos?
	jr c,entra_en_la_lista		;41b2   ; este si tiene menos
	ld bc,0000ah		;41b4   ; diez bytes por puesto
	add ix,bc		;41b7   ; el puesto de abajo
	pop bc			;41b9
	djnz L_41A4		;41ba
	call fin_y_puntos		;41bc   ; no entra
	call espera_tecla		;41bf   ; espera una tecla
	call borra_y_quita_el_marco		;41c2
	ret			;41c5
entra_en_la_lista:
	pop bc			;41c6
	ld a,00ah		;41c7   ; que puesto
	sub b			;41c9
	ld (04255h),a		;41ca   ; puesto
	push de			;41cd   ; se guardan mientras suena
	push ix		;41ce
	call fin_y_puntos		;41d0   ; GAME OVER
	ld hl,04727h		;41d3   ; NUEVO RECORD
	call escribe		;41d6   ; NUEVO RECORD
	call suena_superada		;41d9
	call borra_y_quita_el_marco		;41dc
	pop ix		;41df
	pop de			;41e1
	ld a,(04255h)		;41e2   ; si es el decimo
	cp 009h		;41e5   ; el ultimo no mueve a nadie
	jr z,L_41FD		;41e7   ; si puesto es 9
	push ix		;41e9   ; cuantos bytes hay hasta el final
	pop bc			;41eb
	ld hl,04193h		;41ec   ; los de debajo, un puesto mas abajo
	and a			;41ef
	sbc hl,bc		;41f0
	ld c,l			;41f2
	ld b,h			;41f3   ; tantos bytes
	inc bc			;41f4   ; y uno
	ld de,mira_record		;41f5   ; adonde
	ld hl,04193h		;41f8   ; desde donde, de atras adelante
	lddr		;41fb
L_41FD:
	ld hl,(04135h)		;41fd   ; sus puntos
	ld (ix+000h),l		;4200   ; sus puntos
	ld (ix+001h),h		;4203   ; el byte alto
	push ix		;4206
	pop hl			;4208   ; y ocho puntos donde ira el nombre
	inc hl			;4209   ; salta los dos bytes de los puntos
	ld b,008h		;420a   ; ocho letras
L_420C:
	inc hl			;420c
	ld (hl),02eh		;420d   ; ocho puntos en el sitio del nombre
	djnz L_420C		;420f
	ld (04253h),ix		;4211   ; se apunta donde va
	call escribe_records		;4215   ; la lista
	ld a,(04255h)		;4218   ; puesto
	add a,a			;421b   ; dos filas por puesto
	add a,004h		;421c
	ld l,a			;421e
	ld h,009h		;421f
	ld (04457h),hl		;4221   ; columna 9
	ld (0b8c0h),hl		;4224   ; donde se teclea
	ld hl,00008h		;4227   ; ocho letras
	ld (0c9d2h),hl		;422a   ; p1
	call lee_texto		;422d   ; que lo escriba
	ld hl,0b8d7h		;4230   ; lo tecleado
	ld de,(04253h)		;4233   ; su ficha
	inc de			;4237
	inc de			;4238   ; salta los puntos
	ld b,008h		;4239
L_423B:
	ld a,(hl)			;423b   ; una letra
	cp 020h		;423c
	jr c,L_4249		;423e   ; solo las letras y los signos de siempre
	cp 05bh		;4240
	jr nc,L_4249		;4242   ; ni lo que hay detras de la Z
	ld (de),a			;4244
	inc hl			;4245
	inc de			;4246
	djnz L_423B		;4247   ; a la lista
L_4249:
	call escribe_records		;4249
	call espera_tecla		;424c   ; espera una tecla
	call borra_y_quita_el_marco		;424f
	ret			;4252

; ----------------------------------------------------------------------
; DATOS su_sitio_en_la_lista
;   0x4253..0x4255  (2 bytes)
DATA_su_sitio_en_la_lista:
	defw 04139h	; 4253  -> DATA_records

; ----------------------------------------------------------------------
; DATOS su_puesto
;   0x4255..0x4256  (1 bytes)
DATA_su_puesto:
	defb 000h	; 4255

; ======================================================================
; CODIGO 0x4256..0x42e0  (138 bytes)
; ======================================================================


fin_y_puntos:		; GAME OVER, FINAL SCORE y los puntos
	ld hl,04706h		;4256   ; texto fin
	call escribe		;4259
	ld hl,(04135h)		;425c   ; los puntos, al final
	call 0bf58h		;425f
	ret			;4262
presenta_prueba:		; NIVEL, SKILL y el nombre, con las dos flechas encendidas a ratos. Cualquier tecla empieza; escribir FAFULIN FAFULON la da por superada
	xor a			;4263   ; ninguna letra buena aun
	ld (042e0h),a		;4264   ; letras buenas
espera_que_suelte:
	call tecla_ahora		;4267
	jr nz,presenta_prueba		;426a   ; mientras haya algo pulsado
	call borra_y_quita_el_marco		;426c
	call cabecera_de_prueba		;426f   ; NIVEL, SKILL y el nombre
flechas_encendidas:
	ld a,004h		;4272   ; la flecha de la izquierda del nombre
	ld hl,01038h		;4274   ; linea 56, columna 16
	call enciende_dibujo		;4277
	ld a,003h		;427a   ; la derecha
	ld hl,02a38h		;427c
	call enciende_dibujo		;427f   ; la de la derecha
	call espera_cuadro		;4282   ; dos cuadros
	call espera_cuadro		;4285
	call tecla_ahora		;4288   ; alguna tecla?
	jr nz,mira_la_palabra		;428b   ; si: a ver cual es
flechas_apagadas:
	ld a,004h		;428d
	ld hl,01038h		;428f
	call apaga_dibujo		;4292
	ld a,003h		;4295
	ld hl,02a38h		;4297   ; linea 56, columna 42
	call apaga_dibujo		;429a
	call espera_cuadro		;429d   ; y otros dos cuadros
	call espera_cuadro		;42a0
	call tecla_ahora		;42a3   ; nada pulsado
	jr z,flechas_encendidas		;42a6   ; sigue parpadeando
mira_la_palabra:
	ld a,(042e0h)		;42a8   ; las que lleva
	jr z,primera_letra		;42ab   ; la primera letra
	ld hl,042e1h		;42ad   ; la que toca
	ld c,a			;42b0
	ld b,000h		;42b1
	add hl,bc			;42b3   ; la que toca ahora
	ld c,(hl)			;42b4
	ld a,(0b8ceh)		;42b5   ; la pulsada
	cp c			;42b8
	jr nz,a_la_prueba		;42b9   ; otra cualquiera: a jugar
	jr letra_buena		;42bb   ; buena
primera_letra:		; La F
	ld a,(0b8ceh)		;42bd   ; tecla letra
	ld hl,042e1h		;42c0   ; palabra del truco
	cp (hl)			;42c3
	jr nz,a_la_prueba		;42c4   ; cualquier otra: a jugar
letra_buena:
	ld a,(042e0h)		;42c6   ; una mas
	inc a			;42c9
	ld (042e0h),a		;42ca   ; letras buenas
	ld hl,042e1h		;42cd   ; palabra del truco
	ld c,a			;42d0
	ld b,000h		;42d1
	add hl,bc			;42d3
	ld a,(hl)			;42d4   ; la que viene
	and a			;42d5
	jr z,$+27		;42d6   ; la palabra entera
suelta_la_letra:
	call tecla_ahora		;42d8
	jr nz,suelta_la_letra		;42db
	jr flechas_encendidas		;42dd   ; y a por la que viene
a_la_prueba:
	ret			;42df

; ----------------------------------------------------------------------
; DATOS letras_acertadas
;   0x42e0..0x42e1  (1 bytes)
DATA_letras_acertadas:
	defb 000h	; 42e0

; ----------------------------------------------------------------------
; DATOS palabra_del_truco: FAFULIN FAFULON
;   0x42e1..0x42f1  (16 bytes)
DATA_palabra_del_truco:
	defb 046h,041h,046h,055h,04ch,049h,04eh,020h,046h,041h,046h,055h,04ch,04fh,04eh,000h	; 42e1  FAFULIN FAFULON.

; ======================================================================
; CODIGO 0x42f1..0x4347  (86 bytes)
; ======================================================================


palabra_entera:		; Vuelve sin jugarla: cuatro vidas y 20 aciertos
	pop bc			;42f1   ; no vuelve a la prueba
	ld a,004h		;42f2   ; cuatro vidas
	ld (053aeh),a		;42f4   ; vidas
	ld a,014h		;42f7   ; 20 aciertos
	ld (05feeh),a		;42f9   ; aciertos
	jp prueba_acabada		;42fc   ; como si la hubiera hecho
cabecera_de_prueba:
	ld hl,04347h		;42ff   ; NIVEL y SKILL
	call escribe		;4302
	ld a,(04131h)		;4305   ; el nivel
	call escribe_byte		;4308
	ld hl,0435dh		;430b   ; sitio numero skill
	call escribe		;430e
	ld a,(04130h)		;4311   ; la prueba, de 1 a 5
	inc a			;4314
	call escribe_byte		;4315
	call escribe_marcador		;4318
	ld a,(04130h)		;431b   ; prueba
	add a,a			;431e   ; el nombre de la prueba
	ld c,a			;431f   ; dos bytes por nombre
	ld b,000h		;4320
	ld hl,0437fh		;4322   ; tabla nombres
	add hl,bc			;4325
	ld e,(hl)			;4326
	inc hl			;4327
	ld d,(hl)			;4328
	ex de,hl			;4329
	call escribe		;432a   ; lo escribe
	ret			;432d
escribe_marcador:		; SCORE e HISCORE
	ld hl,04361h		;432e   ; SCORE
	call escribe		;4331
	ld hl,(04135h)		;4334   ; los puntos
	call 0bf58h		;4337
	ld hl,0436fh		;433a   ; HISCORE
	call escribe		;433d
	ld hl,(04137h)		;4340   ; el record
	call 0bf58h		;4343
	ret			;4346

; ----------------------------------------------------------------------
; DATOS texto_nivel: NIVEL y SKILL, con su sitio y sus colores
;   0x4347..0x435d  (22 bytes)
DATA_texto_nivel:
	defb 002h,01fh,003h,00ch,04eh,049h,056h,045h,04ch,01fh,008h	; 4347  ....NIVEL..
	defb 00ch,053h,04bh,049h,04ch,04ch,020h,01fh,003h,012h,000h	; 4352  .SKILL ....

; ----------------------------------------------------------------------
; DATOS sitio_numero_skill
;   0x435d..0x4361  (4 bytes)
DATA_sitio_numero_skill:
	defb 01fh,008h,012h,000h	; 435d

; ----------------------------------------------------------------------
; DATOS texto_score: SCORE
;   0x4361..0x436f  (14 bytes)
DATA_texto_score:
	defb 001h,01fh,012h,00bh,053h,043h,04fh,052h,045h,001h,01fh,012h,011h,000h	; 4361  ....SCORE.....

; ----------------------------------------------------------------------
; DATOS texto_hiscore: HISCORE
;   0x436f..0x437f  (16 bytes)
DATA_texto_hiscore:
	defb 001h,01fh,014h,009h,048h,049h,053h,043h,04fh,052h,045h,001h,01fh,014h,011h,000h	; 436f  ....HISCORE.....

; ----------------------------------------------------------------------
; DATOS tabla_nombres: El texto de cada prueba
;   0x437f..0x4389  (10 bytes)
DATA_tabla_nombres:
	defw 04389h,043b3h,04397h,043a7h,043cbh	; 437f

; ----------------------------------------------------------------------
; DATOS texto_dribbling: DRIBBLING
;   0x4389..0x4397  (14 bytes)
DATA_texto_dribbling:
	defb 001h,01fh,00bh,00bh,044h,052h,049h,042h,042h,04ch,049h,04eh,047h,000h	; 4389  ....DRIBBLING.

; ----------------------------------------------------------------------
; DATOS texto_pase: PASE  LARGO
;   0x4397..0x43a7  (16 bytes)
DATA_texto_pase:
	defb 001h,01fh,00bh,00ah,050h,041h,053h,045h,020h,020h,04ch,041h,052h,047h,04fh,000h	; 4397  ....PASE  LARGO.

; ----------------------------------------------------------------------
; DATOS texto_remates: REMATES
;   0x43a7..0x43b3  (12 bytes)
DATA_texto_remates:
	defb 001h,01fh,00bh,00ch,052h,045h,04dh,041h,054h,045h,053h,000h	; 43a7  ....REMATES.

; ----------------------------------------------------------------------
; DATOS texto_control: CONTROL y DE  BALON
;   0x43b3..0x43cb  (24 bytes)
DATA_texto_control:
	defb 001h,01fh,00bh,00ch,043h,04fh,04eh,054h,052h,04fh,04ch,01fh,00dh,00bh,044h,045h	; 43b3  ....CONTROL...DE
	defb 020h,020h,042h,041h,04ch,04fh,04eh,000h	; 43c3    BALON.

; ----------------------------------------------------------------------
; DATOS texto_penalties: PENALTIES
;   0x43cb..0x43d9  (14 bytes)
DATA_texto_penalties:
	defb 001h,01fh,00bh,00bh,050h,045h,04eh,041h,04ch,054h,049h,045h,053h,000h	; 43cb  ....PENALTIES.

; ======================================================================
; CODIGO 0x43d9..0x4449  (112 bytes)
; ======================================================================


pantalla_records:		; Sale sola si nadie toca nada en el titulo
	call borra_y_quita_el_marco		;43d9   ; pantalla limpia
	call escribe_records		;43dc   ; la lista
	ld hl,00fa0h		;43df   ; 4.000 vueltas
	ld (04132h),hl		;43e2   ; paciencia
espera_en_records:
	call tecla_ahora		;43e5   ; alguna tecla?
	di			;43e8
	jr nz,L_43F6		;43e9   ; si: al titulo
	ld hl,(04132h)		;43eb   ; lo que queda
	dec hl			;43ee
	ld (04132h),hl		;43ef   ; paciencia
	ld a,h			;43f2
	or l			;43f3
	jr nz,espera_en_records		;43f4
L_43F6:
	call borra_y_quita_el_marco		;43f6   ; se acabo
	jp titulo		;43f9   ; vuelve al titulo
escribe_records:
	ld hl,04449h		;43fc   ; HISCORES
	call escribe		;43ff
	ld ix,04139h		;4402   ; records
	ld a,004h		;4406   ; desde la fila 4, columna 9
	ld (04457h),a		;4408   ; sitio record
	ld a,009h		;440b
	ld (04458h),a		;440d   ; su columna
	ld b,00ah		;4410   ; diez
un_record:
	push bc			;4412
	ld hl,(04457h)		;4413   ; sitio record
	ld (0b8c0h),hl		;4416   ; posicion
	ld a,l			;4419
	add a,002h		;441a
	ld (04457h),a		;441c   ; dos filas mas abajo, para el siguiente
	push ix		;441f
	pop hl			;4421
	inc hl			;4422   ; salta los puntos
	inc hl			;4423
	ld b,008h		;4424   ; ocho letras
una_letra:
	ld a,(hl)			;4426   ; su letra
	call escribe_letra		;4427
	inc hl			;442a
	djnz una_letra		;442b
	ld a,020h		;442d   ; dos espacios
	call escribe_letra		;442f   ; espacio
	ld a,020h		;4432   ; otro
	call escribe_letra		;4434
	ld l,(ix+000h)		;4437   ; y los puntos
	ld h,(ix+001h)		;443a   ; el byte alto
	call 0bf58h		;443d
	ld bc,0000ah		;4440   ; diez bytes por puesto
	add ix,bc		;4443
	pop bc			;4445
	djnz un_record		;4446
	ret			;4448   ; fin de la lista

; ----------------------------------------------------------------------
; DATOS texto_records: HISCORES
;   0x4449..0x4457  (14 bytes)
DATA_texto_records:
	defb 002h,01fh,000h,00ch,048h,049h,053h,043h,04fh,052h,045h,053h,001h,000h	; 4449  ....HISCORES..

; ----------------------------------------------------------------------
; DATOS linea_de_record: Fila y columna de la que toca
;   0x4457..0x4459  (2 bytes)
DATA_linea_de_record:
	defb 000h,000h	; 4457

; ======================================================================
; CODIGO 0x4459..0x44bf  (102 bytes)
; ======================================================================


cuenta_puntos:		; Los aciertos, de uno en uno, por lo que vale cada prueba en cada dificultad
	ld a,(05feeh)		;4459   ; sin aciertos, nada
	and a			;445c
	ret z			;445d   ; si aciertos es 0
	call borra_y_quita_el_marco		;445e   ; pantalla limpia
	ld hl,044bfh		;4461   ; PUNTUACION
	call escribe		;4464
	call cabecera_de_prueba		;4467   ; y el nombre de la prueba
	ld hl,044d1h		;446a   ; lo que vale en la dificultad 1
	ld a,(053adh)		;446d   ; dificultad
	cp 002h		;4470   ; dificultad 2
	jr c,L_447C		;4472   ; si dificultad < 2
	ld hl,044d6h		;4474   ; en la 2
	jr z,L_447C		;4477   ; si dificultad es 2
	ld hl,044dbh		;4479   ; y en la 3
L_447C:
	ld bc,(04130h)		;447c   ; la columna es la prueba
	ld b,000h		;4480
	add hl,bc			;4482
	ld e,(hl)			;4483
	ld d,000h		;4484
	ld (044cfh),de		;4486   ; valen
	ld a,(05feeh)		;448a   ; lo que vale cada uno
	ld b,a			;448d
suma_un_acierto:
	push bc			;448e
	ld hl,(04135h)		;448f   ; los puntos
	ld de,(044cfh)		;4492   ; lo que vale
	add hl,de			;4496   ; DE = los puntos nuevos
	ld (04135h),hl		;4497   ; puntos
	ex de,hl			;449a
	ld hl,(04137h)		;449b   ; el record
	sbc hl,de		;449e   ; si no lo pasa
	jr nc,L_44A6		;44a0
	ld (04137h),de		;44a2   ; y sube el record
L_44A6:
	call suena_apuntar		;44a6
	call espera_cuadro		;44a9
	call espera_cuadro		;44ac
	call escribe_marcador		;44af   ; los escribe
	pop bc			;44b2   ; el siguiente
	djnz suma_un_acierto		;44b3
	ld hl,005dch		;44b5   ; un segundo y medio de espera
	call espera_hl		;44b8
	call borra_y_quita_el_marco		;44bb
	ret			;44be

; ----------------------------------------------------------------------
; DATOS texto_puntuacion: PUNTUACION
;   0x44bf..0x44cf  (16 bytes)
DATA_texto_puntuacion:
	defb 002h,01fh,000h,00ah,050h,055h,04eh,054h,055h,041h,043h,049h,04fh,04eh,001h,000h	; 44bf  ....PUNTUACION..

; ----------------------------------------------------------------------
; DATOS lo_que_vale
;   0x44cf..0x44d1  (2 bytes)
DATA_lo_que_vale:
	defw 00019h	; 44cf

; ----------------------------------------------------------------------
; DATOS puntos_por_acierto: Lo que vale cada acierto, por dificultad: regates,
;   control, pase, remates y penaltis. 35, 25, 60, 40 y 75; 50, 40, 75, 55 y
;   100; 65, 55, 100, 75 y 125
;   0x44d1..0x44e0  (15 bytes)
DATA_puntos_por_acierto:
	defb 023h,019h,03ch,028h,04bh	; 44d1
	defb 032h,028h,04bh,037h,064h	; 44d6
	defb 041h,037h,064h,04bh,07dh	; 44db

; ======================================================================
; CODIGO 0x44e0..0x4582  (162 bytes)
; ======================================================================


angulo_a_vector:		; Los grados van al reves que un reloj, con el 0 a la derecha. Saca hacia donde mira el jugador, el coseno (de lado), el seno (de largo) y sus signos
	push ix		;44e0
	ld hl,(04582h)		;44e2   ; el angulo
	and a			;44e5
	ld bc,0005ah		;44e6   ; 90 grados
	ld e,l			;44e9
	ld d,h			;44ea
	sbc hl,bc		;44eb
	jr c,menos_de_90		;44ed   ; si angulo < 90
	ld e,l			;44ef
	ld d,h			;44f0
	sbc hl,bc		;44f1
	jr c,entre_90_y_180		;44f3   ; otro cuadrante
	ld e,l			;44f5
	ld d,h			;44f6
	sbc hl,bc		;44f7
	jr c,entre_180_y_270		;44f9   ; y otro
	xor a			;44fb   ; de 270 a 360
	cp l			;44fc
	ld a,002h		;44fd   ; si es justo 270, 2: abajo
	jr z,L_4503		;44ff   ; si angulo - 90 - 90 - 90 es 0
	ld a,00ah		;4501   ; y si no, 10: abajo a la derecha
L_4503:
	call busca_coseno		;4503
	ex de,hl			;4506
	ld bc,0ff00h		;4507   ; el seno, negativo
	jr guarda_vector		;450a
entre_180_y_270:
	ex de,hl			;450c
	xor a			;450d   ; de 180 a 270
	cp l			;450e
	ld a,004h		;450f   ; si es justo 180
	jr z,L_4515		;4511   ; 4: a la izquierda
	ld a,006h		;4513   ; 6: abajo a la izquierda
L_4515:
	call busca_coseno		;4515
	ld bc,0ffffh		;4518
	jr guarda_vector		;451b   ; los dos negativos
entre_90_y_180:
	ex de,hl			;451d
	xor a			;451e   ; de 90 a 180
	cp l			;451f
	ld a,001h		;4520   ; 1: arriba
	jr z,L_4526		;4522
	ld a,005h		;4524   ; 5: arriba a la izquierda
L_4526:
	call busca_coseno		;4526
	ex de,hl			;4529
	ld bc,000ffh		;452a   ; el coseno, negativo
	jr guarda_vector		;452d
menos_de_90:
	ex de,hl			;452f
	xor a			;4530
	cp l			;4531
	ld a,008h		;4532   ; 8: a la derecha
	jr z,L_4538		;4534
	ld a,009h		;4536   ; 9: arriba a la derecha
L_4538:
	call busca_coseno		;4538
	ld bc,00000h		;453b
guarda_vector:
	ld (04586h),a		;453e   ; la pose
	ld (04587h),de		;4541   ; lo que va de lado
	ld (04589h),hl		;4545   ; y lo que va de largo
	ld (0458bh),bc		;4548   ; y los signos
	pop ix		;454c
	ret			;454e
busca_coseno:		; DE = el coseno y HL = el seno: la tabla del coseno, de 0 a 89 grados, y la misma al reves
	push af			;454f   ; la pose se guarda
	ld a,l			;4550   ; los grados dentro del cuadrante
	and a			;4551   ; 0 grados: 256 y 0
	jr z,en_los_ejes		;4552   ; si son 0
	ld ix,0b6eah		;4554   ; 0xB6EA, un byte por grado
	ld (04564h),a		;4558   ; al ld de 0x4562
	ld c,a			;455b
	ld a,05ah		;455c   ; el complementario
	sub c			;455e
	ld (0456fh),a		;455f   ; cambia la instruccion de 0x456D
	ld a,(ix+000h)		;4562   ; al ld de 0x456D
	ld d,000h		;4565
	and a			;4567
	jr nz,el_complementario		;4568   ; un 0 quiere decir 256
coseno_1:
	ld d,001h		;456a
el_complementario:
	ld e,a			;456c
	ld a,(ix+000h)		;456d   ; el otro
	ld h,000h		;4570
	and a			;4572
	jr nz,fin_coseno		;4573   ; lo mismo
seno_1:
	ld h,001h		;4575
fin_coseno:
	ld l,a			;4577
	pop af			;4578
	ret			;4579
en_los_ejes:
	ld de,00100h		;457a
	ld hl,00000h		;457d
	pop af			;4580
	ret			;4581

; ----------------------------------------------------------------------
; DATOS angulo_apuntado
;   0x4582..0x4584  (2 bytes)
DATA_angulo_apuntado:
	defw 00000h	; 4582

; ----------------------------------------------------------------------
; DATOS angulo_de_antes
;   0x4584..0x4586  (2 bytes)
DATA_angulo_de_antes:
	defw 00000h	; 4584

; ----------------------------------------------------------------------
; DATOS vector: La pose, el coseno y el seno (hasta 256) y sus signos
;   0x4586..0x458d  (7 bytes)
DATA_vector:
	defb 000h	; 4586
	defw 00000h,00000h	; 4587
	defb 000h,000h	; 458b

; ======================================================================
; CODIGO 0x458d..0x45f4  (103 bytes)
; ======================================================================


enciende_aviso:		; El dibujo A de arriba a la izquierda, y sus colores
	ld hl,00278h		;458d
enciende_dibujo:
	call prepara_dibujo		;4590
	call pinta_puntos		;4593   ; lo pinta
	ld hl,(045f6h)		;4596   ; sus colores
	ld bc,(045f4h)		;4599   ; y sus colores
	jp pinta_colores		;459d
apaga_aviso:
	ld hl,00278h		;45a0
apaga_dibujo:
	call prepara_dibujo		;45a3
	call borra_pieza		;45a6   ; el hueco, en negro
	ld hl,04602h		;45a9   ; color apagado
	ld bc,(045f4h)		;45ac   ; tam en caracteres
	jp pinta_colores		;45b0
prepara_dibujo:		; Sus colores, su tamanio y donde esta
	ld (0c9d2h),hl		;45b3   ; p1
	push af			;45b6
	ld l,a			;45b7
	ld h,000h		;45b8
	add hl,hl			;45ba   ; dos bytes por dibujo
	ld bc,045f8h		;45bb   ; la tabla de colores
	add hl,bc			;45be
	ld c,(hl)			;45bf
	inc hl			;45c0
	ld b,(hl)			;45c1
	ld (045f6h),bc		;45c2   ; los del dibujo
	pop af			;45c6   ; y otra vez para la forma
	ld l,a			;45c7
	ld h,000h		;45c8
	add hl,hl			;45ca
	ld bc,093f2h		;45cb   ; la tabla de los seis dibujos
	add hl,bc			;45ce
	ld c,(hl)			;45cf
	inc hl			;45d0
	ld b,(hl)			;45d1
	ld hl,093feh		;45d2   ; los dibujos
	add hl,bc			;45d5
	ld c,(hl)			;45d6   ; lineas
	ld b,000h		;45d7
	ld (0c9dah),bc		;45d9   ; p5
	ld d,c			;45dd
	srl d		;45de   ; a caracteres
	srl d		;45e0
	srl d		;45e2
	inc hl			;45e4   ; bytes de ancho
	ld c,(hl)			;45e5
	ld (0c9dch),bc		;45e6   ; p6
	ld e,c			;45ea
	ld (045f4h),de		;45eb   ; tam en caracteres
	inc hl			;45ef
	ld (0c9d4h),hl		;45f0   ; los puntos
	ret			;45f3

; ----------------------------------------------------------------------
; DATOS tamanio_dibujo
;   0x45f4..0x45f6  (2 bytes)
DATA_tamanio_dibujo:
	defb 000h,000h	; 45f4

; ----------------------------------------------------------------------
; DATOS colores_dibujo
;   0x45f6..0x45f8  (2 bytes)
DATA_colores_dibujo:
	defw 00000h	; 45f6

; ----------------------------------------------------------------------
; DATOS tabla_colores_avisos: Los colores de cada uno de los cinco dibujos de
;   los lados
;   0x45f8..0x4602  (10 bytes)
DATA_tabla_colores_avisos:
	defw 04612h,04622h,04632h,0463ah,0463ah	; 45f8

; ----------------------------------------------------------------------
; DATOS color_apagado
;   0x4602..0x4612  (16 bytes)
DATA_color_apagado:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 4602  ................

; ----------------------------------------------------------------------
; DATOS color_del_balon: El aviso de tocar el balon
;   0x4612..0x4622  (16 bytes)
DATA_color_del_balon:
	defb 047h,047h,047h,007h	; 4612
	defb 047h,047h,047h,007h	; 4616
	defb 007h,007h,007h,007h	; 461a
	defb 007h,007h,007h,007h	; 461e

; ----------------------------------------------------------------------
; DATOS color_del_angulo: El del angulo
;   0x4622..0x4632  (16 bytes)
DATA_color_del_angulo:
	defb 002h,006h,006h,006h	; 4622
	defb 002h,007h,007h,006h	; 4626
	defb 002h,007h,007h,007h	; 462a
	defb 002h,002h,007h,007h	; 462e

; ----------------------------------------------------------------------
; DATOS color_del_reloj: El reloj de arena
;   0x4632..0x463a  (8 bytes)
DATA_color_del_reloj:
	defb 005h,045h	; 4632
	defb 005h,045h	; 4634
	defb 005h,045h	; 4636
	defb 005h,045h	; 4638

; ----------------------------------------------------------------------
; DATOS color_flechas: Las dos flechas
;   0x463a..0x4642  (8 bytes)
DATA_color_flechas:
	defb 002h,002h	; 463a
	defb 002h,002h	; 463c
	defb 002h,002h	; 463e
	defb 002h,002h	; 4640

; ======================================================================
; CODIGO 0x4642..0x4706  (196 bytes)
; ======================================================================


ajustes_remates:		; Aciertos que hacen falta, tiempo que se ve el camino, parpadeos y ritmo, segun la dificultad
	ld a,(053adh)		;4642   ; la dificultad
	ld c,008h		;4645   ; dificultad 3: 8 (y uno mas, 0x6007)
	ld hl,00064h		;4647   ; un cuarto de lo que se ve en la 1
	ld b,000h		;464a   ; sin parpadear
	ld e,002h		;464c
	ld d,019h		;464e
	cp 003h		;4650
	jr z,pone_ajustes_remates		;4652   ; si dificultad es 3
	ld c,008h		;4654   ; dificultad 2
	ld hl,0012ch		;4656
	ld b,004h		;4659
	ld e,003h		;465b
	ld d,023h		;465d
	cp 002h		;465f
	jr z,pone_ajustes_remates		;4661   ; si dificultad es 2
	ld c,007h		;4663   ; dificultad 1
	ld hl,00190h		;4665
	ld b,008h		;4668
	ld e,004h		;466a
	ld d,032h		;466c
pone_ajustes_remates:
	ld (05dfch),hl		;466e   ; al ld de 0x5DFB
	ld a,b			;4671
	ld (05e06h),a		;4672   ; al de 0x5E05
	ld a,e			;4675
	ld (0552ah),a		;4676   ; los cuadros por tramo
	ld l,d			;4679
	ld h,000h		;467a
	ld (060fah),hl		;467c   ; al de 0x60F9... la espera
	ld a,c			;467f
	ld (05529h),a		;4680   ; los aciertos
	ret			;4683
ajustes_pase:		; Lo mismo para el pase largo
	ld a,(053adh)		;4684   ; la dificultad
	ld c,005h		;4687   ; dificultad 3: 5 de 6
	ld hl,00064h		;4689
	ld b,000h		;468c
	ld e,002h		;468e
	ld d,019h		;4690
	cp 003h		;4692
	jr z,pone_ajustes_pase		;4694   ; si dificultad es 3
	ld c,004h		;4696   ; dificultad 2: 4
	ld hl,0012ch		;4698
	ld b,004h		;469b
	ld e,003h		;469d
	ld d,023h		;469f
	cp 002h		;46a1
	jr z,pone_ajustes_pase		;46a3   ; si dificultad es 2
	ld c,004h		;46a5   ; dificultad 1: 4
	ld hl,00190h		;46a7
	ld b,008h		;46aa
	ld e,004h		;46ac
	ld d,032h		;46ae
pone_ajustes_pase:
	ld (05dfch),hl		;46b0   ; al ld de 0x5DFB
	ld a,b			;46b3
	ld (05e06h),a		;46b4   ; al de 0x5E05
	ld a,e			;46b7
	ld (0552ah),a		;46b8   ; tanda
	ld l,d			;46bb
	ld h,000h		;46bc
	ld (060fah),hl		;46be   ; cambia la instruccion de 0x60F9
	ld a,c			;46c1
	ld (05529h),a		;46c2   ; hacen falta
	ret			;46c5
suena_silbato:
	ld a,000h		;46c6
	ld hl,09661h		;46c8   ; el silbato
	ld d,006h		;46cb   ; D no lo mira nadie: quien manda es A
	call suena		;46cd
	ld hl,003e8h		;46d0   ; y espera
	jp espera_hl		;46d3
suena_superada:		; El rugido
	ld a,001h		;46d6
	ld hl,0969dh		;46d8   ; el rugido
	ld d,009h		;46db   ; D no lo mira nadie
	call suena		;46dd
	ld hl,007d0h		;46e0   ; dos segundos y medio
	jp espera_hl		;46e3
suena_apuntar:
	ld a,000h		;46e6
	ld hl,095ffh		;46e8   ; el pitido corto
	ld d,002h		;46eb
	jr suena		;46ed
suena_golpe:
	ld a,000h		;46ef
	ld hl,0968eh		;46f1   ; el golpe
	ld d,001h		;46f4
suena:		; A = cuadros de mas que dura cada paso, HL = el sonido. En D le pasan otro numero que no se usa
	push bc			;46f6
	ld c,a			;46f7
	ld b,000h		;46f8
	ld (0c9d2h),bc		;46fa   ; p1
	ld (0c9d4h),hl		;46fe   ; p2
	call lanza_efecto		;4701
	pop bc			;4704
	ret			;4705

; ----------------------------------------------------------------------
; DATOS texto_fin: GAME OVER y FINAL SCORE. Los codigos: 31 y dos bytes,
;   sitio; 2, letra doble; 0, el final
;   0x4706..0x4727  (33 bytes)
DATA_texto_fin:
	defb 002h,01fh,004h,00bh,047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,01fh,009h	; 4706  ....GAME  OVER..
	defb 00ah,046h,049h,04eh,041h,04ch,020h,020h,053h,043h,04fh,052h,045h,01fh,00ch,00eh	; 4716  .FINAL  SCORE...
	defb 000h	; 4726

; ----------------------------------------------------------------------
; DATOS texto_nuevo_record: NUEVO RECORD
;   0x4727..0x4738  (17 bytes)
DATA_texto_nuevo_record:
	defb 002h,01fh,010h,00ah,04eh,055h,045h,056h,04fh,020h,052h,045h,043h,04fh,052h,044h	; 4727  ....NUEVO RECORD
	defb 000h	; 4737

; ----------------------------------------------------------------------
; DATOS texto_corazon: Letra doble en la fila 1
;   0x4738..0x4740  (8 bytes)
DATA_texto_corazon:
	defb 002h,01fh,001h,007h,011h,000h,020h,000h	; 4738  ...... .

; ----------------------------------------------------------------------
; DATOS texto_menu: Las opciones y los creditos: PROGRAMA: JAVIER FAFULA,
;   GRAFICOS: SNATCHO y DINAMIC 1989. En 0x4746 y 0x4758, el color y la flecha
;   del mando elegido
;   0x4740..0x47c9  (137 bytes)
DATA_texto_menu:
	defb 015h,002h,01fh,004h,009h,010h,005h,020h,020h,031h,020h,020h,054h,045h,043h,04ch,041h,044h,04fh	; 4740  .......  1  TECLADO
	defb 015h,01fh,007h,009h,010h,005h,020h,020h,032h,020h,020h,04ah,04fh,059h,053h,054h,049h,043h	; 4753  ......  2  JOYSTIC
	defb 04bh,015h,01fh,00ah,00bh,010h,005h,033h,020h,020h,052h,045h,044h,045h,046h,049h,04eh	; 4765  K......3  REDEFIN
	defb 049h,052h,015h,01fh,00eh,00bh,030h,020h,020h,045h,04dh,050h,045h,05ah	; 4776  IR....0  EMPEZ
	defb 041h,052h,001h,01fh,013h,004h,050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,020h,020h,04ah,041h,056h,049h,045h,052h,020h,046h,041h,046h,055h,04ch	; 4784  AR....PROGRAMA:  JAVIER FAFUL
	defb 041h,01fh,015h,007h,047h,052h,041h,046h,049h,043h,04fh,053h,03ah,020h,020h,053h,04eh,041h,054h,043h,048h,04fh	; 47a1  A...GRAFICOS:  SNATCHO
	defb 01fh,017h,009h,03fh,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,031h,039h,038h,039h,000h	; 47b7  ...? DINAMIC 1989.

; ======================================================================
; CODIGO 0x47c9..0x488b  (194 bytes)
; ======================================================================


redefinir:
	ei			;47c9
	call tecla_ahora		;47ca   ; que suelte la 3
	jr nz,redefinir		;47cd
	call borra_y_quita_el_marco		;47cf   ; pantalla limpia
	ld ix,04900h		;47d2   ; las seis teclas
	ld hl,0488dh		;47d6   ; REDEFINICION
	call escribe		;47d9
	ld b,006h		;47dc   ; arriba, abajo, izquierda, derecha, accion y pausa
	ld c,b			;47de
pide_una_tecla:
	push bc			;47df
	ld a,c			;47e0   ; la que toca, de 0 a 5
	sub b			;47e1
	ld (0488bh),a		;47e2   ; tecla que toca
L_47E5:
	ld a,(0488bh)		;47e5   ; tecla que toca
	add a,a			;47e8   ; su texto
	ld c,a			;47e9
	ld b,000h		;47ea
	ld hl,0489eh		;47ec   ; tabla nombres teclas
	add hl,bc			;47ef
	ld e,(hl)			;47f0
	inc hl			;47f1
	ld d,(hl)			;47f2
	ex de,hl			;47f3
	call escribe		;47f4   ; su nombre
	ld hl,(0b8c0h)		;47f7   ; donde ha quedado
	ld (04457h),hl		;47fa   ; sitio record
espera_tecla_libre:
	ld hl,(04457h)		;47fd   ; la letra se escribe siempre ahi
	ld (0b8c0h),hl		;4800   ; posicion
	ld c,(ix+000h)		;4803   ; la tecla de esa funcion
	ld b,000h		;4806   ; la letra que tenia
	ld hl,0b924h		;4808
	add hl,bc			;480b
	call escribe_nombre_de_tecla		;480c
	ld hl,(04457h)		;480f   ; sitio record
	ld (0b8c0h),hl		;4812   ; posicion
L_4815:
	di			;4815
	call lee_filas		;4816   ; las filas
	call que_tecla		;4819   ; la que se pulsa
	cp 0ffh		;481c
	jr z,L_4815		;481e   ; ninguna
	ld a,(0b8cdh)		;4820   ; tecla n
	ld (0488ch),a		;4823   ; se guarda
	ei			;4826
	ld a,(0488bh)		;4827   ; tecla que toca
	ld b,a			;482a   ; cuantas hay ya
	and a			;482b
	jr z,tecla_aceptada		;482c   ; la primera no se repite
	ld hl,04900h		;482e   ; teclas teclado
mira_si_repite:
	ld a,(0488ch)		;4831   ; contra cada una de las de antes
L_4834:
	cp (hl)			;4834
	jp z,L_47E5		;4835   ; ya esta: otra
	inc hl			;4838
	djnz L_4834		;4839
tecla_aceptada:
	ld hl,(04457h)		;483b   ; sitio record
	ld (0b8c0h),hl		;483e   ; posicion
	ld a,(0488ch)		;4841   ; tecla nueva
	ld (ix+000h),a		;4844   ; la tecla de esa funcion
	ld c,a			;4847
	ld b,000h		;4848
	ld hl,0b924h		;484a   ; la nueva
	add hl,bc			;484d
	call escribe_nombre_de_tecla		;484e
	call suena_tecla		;4851
	inc ix		;4854
	pop bc			;4856
	djnz pide_una_tecla		;4857
	xor a			;4859   ; de vuelta al teclado
	ld (0412dh),a		;485a   ; con joystick
	call espera_200		;485d   ; y espera un poco
	call espera_tecla		;4860   ; espera una tecla
	call borra_y_quita_el_marco		;4863
	jp titulo		;4866
suena_tecla:
	ei			;4869
	ld a,000h		;486a
	ld hl,095d5h		;486c   ; el sonido de apuntar la tecla
	ld d,004h		;486f
	call suena		;4871   ; suena
	ld hl,000c8h		;4874   ; 200 vueltas: que no se repita
	call espera_hl		;4877
	di			;487a
	ret			;487b   ; sin interrupciones hasta que se guarde
escribe_nombre_de_tecla:		; Las que no tienen letra, con un espacio
	ld a,(hl)			;487c
	cp 030h		;487d   ; de los numeros...
	jr c,sin_letra		;487f
	cp 05bh		;4881   ; ...a la Z
	jr c,escribe_y_vuelve		;4883
sin_letra:
	ld a,020h		;4885
escribe_y_vuelve:
	call escribe_letra		;4887
	ret			;488a

; ----------------------------------------------------------------------
; DATOS cual_se_pide
;   0x488b..0x488c  (1 bytes)
DATA_cual_se_pide:
	defb 000h	; 488b

; ----------------------------------------------------------------------
; DATOS la_pulsada
;   0x488c..0x488d  (1 bytes)
DATA_la_pulsada:
	defb 000h	; 488c

; ----------------------------------------------------------------------
; DATOS texto_redefinicion: REDEFINICION
;   0x488d..0x489e  (17 bytes)
DATA_texto_redefinicion:
	defb 002h,01fh,000h,00ah,052h,045h,044h,045h,046h,049h,04eh,049h,043h,049h,04fh,04eh	; 488d  ....REDEFINICION
	defb 000h	; 489d

; ----------------------------------------------------------------------
; DATOS tabla_nombres_teclas
;   0x489e..0x48aa  (12 bytes)
DATA_tabla_nombres_teclas:
	defw 048aah,048b8h,048c5h,048d6h,048e5h,048f3h	; 489e

; ----------------------------------------------------------------------
; DATOS nombres_teclas: ARRIBA, ABAJO, IZQUIERDA, DERECHA, ACCION y PAUSA
;   0x48aa..0x4900  (86 bytes)
DATA_nombres_teclas:
	defb 002h,01fh,004h,00dh,041h,052h,052h,049h,042h,041h,01fh,004h,00ah,000h	; 48aa  ....ARRIBA....
	defb 002h,01fh,007h,00dh,041h,042h,041h,04ah,04fh,01fh,007h,00ah,000h	; 48b8  ....ABAJO....
	defb 002h,01fh,00ah,00dh,049h,05ah,051h,055h,049h,045h,052h,044h,041h,01fh,00ah,00ah,000h	; 48c5  ....IZQUIERDA....
	defb 002h,01fh,00dh,00dh,044h,045h,052h,045h,043h,048h,041h,01fh,00dh,00ah,000h	; 48d6  ....DERECHA....
	defb 002h,01fh,010h,00dh,041h,043h,043h,049h,04fh,04eh,01fh,010h,00ah,000h	; 48e5  ....ACCION....
	defb 002h,01fh,014h,00dh,050h,041h,055h,053h,041h,01fh,014h,00ah,000h	; 48f3  ....PAUSA....

; ----------------------------------------------------------------------
; DATOS teclas_teclado: Q, A, O, P, espacio y H
;   0x4900..0x4906  (6 bytes)
DATA_teclas_teclado:
	defb 026h,016h,024h,025h,040h,01dh	; 4900

; ----------------------------------------------------------------------
; DATOS teclas_joystick: Los cinco del joystick 1 y la H
;   0x4906..0x490c  (6 bytes)
DATA_teclas_joystick:
	defb 048h,049h,04ah,04bh,04ch,01dh	; 4906

; ----------------------------------------------------------------------
; DATOS resto_490c: Siete bytes. El de 0x4912 lo lee 0x564E: un 0, para
;   esperar 30 en vez de 25
;   0x490c..0x4913  (7 bytes)
DATA_resto_490c:
	defb 018h,010h,008h,000h,020h,01dh,000h	; 490c

; ======================================================================
; CODIGO 0x4913..0x4c8a  (887 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PRUEBA 1: REGATES =====
; Dieciocho conos en zigzag. Se corre hacia arriba con el balon por delante y hay que tocarlo con el boton cada pocos pasos. Cuenta
; cada cono que se pasa por su lado; con 15 de los 18, superada.
; ----------------------------------------------------------------------
regates:
	call arranque_maquina		;4913   ; la pila y la interrupcion
	ld a,00fh		;4916   ; hacen falta 15
	ld (05529h),a		;4918   ; hacen falta
	call arranque_maquina		;491b
otra_vuelta_de_regates:
	xor a			;491e
	ld (053b2h),a		;491f   ; cuenta de pasos del final, a cero
	ld hl,0b5dah		;4922   ; el campo de los regates
	ld (0c9d2h),hl		;4925   ; p1
	ld hl,08ef2h		;4928   ; sus fichas
	ld (0c9d4h),hl		;492b   ; p2
	ld a,017h		;492e   ; 23 de ancho
	ld (0c9d6h),a		;4930   ; p3
	ld a,001h		;4933   ; p5: los dos bits bajos del mapa
	ld (0c9dah),a		;4935   ; p5
	call prepara_campo		;4938
	ld hl,070e2h		;493b   ; los dibujos del jugador
	ld (050fdh),hl		;493e   ; cambia la instruccion de 0x50FC
	ld hl,0710ah		;4941   ; dibujos jugador
	ld (05104h),hl		;4944   ; cambia la instruccion de 0x5103
	ld hl,00000h		;4947
	ld (0506dh),hl		;494a   ; mandos
	ld hl,07998h		;494d   ; y los de los conos
	ld (0518bh),hl		;4950   ; cambia la instruccion de 0x518A
	ld hl,079ach		;4953   ; los puntos
	ld (05192h),hl		;4956   ; cambia la instruccion de 0x5191
	ld hl,0b56ah		;4959   ; el jugador y el balon, en su sitio
	ld de,0b4d0h		;495c   ; dibujo jugador
	ld bc,0001ch		;495f   ; 28 bytes
	ldir		;4962
	ld hl,00036h		;4964   ; la columna de la camara
	ld (052abh),hl		;4967   ; camara x
	ld hl,00000h		;496a
	ld (052a9h),hl		;496d   ; camara y
	call pinta_pantalla_de_prueba		;4970   ; el marco y los aciertos
	ld hl,(052a9h)		;4973   ; p1 = la linea
	ld (0c9d2h),hl		;4976   ; p1
	ld hl,(052abh)		;4979   ; p2 = la columna
	ld (0c9d4h),hl		;497c   ; p2
	call monta_campo		;497f   ; monta el campo entero
	call guarda_campo		;4982   ; el bufer
	call pone_conos		;4985   ; los conos
	call pone_sombras		;4988   ; y sus sombras
	ld hl,(052adh)		;498b   ; sale detras del ultimo cono
	ld (052a9h),hl		;498e   ; camara y
	call pone_jugador_y_balon		;4991   ; jugador y balon
	ld a,007h		;4994   ; parado
	ld (0b4d0h),a		;4996   ; dibujo jugador
	ld a,000h		;4999
	ld (04c8eh),a		;499b   ; no lo ha perdido
	ld a,0ffh		;499e
	ld (052a8h),a		;49a0   ; el balon, en los pies
	call compone_campo		;49a3   ; el campo
	call conos_a_la_vista		;49a6   ; los que se ven
	call pinta_regates		;49a9   ; pinta todo
	call pinta_pantalla_de_prueba		;49ac   ; el marco
	call pinta_conos_del_lado		;49af   ; el contador
	call vuelca_campo		;49b2   ; a la pantalla
	call ensenia_vidas		;49b5   ; cuantas vidas quedan, parpadeando
reanuda:
	ld a,007h		;49b8
	ld (0b4d0h),a		;49ba   ; dibujo jugador
	xor a			;49bd
	ld (04c8eh),a		;49be   ; ni perdido
	ld (04c8dh),a		;49c1   ; ni pasos
	ld a,0ffh		;49c4
	ld (052a8h),a		;49c6   ; en los pies
	call suena_silbato		;49c9   ; el silbato
bucle_regates:
	call mueve_jugador_de_regates		;49cc   ; los mandos y el movimiento
	call mueve_regates		;49cf   ; el balon y los conos
	call compone_campo		;49d2   ; el campo
	call pinta_regates		;49d5   ; y todo encima
	call vuelca_campo		;49d8   ; a la pantalla
	ld a,(04c90h)		;49db   ; ha tocado el balon?
	and a			;49de
	call nz,suena_golpe		;49df   ; si: suena
	ld a,(04c91h)		;49e2   ; ha tirado un cono?
	and a			;49e5
	jr z,L_49F2		;49e6   ; si derriba es 0
	ld a,000h		;49e8   ; un cuadro por paso
	ld hl,095d5h		;49ea
	ld d,004h		;49ed
	call suena		;49ef
L_49F2:
	call pinta_conos_del_lado		;49f2   ; cuenta los conos pasados
	call a_la_vista		;49f5   ; el balon y el jugador, a la vista?
	jp z,pierde_el_balon		;49f8   ; se ha salido
	ld a,(04c8eh)		;49fb   ; o se le ha ido?
	and a			;49fe
	jp nz,pierde_el_balon		;49ff   ; si: al ultimo cono
	call pausa_de_prueba		;4a02   ; la pausa de prueba
	ld a,(053b2h)		;4a05   ; al final del campo
	and a			;4a08
	jr z,sube_la_camara		;4a09   ; aun no
	cp 00eh		;4a0b   ; catorce cuadros mas y acaba
	jr nc,acaba_regates		;4a0d   ; va por los catorce
	ld a,(05529h)		;4a0f   ; los que hacen falta
	ld c,a			;4a12
	ld a,(053b1h)		;4a13   ; y si los lleva, el rugido
	cp c			;4a16
	jp c,sube_la_camara		;4a17   ; le faltan
	ld a,000h		;4a1a   ; el rugido
	ld hl,0969dh		;4a1c
	ld d,000h		;4a1f
	call suena		;4a21
sube_la_camara:		; Cuanto mas arriba va el jugador, mas deprisa: de una a cuatro lineas
	ld a,(0b4d8h)		;4a24   ; a que altura esta
	ld bc,00004h		;4a27
	cp 014h		;4a2a
	jr c,L_4A3F		;4a2c   ; muy arriba: cuatro lineas
	ld bc,00001h		;4a2e
	cp 080h		;4a31
	jr nc,L_4A3F		;4a33   ; de la 128 abajo: una
	ld bc,00002h		;4a35
	cp 05ah		;4a38
	jr nc,L_4A3F		;4a3a   ; de la 90 a la 127: dos
	ld bc,00003h		;4a3c   ; y si no, tres
L_4A3F:
	ld hl,(052a9h)		;4a3f   ; camara y
	and a			;4a42
	sbc hl,bc		;4a43
	ld (052a9h),hl		;4a45   ; la camara sube
	jp nc,bucle_regates		;4a48   ; aun queda campo
acaba_regates:
	ld a,(05529h)		;4a4b   ; le faltan conos: una vida
	ld c,a			;4a4e
	ld a,(053b1h)		;4a4f   ; superados
	cp c			;4a52
	jp nc,regates_superados		;4a53   ; si superados >= hacen falta
	ld a,(053aeh)		;4a56   ; una vida
	dec a			;4a59
	ld (053aeh),a		;4a5a   ; vidas
	jp nz,otra_vuelta_de_regates		;4a5d   ; y otra vuelta entera
	jp prueba_acabada		;4a60   ; sin vidas
regates_superados:
	call suena_superada		;4a63   ; el rugido
	jp prueba_acabada		;4a66
pierde_el_balon:		; Vuelve al ultimo cono que no habia pasado, que ya no cuenta
	ld a,000h		;4a69
	call apaga_aviso		;4a6b
	ld a,(04f91h)		;4a6e   ; los que se veian
	ld e,a			;4a71
	ld ix,(04f92h)		;4a72   ; la ficha del ultimo
	ld bc,00008h		;4a76
	add ix,bc		;4a79   ; una mas alla, para empezar restando
L_4A7B:
	and a			;4a7b
	ld bc,0fff8h		;4a7c   ; ocho bytes atras
cono_de_antes:
	add ix,bc		;4a7f
	dec e			;4a81   ; uno menos
	ld a,e			;4a82
	ld (04f91h),a		;4a83   ; ultimo visible
	cp 001h		;4a86   ; no queda ninguno
	jr c,ninguno_vale		;4a88
	ld a,(ix+000h)		;4a8a   ; su dibujo
	cp 004h		;4a8d   ; los tirados, no
	jr nz,L_4A7B		;4a8f   ; esta tirado: al de antes
	bit 0,(ix+001h)		;4a91   ; ni los pasados
	jr nz,L_4A7B		;4a95   ; si el bit 0 de sus marcas es 1
	bit 6,(ix+001h)		;4a97   ; ni los quitados
	jr nz,L_4A7B		;4a9b   ; si el bit 6 de sus marcas es 1
	ld l,(ix+002h)		;4a9d   ; desde un poco antes de el
	ld h,(ix+003h)		;4aa0   ; su linea, el byte alto
	ld bc,00032h		;4aa3
	sbc hl,bc		;4aa6
	ld (052a9h),hl		;4aa8   ; camara y
	ld b,001h		;4aab
	ld de,00008h		;4aad
L_4AB0:
	set 6,(ix+001h)		;4ab0   ; quitado
	add hl,de			;4ab4   ; una linea mas abajo
	djnz L_4AB0		;4ab5
L_4AB7:
	call pone_jugador_y_balon		;4ab7
	call conos_a_la_vista		;4aba   ; los que se ven
	ld a,007h		;4abd   ; parado, de frente
	ld (0b4d0h),a		;4abf   ; dibujo jugador
	ld hl,00000h		;4ac2
	ld (0b4dah),hl		;4ac5   ; sin dibujo del reves
	xor a			;4ac8
	ld (0506dh),a		;4ac9   ; sin mandos
	ld (04c8dh),a		;4acc   ; pasos sin tocarla
	ld b,008h		;4acf   ; parpadea ocho veces
parpadea_jugador:
	push bc			;4ad1   ; ocho veces
	call compone_campo		;4ad2   ; el campo
	call pinta_marcas_del_suelo		;4ad5   ; las marcas
	call pinta_sombras		;4ad8   ; las sombras
	call pinta_conos		;4adb   ; los conos
	call pinta_el_balon		;4ade   ; el balon
	call vuelca_campo		;4ae1   ; a la pantalla
	call compone_campo		;4ae4   ; otra vez el campo
	call pinta_marcas_del_suelo		;4ae7   ; las marcas
	call pinta_sombras		;4aea   ; las sombras
	call pinta_conos		;4aed   ; los conos
	call pinta_el_balon		;4af0   ; el balon
	call pinta_jugador		;4af3   ; y ahora si, el jugador
	call vuelca_campo		;4af6   ; a la pantalla
	pop bc			;4af9
	djnz parpadea_jugador		;4afa
	jp reanuda		;4afc   ; y a seguir
ninguno_vale:		; Vuelve al principio
	ld hl,000a6h		;4aff
	ld (052a9h),hl		;4b02   ; camara y
	ld ix,0ade6h		;4b05
	set 6,(ix+001h)		;4b09   ; sus marcas
	jr L_4AB7		;4b0d
pone_jugador_y_balon:		; En el centro de lo que se ve, con el balon 32 lineas por delante
	ld hl,(052a9h)		;4b0f   ; 64 lineas mas abajo
	ld bc,00040h		;4b12
	add hl,bc			;4b15
	ld (0b4d2h),hl		;4b16   ; la linea del jugador
	ld bc,00020h		;4b19   ; 32 mas arriba
	sbc hl,bc		;4b1c
	ld (0b4e0h),hl		;4b1e   ; la del balon
	ld hl,00055h		;4b21   ; y las columnas
	ld (0b4e2h),hl		;4b24   ; balon x
	ld hl,00052h		;4b27
	ld (0b4d4h),hl		;4b2a   ; jugador x
	ret			;4b2d
pinta_regates:		; Marcas, sombras, conos, balon y jugador
	call pinta_marcas_del_suelo		;4b2e   ; las rayas de la salida
	call pinta_sombras		;4b31   ; debajo, las sombras
	call pinta_conos		;4b34   ; los 18 conos
	call pinta_el_balon		;4b37   ; el balon y su sombra
	call pinta_jugador		;4b3a   ; y encima, el jugador
	ret			;4b3d
mueve_regates:
	call apunta_direccion		;4b3e   ; hacia donde anda
	call mueve_balon_de_regates		;4b41   ; el balon
	call conos_a_la_vista		;4b44   ; que conos se ven
	call conos_que_toca		;4b47   ; cuales tira
	call marca_pasados		;4b4a   ; cuales pasa
	ret			;4b4d
mueve_balon_de_regates:
	xor a			;4b4e
	ld (04c8fh),a		;4b4f   ; aviso de toque
	ld (04c90h),a		;4b52   ; golpe
	ld a,(052a8h)		;4b55   ; en los pies?
	cp 0ffh		;4b58
	jp z,balon_libre		;4b5a   ; en los pies
	and a			;4b5d
	jp z,balon_libre		;4b5e   ; si estado balon es 0
	ld a,(04c8dh)		;4b61   ; los pasos desde el ultimo toque
	inc a			;4b64
	cp 00dh		;4b65   ; el tope, 18, 15 o 13, lo escribe 0x53C7
	jp nc,se_le_va		;4b67   ; se le va
	ld (04c8dh),a		;4b6a   ; pasos sin tocarla
	cp 008h		;4b6d   ; cuando avisa: 11, 9 u 8, lo escribe 0x53CC
	ld a,000h		;4b6f
	jr c,L_4B75		;4b71   ; todavia no avisa
	ld a,001h		;4b73   ; si, avisa
L_4B75:
	ld (04c8fh),a		;4b75   ; aviso de toque
sigue_rodando:
	ld a,000h		;4b78
	ld (04c8ch),a		;4b7a   ; sin girar
	ld (052afh),a		;4b7d   ; sin rebote
	ld a,(0506dh)		;4b80   ; mandos
	and 00fh		;4b83   ; anda?
	jr z,mira_el_boton		;4b85
	ld a,001h		;4b87
	ld (04c8ch),a		;4b89   ; si: el balon gira
mira_el_boton:
	ld hl,(0506dh)		;4b8c   ; los mandos
	bit 4,l		;4b8f   ; si no lo aprieta
	jr z,balon_a_los_pies		;4b91   ; sin boton
toca_el_balon:		; Sale hacia donde anda
	xor a			;4b93
	ld (052a8h),a		;4b94   ; estado balon
	inc a			;4b97   ; ha sonado un golpe
	ld (04c90h),a		;4b98   ; ha sonado un golpe
	ld a,(05091h)		;4b9b   ; la direccion x 4
	sla a		;4b9e
	sla a		;4ba0
	ld c,a			;4ba2
	ld b,000h		;4ba3
	ld (04c8ah),bc		;4ba5   ; direccion x4
	ld ix,0af3eh		;4ba9   ; desde los pies
	add ix,bc		;4bad
	ld hl,(0b4d2h)		;4baf   ; jugador y
	ld c,(ix+002h)		;4bb2   ; la linea
	ld b,(ix+003h)		;4bb5   ; el byte alto
	and a			;4bb8
	add hl,bc			;4bb9
	ld (0b4e0h),hl		;4bba   ; balon y
	ld hl,(0b4d4h)		;4bbd   ; jugador x
	ld c,(ix+000h)		;4bc0   ; la columna
	ld b,(ix+001h)		;4bc3   ; el byte alto
	sra b		;4bc6
	rr c		;4bc8   ; entre dos: los pasos son de dos puntos
	and a			;4bca
	add hl,bc			;4bcb
	ld (0b4e2h),hl		;4bcc   ; balon x
	ld ix,0af5eh		;4bcf   ; con el impulso del toque
	call pone_velocidad_balon		;4bd3
	ld a,002h		;4bd6
	ld (052afh),a		;4bd8   ; tres cuadros con ese impulso
	jp gira_balon		;4bdb
pone_velocidad_balon:		; Dos palabras por direccion
	ld bc,(04c8ah)		;4bde   ; direccion x4
	add ix,bc		;4be2
	ld l,(ix+002h)		;4be4   ; de largo
	ld h,(ix+003h)		;4be7   ; el byte alto
	ld (0b4e6h),hl		;4bea   ; balon vy
	ld l,(ix+000h)		;4bed   ; de lado
	ld h,(ix+001h)		;4bf0   ; el byte alto
	ld (0b4e8h),hl		;4bf3   ; balon vx
	ret			;4bf6
balon_a_los_pies:
	ld a,(05091h)		;4bf7   ; la direccion x 4
	sla a		;4bfa
	sla a		;4bfc
	ld c,a			;4bfe
	ld b,000h		;4bff
	ld ix,0af1eh		;4c01   ; delante, segun hacia donde anda
	add ix,bc		;4c05
	ld hl,(0b4d2h)		;4c07   ; la linea
	ld c,(ix+002h)		;4c0a   ; de largo
	ld b,(ix+003h)		;4c0d   ; el byte alto
	and a			;4c10
	add hl,bc			;4c11
	ld (0b4e0h),hl		;4c12   ; balon y
	ld hl,(0b4d4h)		;4c15   ; jugador x
	ld c,(ix+000h)		;4c18   ; y la columna
	ld b,(ix+001h)		;4c1b   ; el byte alto
	sra b		;4c1e
	rr c		;4c20
	and a			;4c22
	add hl,bc			;4c23
	ld (0b4e2h),hl		;4c24   ; balon x
	jr gira_balon		;4c27
balon_libre:
	xor a			;4c29   ; esta suelto o en los pies
	ld (04c8dh),a		;4c2a   ; cero pasos
	call distancia_al_balon		;4c2d
	cp 008h		;4c30   ; mas lejos de 8: rueda
	jr c,lo_alcanza		;4c32   ; a menos de ocho: lo tiene
rueda_el_balon:
	ld a,(052a8h)		;4c34   ; estado balon
	and a			;4c37   ; en los pies: nada
	ret nz			;4c38   ; si estado balon no es 0
	ld a,(052afh)		;4c39   ; queda rebote?
	and a			;4c3c
	jr z,suma_velocidad		;4c3d   ; si rebote es 0
	dec a			;4c3f
	ld (052afh),a		;4c40   ; rebote
	cp 001h		;4c43
	jr z,suma_velocidad		;4c45   ; si rebote - 1 es 1
	ld ix,0af7eh		;4c47   ; el tercer paso ya va mas despacio
	call pone_velocidad_balon		;4c4b
suma_velocidad:
	ld hl,(0b4e0h)		;4c4e   ; balon y
	ld bc,(0b4e6h)		;4c51   ; balon vy
	add hl,bc			;4c55   ; de largo
	ld (0b4e0h),hl		;4c56   ; balon y
	ld hl,(0b4e2h)		;4c59   ; balon x
	ld bc,(0b4e8h)		;4c5c   ; de lado
	add hl,bc			;4c60
	ld (0b4e2h),hl		;4c61   ; balon x
	jr gira_balon		;4c64
lo_alcanza:
	ld a,001h		;4c66   ; otra vez en los pies
	ld (052a8h),a		;4c68   ; estado balon
	ld hl,(0b4d4h)		;4c6b   ; jugador x
	ld (0b4e2h),hl		;4c6e   ; balon x
	jr balon_a_los_pies		;4c71
se_le_va:
	ld a,001h		;4c73
	ld (04c8eh),a		;4c75   ; la pierde
	jp toca_el_balon		;4c78
gira_balon:
	ld a,(04c8ch)		;4c7b   ; anda
	and a			;4c7e
	ret z			;4c7f   ; si anda es 0
	ld a,(0b4deh)		;4c80   ; cuatro dibujos
	inc a			;4c83
	and 003h		;4c84
	ld (0b4deh),a		;4c86   ; dibujo balon
	ret			;4c89

; ----------------------------------------------------------------------
; DATOS estado_regates: Direccion, si anda, pasos sin tocar el balon, si se
;   va, el aviso, el golpe y si ha tirado un cono
;   0x4c8a..0x4c92  (8 bytes)
DATA_estado_regates:
	defw 00000h	; 4c8a
	defb 000h	; 4c8c
	defb 000h	; 4c8d
	defb 000h	; 4c8e
	defb 000h	; 4c8f
	defb 000h	; 4c90
	defb 000h	; 4c91

; ======================================================================
; CODIGO 0x4c92..0x4cfb  (105 bytes)
; ======================================================================


distancia_al_balon:		; Raiz cuadrada de la suma de los cuadrados. 255 si esta lejos
	ld bc,(0b4e0h)		;4c92   ; el balon
	ld hl,(0b4d2h)		;4c96   ; el jugador
	ld de,00008h		;4c99   ; ocho mas abajo
	add hl,de			;4c9c
	and a			;4c9d
	sbc hl,bc		;4c9e   ; el largo
	jr nc,L_4CAA		;4ca0
	ld c,l			;4ca2   ; cambia de signo
	ld b,h			;4ca3
	and a			;4ca4
	ld hl,00000h		;4ca5
	sbc hl,bc		;4ca8
L_4CAA:
	ld a,h			;4caa
	and a			;4cab
	jr nz,demasiado_lejos		;4cac   ; mas de 255: lejos
largo_bien:
	ld a,l			;4cae
	call cuadrado		;4caf   ; al cuadrado
	ld e,l			;4cb2
	ld d,h			;4cb3
	ld hl,(0b4d4h)		;4cb4   ; jugador x
	ld bc,00004h		;4cb7
	add hl,bc			;4cba   ; cuatro a la derecha
	ld bc,(0b4e2h)		;4cbb   ; balon x
	and a			;4cbf
	sbc hl,bc		;4cc0   ; la diferencia
	jr nc,L_4CCC		;4cc2
	ld c,l			;4cc4
	ld b,h			;4cc5
	and a			;4cc6
	ld hl,00000h		;4cc7
	sbc hl,bc		;4cca
L_4CCC:
	ld a,h			;4ccc
	and a			;4ccd
	jr nz,demasiado_lejos		;4cce
los_dos_bien:
	ld a,l			;4cd0
	call cuadrado		;4cd1
	add hl,de			;4cd4   ; la suma
	ld a,h			;4cd5
	and 0f0h		;4cd6
	jr z,raiz_de_la_suma		;4cd8   ; si pasa de 4095, lejos
demasiado_lejos:
	ld a,0ffh		;4cda
	ld (04cfbh),a		;4cdc   ; dist balon
	ret			;4cdf
raiz_de_la_suma:
	call raiz		;4ce0
	ld (04cfbh),a		;4ce3   ; dist balon
	ret			;4ce6
cuadrado:		; HL = A x A
	push bc			;4ce7
	push de			;4ce8
	ld e,a			;4ce9   ; DE = A
	ld d,000h		;4cea
	ld b,008h		;4cec   ; ocho bits
	ld hl,00000h		;4cee
L_4CF1:
	add hl,hl			;4cf1
	rla			;4cf2   ; el siguiente, del de mas peso al de menos
	jr nc,L_4CF6		;4cf3
	add hl,de			;4cf5   ; suma si es 1
L_4CF6:
	djnz L_4CF1		;4cf6   ; los que quedan
	pop de			;4cf8
	pop bc			;4cf9
	ret			;4cfa

; ----------------------------------------------------------------------
; DATOS distancia_al_jugador
;   0x4cfb..0x4cfc  (1 bytes)
DATA_distancia_al_jugador:
	defb 000h	; 4cfb

; ======================================================================
; CODIGO 0x4cfc..0x4f83  (647 bytes)
; ======================================================================


conos_que_toca:		; El balon y el jugador
	xor a			;4cfc
	ld (04c91h),a		;4cfd   ; derriba
	ld iy,0b4deh		;4d00   ; el balon
	call conos_que_toca_uno		;4d04
	ld iy,0b4d0h		;4d07   ; y el jugador
conos_que_toca_uno:
	ld ix,0ade6h		;4d0b   ; el primero
	ld b,012h		;4d0f
un_cono:
	push bc			;4d11
	bit 6,(ix+001h)		;4d12   ; quitado
	jr nz,otro_cono		;4d16   ; si el bit 6 de sus marcas es 1
	bit 7,(ix+001h)		;4d18   ; no se ve
	jr z,otro_cono		;4d1c   ; si el bit 7 de sus marcas es 0
	call distancia_entre_fichas		;4d1e   ; a que distancia
	ld bc,0000ch		;4d21
	sbc hl,bc		;4d24   ; a menos de 12: al suelo
	jr nc,otro_cono		;4d26
	ld (ix+000h),005h		;4d28   ; tirado
	ld a,001h		;4d2c
	ld (04c91h),a		;4d2e   ; derriba
otro_cono:
	ld bc,00008h		;4d31
	add ix,bc		;4d34
	pop bc			;4d36
	djnz un_cono		;4d37
	ret			;4d39
distancia_entre_fichas:		; Entre IX e IY: el mayor mas la mitad del menor
	ld c,(ix+002h)		;4d3a   ; la suya
	ld b,(ix+003h)		;4d3d   ; su linea, el byte alto
	ld l,(iy+002h)		;4d40
	ld h,(iy+003h)		;4d43
	ld d,000h		;4d46   ; el centro de la otra: mas lo que mide
	ld e,(iy+006h)		;4d48
	add hl,de			;4d4b
	and a			;4d4c
	sbc hl,bc		;4d4d
	jr nc,largo_sin_signo		;4d4f
	ld c,l			;4d51
	ld b,h			;4d52
	and a			;4d53
	ld hl,00000h		;4d54
	sbc hl,bc		;4d57
largo_sin_signo:
	ld a,h			;4d59
	and a			;4d5a
	jr nz,mas_la_mitad		;4d5b   ; lejos
	ld e,l			;4d5d
	ld d,h			;4d5e
	ld l,(iy+004h)		;4d5f
	ld h,(iy+005h)		;4d62
	ld b,000h		;4d65
	ld c,(iy+007h)		;4d67
	add hl,bc			;4d6a   ; y de lado
	ld c,(ix+004h)		;4d6b   ; su columna
	ld b,(ix+005h)		;4d6e   ; su columna, el byte alto
	and a			;4d71
	sbc hl,bc		;4d72
	jr nc,lado_sin_signo		;4d74
	ld c,l			;4d76
	ld b,h			;4d77
	and a			;4d78
	ld hl,00000h		;4d79
	sbc hl,bc		;4d7c
lado_sin_signo:
	add hl,hl			;4d7e   ; x 2: los pasos son de dos puntos
	ld a,h			;4d7f
	and a			;4d80
	jr nz,mas_la_mitad		;4d81
	push hl			;4d83   ; el mayor de los dos
	push de			;4d84
	and a			;4d85
	sbc hl,de		;4d86
	jr c,el_mayor		;4d88
	pop de			;4d8a
	pop hl			;4d8b
	jr mas_la_mitad		;4d8c
el_mayor:
	pop hl			;4d8e
	pop de			;4d8f
mas_la_mitad:
	sra d		;4d90
	rr e		;4d92
	add hl,de			;4d94
	ret			;4d95
marca_pasados:		; Se pasa por fuera: a la derecha de los de la derecha y a la izquierda de los otros
	ld ix,0ade6h		;4d96
	ld b,012h		;4d9a
L_4D9C:
	push bc			;4d9c
	bit 6,(ix+001h)		;4d9d   ; quitado
	jr nz,L_4DF8		;4da1   ; si el bit 6 de sus marcas es 1
	bit 7,(ix+001h)		;4da3   ; no se ve
	jr z,L_4DF8		;4da7   ; si el bit 7 de sus marcas es 0
	ld a,(ix+000h)		;4da9   ; el tirado no cuenta
	cp 004h		;4dac
	jr nz,cono_sin_pasar		;4dae   ; los tirados no cuentan
	ld hl,(0b4e0h)		;4db0   ; cuatro lineas antes del balon
	ld bc,0fffch		;4db3
	add hl,bc			;4db6
	ex de,hl			;4db7
	ld l,(ix+002h)		;4db8   ; la del cono
	ld h,(ix+003h)		;4dbb   ; su linea, el byte alto
	and a			;4dbe
	sbc hl,de		;4dbf
	jr c,L_4DF8		;4dc1   ; ya lo ha pasado
	ld bc,00010h		;4dc3   ; a su altura, 16 lineas
	sbc hl,bc		;4dc6
	jr nc,L_4DF8		;4dc8
	ld l,(ix+004h)		;4dca   ; su columna
	ld h,(ix+005h)		;4dcd   ; su columna, el byte alto
	ld e,l			;4dd0
	ld d,h			;4dd1
	ld bc,0005ah		;4dd2   ; el eje del campo
	sbc hl,bc		;4dd5
	jr c,cono_de_la_izquierda		;4dd7   ; los de la izquierda
cono_de_la_derecha:
	ex de,hl			;4dd9
	ld bc,(0b4e2h)		;4dda   ; balon x
	sbc hl,bc		;4dde
	jr nc,guarda_la_diferencia		;4de0   ; por la izquierda del todo: no vale
	jr cono_pasado		;4de2
cono_de_la_izquierda:
	ld hl,(0b4e2h)		;4de4   ; balon x
	ld bc,00004h		;4de7
	sbc hl,de		;4dea
	jr nc,guarda_la_diferencia		;4dec
cono_pasado:
	set 0,(ix+001h)		;4dee   ; sus marcas: pasado
guarda_la_diferencia:
	ld (ix+006h),l		;4df2   ; lo que falta para pasarlo
	ld (ix+007h),h		;4df5   ; el byte alto
L_4DF8:
	ld bc,00008h		;4df8
	add ix,bc		;4dfb
	pop bc			;4dfd
	djnz L_4D9C		;4dfe
	ret			;4e00
cono_sin_pasar:
	res 0,(ix+001h)		;4e01   ; sus marcas: sin pasar
	jr L_4DF8		;4e05
pinta_conos_del_lado:		; El aviso del toque y los 18 cuadros de la derecha: rojo tirado, verde pasado, celeste por pasar
	ld a,(04c8fh)		;4e07   ; aviso de toque
	and a			;4e0a
	jr z,quita_el_aviso		;4e0b   ; no hay que tocar
	ld a,000h		;4e0d
	call enciende_aviso		;4e0f   ; el balon: hay que tocarlo ya
	jr cuadros_de_los_conos		;4e12
quita_el_aviso:
	ld a,(04f90h)		;4e14   ; aviso puesto
	and a			;4e17
	call nz,apaga_el_del_toque		;4e18   ; si aviso puesto no es 0
cuadros_de_los_conos:
	ld a,(04c8fh)		;4e1b   ; aviso de toque
	ld (04f90h),a		;4e1e   ; se apunta para el cuadro siguiente
	ld ix,0ade6h		;4e21
	ld iy,002d0h		;4e25   ; el primer cuadro, en la fila 2 y la columna 26
	ld b,009h		;4e29   ; nueve filas
pareja_de_cuadros:
	ld c,b			;4e2b
	ld e,000h		;4e2c   ; cuantos pasados
L_4E2E:
	push bc			;4e2e
	ld bc,00008h		;4e2f   ; dos por fila
	ld a,(ix+000h)		;4e32   ; su dibujo
	cp 004h		;4e35   ; tirado?
	ld a,081h		;4e37   ; rojo
	jr nz,L_4E46		;4e39   ; si su dibujo no es 4
	ld a,071h		;4e3b   ; celeste
	bit 0,(ix+001h)		;4e3d   ; sus marcas
	jr z,L_4E46		;4e41   ; por pasar
	ld a,021h		;4e43   ; verde
	inc e			;4e45   ; y uno mas
L_4E46:
	push de			;4e46
	push iy		;4e47
	pop hl			;4e49
	ld de,02000h		;4e4a   ; los colores van 0x2000 mas alla
	add hl,de			;4e4d
	add hl,bc			;4e4e
	call byte_a_vram		;4e4f   ; su color
	pop de			;4e52
	push iy		;4e53
	pop hl			;4e55
	add hl,bc			;4e56
	ld a,018h		;4e57   ; el cuadro
	call byte_a_vram		;4e59
	ld bc,00008h		;4e5c
	add ix,bc		;4e5f
	ld bc,00006h		;4e61   ; y el de la derecha
	ld a,(ix+000h)		;4e64   ; su dibujo
	cp 004h		;4e67
	ld a,081h		;4e69
	jr nz,L_4E78		;4e6b   ; si su dibujo no es 4
	ld a,071h		;4e6d
	bit 0,(ix+001h)		;4e6f   ; sus marcas
	jr z,L_4E78		;4e73   ; si el bit 0 de sus marcas es 0
	ld a,021h		;4e75
	inc e			;4e77
L_4E78:
	push de			;4e78
	push iy		;4e79
	pop hl			;4e7b
	ld de,02000h		;4e7c
	add hl,de			;4e7f
	add hl,bc			;4e80
	call byte_a_vram		;4e81
	pop de			;4e84
	push iy		;4e85
	pop hl			;4e87
	add hl,bc			;4e88
	ld a,018h		;4e89
	call byte_a_vram		;4e8b
	ld bc,00100h		;4e8e
	add iy,bc		;4e91   ; la fila de abajo
	ld bc,00008h		;4e93
	add ix,bc		;4e96
	pop bc			;4e98
	djnz L_4E2E		;4e99
	ld a,e			;4e9b   ; lleva la cuenta de los pasados
	ld (053b1h),a		;4e9c   ; superados
	ld (05feeh),a		;4e9f   ; aciertos
	jp escribe_aciertos		;4ea2
byte_a_vram:		; A en la VRAM HL
	push de			;4ea5
	ld e,a			;4ea6
	ld a,l			;4ea7   ; la direccion
	di			;4ea8
	nop			;4ea9
	out (099h),a		;4eaa   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,h			;4eac
	or 040h		;4ead   ; bit 6: para escribir
	nop			;4eaf
	out (099h),a		;4eb0   ; y el alto, o el numero de registro
	ei			;4eb2
	ld a,e			;4eb3
	nop			;4eb4
	out (098h),a		;4eb5   ; a la VRAM
	pop de			;4eb7
	ret			;4eb8
escribe:		; Un texto con sus ordenes dentro: 1 y 2, letra normal y doble; 16, tinta; 17, papel; 18, brillo; 20, el color entero; 21, el de siempre; 31, fila y columna; 0, el final
	ld a,(hl)			;4eb9   ; una letra
	inc hl			;4eba
	cp 01fh		;4ebb   ; fila y columna
	jr z,pon_en_su_sitio		;4ebd
	cp 001h		;4ebf   ; letra normal
	jr z,letra_normal		;4ec1
	cp 002h		;4ec3   ; doble
	jr z,letra_grande		;4ec5
	cp 010h		;4ec7   ; tinta
	jr z,pon_tinta		;4ec9
	cp 011h		;4ecb   ; papel
	jr z,pon_papel		;4ecd
	cp 012h		;4ecf   ; brillo
	jr z,pon_brillo		;4ed1
	cp 013h		;4ed3   ; parpadeo
	jr z,pon_parpadeo		;4ed5
	cp 014h		;4ed7   ; el color entero
	jp z,pon_color		;4ed9
	cp 015h		;4edc   ; el de siempre
	jp z,color_normal		;4ede
	and a			;4ee1   ; el final
	jr z,L_4EE9		;4ee2
	call escribe_letra		;4ee4   ; una letra cualquiera
	jr escribe		;4ee7   ; y la siguiente
L_4EE9:
	ld a,(0b8beh)		;4ee9   ; al acabar, el color de siempre
	ld (0b8bfh),a		;4eec   ; colores texto
	ret			;4eef
pon_en_su_sitio:
	ld c,(hl)			;4ef0
	inc hl			;4ef1
	ld b,(hl)			;4ef2
	inc hl			;4ef3
	ld (0b8c0h),bc		;4ef4   ; posicion
	jr escribe		;4ef8
letra_normal:
	xor a			;4efa
	ld (0b8ffh),a		;4efb   ; letra doble
	jr escribe		;4efe
letra_grande:
	ld a,001h		;4f00
	ld (0b8ffh),a		;4f02   ; letra doble
	jr escribe		;4f05
pon_papel:
	ld a,(hl)			;4f07   ; el color
	call color_del_spectrum		;4f08   ; a la paleta del MSX
	inc hl			;4f0b
	and 00fh		;4f0c
	ld c,a			;4f0e
	ld a,(0b8bfh)		;4f0f   ; el papel es la mitad baja
	and 0f0h		;4f12
	or c			;4f14
	ld (0b8bfh),a		;4f15   ; colores texto
	jr escribe		;4f18
pon_tinta:
	ld a,(hl)			;4f1a   ; el color
	call color_del_spectrum		;4f1b   ; a la paleta del MSX
	inc hl			;4f1e
	sla a		;4f1f   ; la tinta, la mitad alta
	sla a		;4f21
	sla a		;4f23
	sla a		;4f25
	and 0f0h		;4f27
	ld c,a			;4f29
	ld a,(0b8bfh)		;4f2a   ; colores texto
	and 00fh		;4f2d
	or c			;4f2f
	ld (0b8bfh),a		;4f30   ; colores texto
	jr escribe		;4f33
pon_brillo:
	ld a,(hl)			;4f35
	inc hl			;4f36
	rr a		;4f37
	and 080h		;4f39
	ld c,a			;4f3b
	ld a,(0b8bfh)		;4f3c   ; colores texto
	and 07fh		;4f3f
	or c			;4f41
	ld (0b8bfh),a		;4f42   ; colores texto
	jp escribe		;4f45
pon_parpadeo:
	ld a,(hl)			;4f48
	inc hl			;4f49
	rr a		;4f4a
	rr a		;4f4c
	and 040h		;4f4e
	ld c,a			;4f50
	ld a,(0b8bfh)		;4f51   ; colores texto
	and 0bfh		;4f54
	or c			;4f56
	ld (0b8bfh),a		;4f57   ; colores texto
	jp escribe		;4f5a
pon_color:
	ld a,(hl)			;4f5d
	inc hl			;4f5e
	ld (0b8bfh),a		;4f5f   ; colores texto
	jp escribe		;4f62
color_normal:
	ld a,(0b8beh)		;4f65   ; colores de siempre
	ld (0b8bfh),a		;4f68   ; colores texto
	jp escribe		;4f6b
color_del_spectrum:		; De 0-7 a la paleta del MSX
	push hl			;4f6e
	push bc			;4f6f
	cp 008h		;4f70   ; solo del 0 al 7
	jr nc,L_4F7E		;4f72
	ld c,a			;4f74
	ld b,000h		;4f75
	ld hl,04f83h		;4f77   ; colores spectrum
	add hl,bc			;4f7a   ; su color
	ld a,(hl)			;4f7b
	add a,00ah		;4f7c
L_4F7E:
	sub 00ah		;4f7e
	pop bc			;4f80
	pop hl			;4f81
	ret			;4f82

; ----------------------------------------------------------------------
; DATOS colores_spectrum: Los ocho colores del Spectrum en la paleta del MSX
;   0x4f83..0x4f8b  (8 bytes)
DATA_colores_spectrum:
	defb 001h,004h,008h,00dh,002h,007h,00bh,00fh	; 4f83  ........

; ======================================================================
; CODIGO 0x4f8b..0x4f90  (5 bytes)
; ======================================================================


apaga_el_del_toque:
	xor a			;4f8b
	call apaga_aviso		;4f8c
	ret			;4f8f

; ----------------------------------------------------------------------
; DATOS aviso_encendido
;   0x4f90..0x4f91  (1 bytes)
DATA_aviso_encendido:
	defb 000h	; 4f90

; ----------------------------------------------------------------------
; DATOS cono_ultimo: Su numero y donde esta su ficha
;   0x4f91..0x4f94  (3 bytes)
DATA_cono_ultimo:
	defb 000h	; 4f91
	defw 0ade6h	; 4f92

; ----------------------------------------------------------------------
; DATOS texto_balon: "BALON": no lo escribe nadie
;   0x4f94..0x4fa0  (12 bytes)
DATA_texto_balon:
	defb 042h,041h,04ch,04fh,04eh,000h,020h,020h,020h,020h,020h,000h	; 4f94  BALON.     .

; ======================================================================
; CODIGO 0x4fa0..0x506d  (205 bytes)
; ======================================================================


a_la_vista:		; Z si el jugador o el balon se salen de lo que se ve, o de los lados
	ld hl,(052a9h)		;4fa0   ; la linea de arriba, con ocho de margen
	ld bc,00008h		;4fa3
	and a			;4fa6
	sbc hl,bc		;4fa7
	jr c,L_4FED		;4fa9   ; si camara y < 8
	ld c,l			;4fab
	ld b,h			;4fac
	ld hl,(0b4d2h)		;4fad   ; el jugador
	sbc hl,bc		;4fb0
	jr c,se_sale_por_abajo		;4fb2   ; por encima
	ld de,00090h		;4fb4   ; 144 lineas mas abajo
	sbc hl,de		;4fb7
	jr nc,se_sale_por_abajo		;4fb9   ; por debajo
	ld hl,(0b4e0h)		;4fbb   ; el balon
	sbc hl,bc		;4fbe
	jr c,se_sale_por_un_lado		;4fc0
	ld de,00090h		;4fc2
	sbc hl,de		;4fc5
	jr nc,se_sale_por_un_lado		;4fc7
	ld hl,(0b4d4h)		;4fc9   ; jugador x
	ld bc,00030h		;4fcc
	and a			;4fcf
	sbc hl,bc		;4fd0
	jr c,se_sale_por_abajo		;4fd2   ; por la izquierda
	ld bc,00048h		;4fd4   ; de la 48 a la 120
	sbc hl,bc		;4fd7
	jr nc,se_sale_por_abajo		;4fd9   ; si jugador x - 48 >= 72
	ld hl,(0b4e2h)		;4fdb   ; y la del balon
	ld bc,00032h		;4fde
	and a			;4fe1
	sbc hl,bc		;4fe2
	jr c,se_sale_por_un_lado		;4fe4   ; si balon x < 50
	ld bc,0004ah		;4fe6
	sbc hl,bc		;4fe9
	jr nc,se_sale_por_un_lado		;4feb   ; si balon x - 50 >= 74
L_4FED:
	ld b,000h		;4fed   ; a la vista
	ld a,001h		;4fef
	and a			;4ff1
	ret			;4ff2
se_sale_por_abajo:
	ld b,001h		;4ff3
	xor a			;4ff5
	ret			;4ff6
se_sale_por_un_lado:
	ld b,002h		;4ff7
	xor a			;4ff9
	ret			;4ffa
mueve_jugador_de_regates:
	ld hl,(0b4d2h)		;4ffb   ; donde esta
	ld e,l			;4ffe
	ld d,h			;4fff
	ld bc,000f0h		;5000   ; en las 240 lineas ultimas anda solo
	sbc hl,bc		;5003
	jr c,L_501E		;5005   ; ya ha llegado
	ld a,(0ade7h)		;5007   ; si queda algun cono por delante
	bit 6,a		;500a   ; si esta quitado, no se mira
	jr nz,anda_solo		;500c   ; si el bit 6 de primer cono estado es 1
	ld bc,00005h		;500e
	sbc hl,bc		;5011
	jr nc,lo_lleva_el		;5013   ; si jugador y - 240 >= 5
anda_solo:
	ld a,001h		;5015   ; en los pies
	ld (052a8h),a		;5017   ; estado balon
	xor a			;501a   ; ni un paso
	ld (04c8dh),a		;501b   ; pasos sin tocarla
L_501E:
	ex de,hl			;501e
	ld d,000h		;501f
	ld e,011h		;5021   ; hacia arriba y tocando
	ld bc,00087h		;5023
	and a			;5026
	sbc hl,bc		;5027
	jr nc,segun_los_mandos		;5029
	ld e,010h		;502b   ; y al final chuta
	ld a,(053b2h)		;502d   ; un paso mas del final
	inc a			;5030
	ld (053b2h),a		;5031   ; pasos del final
	jr segun_los_mandos		;5034
lo_lleva_el:
	ld hl,(0412eh)		;5036   ; teclas elegidas
	call lee_mandos		;5039
segun_los_mandos:
	ld (0506dh),de		;503c   ; mandos
	ld hl,(0b4d4h)		;5040   ; de lado
	ld a,e			;5043
	and 00ch		;5044   ; izquierda o derecha
	jr z,de_arriba_abajo		;5046
	ld bc,0fffdh		;5048   ; tres pasos a la izquierda
	bit 2,a		;504b
	jr nz,L_5052		;504d
	ld bc,00003h		;504f   ; a la derecha
L_5052:
	add hl,bc			;5052
	ld (0b4d4h),hl		;5053   ; jugador x
de_arriba_abajo:
	ld hl,(0b4d2h)		;5056   ; jugador y
	ld a,e			;5059   ; arriba o abajo
	and 003h		;505a
	jr z,L_506C		;505c
	ld bc,0fffch		;505e   ; cuatro lineas arriba
	bit 0,a		;5061
	jr nz,L_5068		;5063
	ld bc,00004h		;5065
L_5068:
	add hl,bc			;5068
	ld (0b4d2h),hl		;5069   ; jugador y
L_506C:
	ret			;506c

; ----------------------------------------------------------------------
; DATOS mandos_del_jugador: Un bit por tecla, de arriba a pausa
;   0x506d..0x506f  (2 bytes)
DATA_mandos_del_jugador:
	defb 000h,000h	; 506d

; ======================================================================
; CODIGO 0x506f..0x5081  (18 bytes)
; ======================================================================


apunta_direccion:		; De los mandos al numero de direccion
	ld a,(0506dh)		;506f   ; mandos
	and 00fh		;5072   ; parado: la de antes
	ret z			;5074
	ld l,a			;5075
	ld h,000h		;5076
	ld bc,05081h		;5078   ; mandos a direccion
	add hl,bc			;507b
	ld a,(hl)			;507c   ; su numero
	ld (05091h),a		;507d   ; direccion
	ret			;5080

; ----------------------------------------------------------------------
; DATOS mandos_a_direccion: De los cuatro mandos a la direccion, de 0 a 8
;   0x5081..0x5091  (16 bytes)
DATA_mandos_a_direccion:
	defb 008h,002h,006h,008h,000h,001h,007h,000h,004h,003h,005h,004h,008h,002h,006h,000h	; 5081  ................

; ----------------------------------------------------------------------
; DATOS direccion_que_lleva
;   0x5091..0x5092  (1 bytes)
DATA_direccion_que_lleva:
	defb 000h	; 5091

; ======================================================================
; CODIGO 0x5092..0x5117  (133 bytes)
; ======================================================================


pinta_jugador:		; Anda con cuatro dibujos; el bit 7 de la tabla lo pone del reves
	ld ix,0b4d0h		;5092   ; dibujo jugador
	ld a,(0506dh)		;5096   ; los mandos
pinta_uno_que_anda:
	and 00fh		;5099
	jr z,L_50CE		;509b   ; parado: el mismo dibujo
	ld c,a			;509d
	ld a,(ix+00ch)		;509e   ; su paso
	inc a			;50a1   ; el paso siguiente
	cp 004h		;50a2
	jr c,L_50A7		;50a4   ; de 0 a 3
	xor a			;50a6
L_50A7:
	ld (ix+00ch),a		;50a7   ; su paso
	ld hl,05127h		;50aa   ; lo que suma ese paso
	ld e,a			;50ad
	ld d,000h		;50ae
	add hl,de			;50b0
	ld e,(hl)			;50b1
pinta_quieto:
	ld hl,05117h		;50b2   ; dibujos por mando
	ld b,000h		;50b5
	add hl,bc			;50b7
	ld a,(hl)			;50b8   ; el primer dibujo de ese mando
	ld hl,00000h		;50b9   ; del derecho
	bit 7,a		;50bc   ; el bit 7: del reves
	jr z,con_su_reves		;50be
	res 7,a		;50c0
	set 7,l		;50c2
con_su_reves:
	ld (ix+00ah),l		;50c4   ; del reves
	ld (ix+00bh),h		;50c7
	add a,e			;50ca
	ld (ix+000h),a		;50cb   ; y el dibujo
L_50CE:
	ld de,(052a9h)		;50ce   ; camara y
	ld l,(ix+002h)		;50d2   ; su linea en la pantalla
	ld h,(ix+003h)		;50d5   ; su linea, el byte alto
	and a			;50d8
	sbc hl,de		;50d9
	ld (ix+008h),l		;50db   ; su linea en la ventana
	ld (ix+009h),h		;50de   ; su linea en la ventana, el byte alto
	ld (0c9d2h),hl		;50e1   ; p1
	ld l,(ix+004h)		;50e4   ; su columna
	ld h,(ix+005h)		;50e7   ; su columna, el byte alto
	ld a,(04130h)		;50ea   ; prueba
	cp 000h		;50ed   ; en los regates, un paso mas a la izquierda
	jr z,L_50F2		;50ef   ; si prueba es 0
	dec hl			;50f1
L_50F2:
	ld (0c9d4h),hl		;50f2   ; p2
	ld a,(ix+000h)		;50f5   ; su dibujo
	ld l,a			;50f8
	ld h,000h		;50f9
	add hl,hl			;50fb   ; dos bytes por dibujo
	ld bc,070e2h		;50fc   ; la tabla de dibujos la cambia cada prueba
	add hl,bc			;50ff
	ld e,(hl)			;5100
	inc hl			;5101
	ld d,(hl)			;5102
	ld hl,0710ah		;5103   ; y los dibujos tambien
	add hl,de			;5106   ; su direccion
	ld (0c9d6h),hl		;5107   ; p3
	ld l,(ix+00ah)		;510a   ; del reves
	ld h,(ix+00bh)		;510d
	ld (0c9d8h),hl		;5110   ; p4
	call pinta_dibujo		;5113
	ret			;5116

; ----------------------------------------------------------------------
; DATOS dibujos_por_mando: El primer dibujo de cada mando; con el bit 7, del
;   reves
;   0x5117..0x5127  (16 bytes)
DATA_dibujos_por_mando:
	defb 000h,006h,086h,000h,000h,003h,083h,000h,00ch,009h,089h,00ch,000h,006h,086h,000h	; 5117  ................

; ----------------------------------------------------------------------
; DATOS pasos_al_andar
;   0x5127..0x512b  (4 bytes)
DATA_pasos_al_andar:
	defb 001h,002h,001h,000h	; 5127

; ======================================================================
; CODIGO 0x512b..0x514d  (34 bytes)
; ======================================================================


pinta_el_balon:
	ld b,001h		;512b   ; uno
	ld ix,0b4deh		;512d   ; el balon
	set 7,(ix+001h)		;5131   ; a la vista
	jr $+39		;5135
pinta_sombras:
	call sombras_a_la_vista		;5137   ; cuales se ven
	ld b,012h		;513a   ; 18
	ld ix,0ae76h		;513c   ; sus sombras
	jr $+28		;5140
pinta_marcas_del_suelo:
	call marcas_a_la_vista		;5142   ; cuales se ven
	ld b,003h		;5145   ; tres
	ld ix,0af06h		;5147
	jr $+17		;514b

; ----------------------------------------------------------------------
; DATOS tamanio_8: Otra entrada con fichas de 8 bytes: no la llama nadie
;   0x514d..0x5156  (9 bytes)
DATA_tamanio_8:
	defb 011h,008h,000h,0edh,053h,0a6h,051h,018h,00dh	; 514d  ....S.Q..

; ======================================================================
; CODIGO 0x5156..0x521c  (198 bytes)
; ======================================================================


pinta_conos:
	ld b,012h		;5156   ; 18
	ld ix,0ade6h		;5158
pinta_fichas_ix:		; B fichas desde IX, si estan a la vista
	ld de,00008h		;515c
	ld (L_51A5+1),de		;515f   ; cambia la instruccion de 0x51A5
una_ficha:
	push bc			;5163
	bit 7,(ix+001h)		;5164   ; no se ve
	jr z,L_51A5		;5168   ; si el bit 7 de sus marcas es 0
	ld de,(052a9h)		;516a   ; su linea en la pantalla
	ld l,(ix+002h)		;516e   ; su linea
	ld h,(ix+003h)		;5171   ; su linea, el byte alto
	and a			;5174
	sbc hl,de		;5175
	ld (0c9d2h),hl		;5177   ; p1
	ld l,(ix+004h)		;517a   ; su columna
	ld h,(ix+005h)		;517d   ; su columna, el byte alto
	ld (0c9d4h),hl		;5180   ; p2
	ld a,(ix+000h)		;5183   ; su dibujo
	ld l,a			;5186   ; dos bytes por dibujo
	ld h,000h		;5187
	add hl,hl			;5189
	ld bc,07998h		;518a   ; la tabla la cambia cada prueba
	add hl,bc			;518d
	ld e,(hl)			;518e
	inc hl			;518f
	ld d,(hl)			;5190
	ld hl,079ach		;5191   ; y los dibujos
	add hl,de			;5194
	ld (0c9d6h),hl		;5195   ; p3
	ld hl,00000h		;5198
	ld (0c9d8h),hl		;519b   ; p4: siempre del derecho
	push ix		;519e
	call pinta_dibujo		;51a0
	pop ix		;51a3
L_51A5:
	ld bc,00008h		;51a5   ; lo que mide cada ficha
	add ix,bc		;51a8
	pop bc			;51aa
	djnz una_ficha		;51ab
	ret			;51ad
conos_a_la_vista:
	ld b,012h		;51ae   ; 18
	ld ix,0ade6h		;51b0
	call marca_visibles		;51b4
	ld a,(0521ch)		;51b7   ; la ultima que se ve
	ld hl,(0521dh)		;51ba   ; ficha del visible
	ld (04f91h),a		;51bd   ; ultimo visible
	ld (04f92h),hl		;51c0   ; ficha del ultimo
	ret			;51c3
marcas_a_la_vista:
	ld b,003h		;51c4
	ld ix,0af06h		;51c6
	jr marca_visibles		;51ca
sombras_a_la_vista:
	ld b,012h		;51cc
	ld ix,0ae76h		;51ce
marca_visibles:		; Pone el bit 7 a las que caen en lo que se ve, y apunta la ultima
	push bc			;51d2
	res 7,(ix+001h)		;51d3   ; de momento, no se ve
	bit 6,(ix+001h)		;51d7   ; sus marcas
	jr nz,pasa_a_otra		;51db   ; las quitadas no cuentan
	ld hl,(052a9h)		;51dd   ; camara y
	ld de,00020h		;51e0   ; desde 32 lineas mas arriba
	and a			;51e3
	sbc hl,de		;51e4
	ld bc,000b0h		;51e6
	jr nc,comprueba_una		;51e9   ; 176 lineas
	ld hl,(052a9h)		;51eb   ; camara y
	ld bc,00090h		;51ee
comprueba_una:
	ld e,l			;51f1
	ld d,h			;51f2
	ld l,(ix+002h)		;51f3   ; su linea
	ld h,(ix+003h)		;51f6   ; su linea, el byte alto
	and a			;51f9   ; lo que hay desde alli
	sbc hl,de		;51fa
	jr c,pasa_a_otra		;51fc   ; mas arriba
	and a			;51fe
	sbc hl,bc		;51ff
	jr nc,pasa_a_otra		;5201   ; despues
	set 7,(ix+001h)		;5203   ; se ve
	pop bc			;5207
	push bc			;5208
	ld a,012h		;5209   ; que numero hace
	sub b			;520b
	ld (0521ch),a		;520c   ; cual era
	ld (0521dh),ix		;520f   ; ficha del visible
pasa_a_otra:
	ld bc,00008h		;5213
	add ix,bc		;5216
	pop bc			;5218
	djnz marca_visibles		;5219
	ret			;521b

; ----------------------------------------------------------------------
; DATOS ultimo_a_la_vista
;   0x521c..0x521f  (3 bytes)
DATA_ultimo_a_la_vista:
	defb 000h,0e6h,0adh	; 521c

; ======================================================================
; CODIGO 0x521f..0x5257  (56 bytes)
; ======================================================================


lee_mandos:		; Los seis de HL, un bit cada uno. Arriba y abajo a la vez, o izquierda y derecha, se anulan
	call lee_ocho_teclas		;521f   ; los ocho
	ld a,e			;5222
	and 003h		;5223   ; arriba y abajo
	cp 003h		;5225
	jr nz,L_522D		;5227
	res 0,e		;5229   ; fuera los dos
	res 1,e		;522b
L_522D:
	ld a,e			;522d   ; izquierda y derecha
	and 00ch		;522e
	cp 00ch		;5230
	ret nz			;5232
	res 2,e		;5233   ; fuera los dos
	res 3,e		;5235
	ret			;5237
lee_ocho_teclas:
	ld de,00000h		;5238   ; ninguno
	ld b,008h		;523b   ; ocho
L_523D:
	srl d		;523d   ; deja sitio al bit
	rr e		;523f
	ld a,(hl)			;5241
	push bc			;5242
	push hl			;5243
	push de			;5244
	call mira_tecla		;5245   ; la siguiente tecla
	pop de			;5248
	pop hl			;5249
	pop bc			;524a
	jr nz,no_esta_pulsada		;524b
	set 7,e		;524d   ; pulsada
no_esta_pulsada:
	inc hl			;524f
	djnz L_523D		;5250
	ld (05257h),de		;5252   ; mandos leidos
	ret			;5256

; ----------------------------------------------------------------------
; DATOS lo_leido
;   0x5257..0x5259  (2 bytes)
DATA_lo_leido:
	defb 000h,000h	; 5257

; ======================================================================
; CODIGO 0x5259..0x52a8  (79 bytes)
; ======================================================================


pone_sombras:		; De cada cono, la suya, 11 lineas mas arriba y 8 pasos a un lado
	ld ix,0ade6h		;5259
	ld b,012h		;525d   ; 18
	ld iy,0ae76h		;525f   ; las sombras
L_5263:
	push bc			;5263
	ld (ix+000h),004h		;5264   ; de pie
	ld (ix+001h),000h		;5268   ; sin marcas
	ld a,(ix+004h)		;526c   ; de que lado esta
	cp 05ah		;526f
	ld d,006h		;5271
	ld e,0f8h		;5273
	jr c,sombra_del_lado		;5275   ; los de la izquierda, ocho pasos a la izquierda
	ld d,007h		;5277   ; y los otros, a la derecha
	ld e,008h		;5279
sombra_del_lado:
	add a,e			;527b
	ld (iy+004h),a		;527c
	ld (iy+005h),000h		;527f
	ld (iy+000h),d		;5283   ; el dibujo
	ld l,(ix+002h)		;5286   ; su linea
	ld h,(ix+003h)		;5289   ; su linea, el byte alto
	ld de,0fff5h		;528c   ; 11 lineas mas arriba
	add hl,de			;528f
	ld (iy+002h),l		;5290
	ld (iy+003h),h		;5293
	xor a			;5296
	ld (iy+006h),a		;5297
	ld (iy+007h),a		;529a
	ld de,00008h		;529d
	add ix,de		;52a0
	add iy,de		;52a2
	pop bc			;52a4
	djnz L_5263		;52a5
	ret			;52a7

; ----------------------------------------------------------------------
; DATOS estado_del_balon
;   0x52a8..0x52a9  (1 bytes)
DATA_estado_del_balon:
	defb 0ffh	; 52a8

; ----------------------------------------------------------------------
; DATOS camara_arriba
;   0x52a9..0x52ab  (2 bytes)
DATA_camara_arriba:
	defw 00000h	; 52a9

; ----------------------------------------------------------------------
; DATOS camara_de_lado
;   0x52ab..0x52ad  (2 bytes)
DATA_camara_de_lado:
	defw 00036h	; 52ab

; ----------------------------------------------------------------------
; DATOS de_donde_sale
;   0x52ad..0x52af  (2 bytes)
DATA_de_donde_sale:
	defw 002c6h	; 52ad

; ----------------------------------------------------------------------
; DATOS rebote_del_balon
;   0x52af..0x52b0  (1 bytes)
DATA_rebote_del_balon:
	defb 000h	; 52af

; ----------------------------------------------------------------------
; DATOS resto_52b0: Guarda y repone el gancho de la interrupcion del MSX y
;   salta a 0xA413, donde ahora hay un dibujo: un resto. No lo llama nadie
;   0x52b0..0x52c5  (21 bytes)
DATA_resto_52b0:
	defb 0ffh,0ffh	; 52b0
	defb 0c1h,0c1h,0f3h,03ah,0b0h,052h,032h,038h,000h,02ah,0b1h,052h,022h,039h,000h,0fbh,0c3h,013h,0a4h	; 52b2  ...:.R28.*.R"9.....

; ======================================================================
; CODIGO 0x52c5..0x5351  (140 bytes)
; ======================================================================


guarda_campo:		; El campo recien montado, para no tener que montarlo entero en cada cuadro
	ld hl,0cf7ah		;52c5   ; del bufer...
	ld de,0ca3ah		;52c8   ; ...a la copia
	ld bc,00540h		;52cb   ; 64 lineas
	jp copia_deprisa		;52ce
compone_campo:		; Copia el campo guardado corriendolo las lineas que toque: el dibujo se repite cada 64
	call linea_por_21		;52d1   ; las lineas que toca correr
	ld de,0cf7ah		;52d4   ; donde se compone
	call primer_trozo		;52d7
	call copia_1344		;52da   ; las que quedan de la primera copia
	ld a,(052a9h)		;52dd   ; y lo que falte, otra vez desde el principio
	and 03fh		;52e0
	jr z,ultimo_trozo		;52e2   ; justas
	cp 031h		;52e4
	jr nc,trozo_entero		;52e6   ; faltan mas de una copia
con_dos_trozos:
	ld hl,00150h		;52e8   ; las 16 ultimas
trozo_desde_hl:		; BC = la direccion en el bufer: la linea por 21 mas HL
	push de			;52eb
	ld de,(05351h)		;52ec   ; linea x21
	add hl,de			;52f0
	ld c,l			;52f1
	ld b,h			;52f2
	ld hl,0ca3ah		;52f3   ; bufer 1
	pop de			;52f6
	jp copia_deprisa		;52f7
trozo_entero:
	ld hl,00000h		;52fa
	call trozo_desde_hl		;52fd
	call primer_trozo		;5300
	ld hl,(05351h)		;5303   ; linea x21
	ld bc,003f0h		;5306
	and a			;5309
	sbc hl,bc		;530a
	ld c,l			;530c
	ld b,h			;530d
	ld hl,0ca3ah		;530e   ; bufer 1
	jp copia_deprisa		;5311
ultimo_trozo:
	ld bc,(05351h)		;5314   ; linea x21
	ld hl,0ca3ah		;5318   ; bufer 1
	add hl,bc			;531b
	ld bc,00150h		;531c
	jp copia_deprisa		;531f
primer_trozo:
	push de			;5322
	ld de,(05351h)		;5323   ; linea x21
	ld hl,00540h		;5327
	and a			;532a
	sbc hl,de		;532b
	ld c,l			;532d
	ld b,h			;532e
	ld hl,0ca3ah		;532f   ; bufer 1
	add hl,de			;5332
	pop de			;5333
	jp copia_deprisa		;5334
linea_por_21:
	ld a,(052a9h)		;5337   ; la linea
	and 03fh		;533a   ; dentro de las 64
	ld e,a			;533c
	ld d,000h		;533d
	ld b,008h		;533f
	ld a,015h		;5341
	ld hl,00000h		;5343
L_5346:
	add hl,hl			;5346
	rla			;5347
	jr nc,L_534B		;5348
	add hl,de			;534a
L_534B:
	djnz L_5346		;534b
	ld (05351h),hl		;534d   ; linea x21
	ret			;5350

; ----------------------------------------------------------------------
; DATOS lineas_corridas
;   0x5351..0x5353  (2 bytes)
DATA_lineas_corridas:
	defb 000h,000h	; 5351

; ======================================================================
; CODIGO 0x5353..0x53ad  (90 bytes)
; ======================================================================


copia_1344:
	ld hl,0ca3ah		;5353   ; bufer 1
	ld bc,00540h		;5356
copia_deprisa:		; BC bytes, de 21 en 21
	ldi		;5359   ; 21 bytes, una linea
	ldi		;535b
	ldi		;535d
	ldi		;535f
	ldi		;5361
	ldi		;5363
	ldi		;5365
	ldi		;5367
	ldi		;5369
	ldi		;536b
	ldi		;536d
	ldi		;536f
	ldi		;5371
	ldi		;5373
	ldi		;5375
	ldi		;5377
	ldi		;5379
	ldi		;537b
	ldi		;537d
	ldi		;537f
	ldi		;5381
	jp pe,copia_deprisa		;5383   ; mientras queden
	ret			;5386
raiz:		; Raiz cuadrada de HL
	push de			;5387   ; guarda lo que usa
	push bc			;5388
	add hl,hl			;5389   ; x 16
	add hl,hl			;538a
	add hl,hl			;538b
	add hl,hl			;538c
	ld d,000h		;538d
	ld a,000h		;538f
	ld b,006h		;5391   ; seis cifras del resultado
L_5393:
	add hl,hl			;5393   ; dos bits mas
	rl a		;5394   ; pasan a A
	add hl,hl			;5396
	rl a		;5397
	sla d		;5399
	ld e,d			;539b   ; E = 2 x lo que lleva, mas 1
	sla e		;539c
	inc e			;539e
	cp e			;539f
	jr c,L_53A4		;53a0   ; no cabe: esa cifra es 0
	inc d			;53a2   ; cabe: es 1
	sub e			;53a3   ; y se resta
L_53A4:
	djnz L_5393		;53a4   ; la cifra siguiente
	ld l,a			;53a6   ; el resto
	ld h,000h		;53a7
	ld a,d			;53a9   ; A = la raiz
	pop bc			;53aa
	pop de			;53ab
	ret			;53ac

; ----------------------------------------------------------------------
; DATOS marcha_del_juego: Dificultad, vidas, intentos, jugada, superados y
;   pasos del final
;   0x53ad..0x53b3  (6 bytes)
DATA_marcha_del_juego:
	defb 001h,003h,00ah,000h,000h,000h	; 53ad

; ======================================================================
; CODIGO 0x53b3..0x5529  (374 bytes)
; ======================================================================


pone_conos:		; Segun la dificultad: cada cuanto van, cuanto se apartan y los pasos que aguanta el balon
	ld a,(053adh)		;53b3   ; segun la dificultad
	cp 003h		;53b6
	jp z,conos_dificultad_3		;53b8   ; si dificultad es 3
	cp 002h		;53bb
	jp z,conos_dificultad_2		;53bd   ; si dificultad es 2
	ld a,001h		;53c0
	ld (053adh),a		;53c2   ; dificultad
	ld a,012h		;53c5   ; dificultad 1: el balon se va a los 18 pasos
	ld (04b66h),a		;53c7   ; cambia la instruccion de 0x4B65
	ld a,00bh		;53ca   ; y avisa a los 11
	ld (04b6eh),a		;53cc   ; cambia la instruccion de 0x4B6D
	ld hl,0003ch		;53cf   ; un cono cada 60 lineas
	ld (0540bh),hl		;53d2   ; a los dos sumandos
	ld (05432h),hl		;53d5   ; cambia la instruccion de 0x5431
	ld de,00060h		;53d8   ; los de un lado
	ld bc,0004ch		;53db   ; y los del otro
reparte_conos:
	ld hl,000f0h		;53de   ; la primera, en la linea 240
	ld a,012h		;53e1   ; 18 vueltas
	ld ix,0ade6h		;53e3
pareja_de_conos:
	push af			;53e7
	ld (ix+000h),004h		;53e8   ; de pie, sin marcas
	ld (ix+001h),000h		;53ec   ; sus marcas
	ld (ix+002h),l		;53f0   ; su linea
	ld (ix+003h),h		;53f3   ; el byte alto
	ld (ix+004h),e		;53f6   ; su columna
	ld (ix+005h),d		;53f9   ; el byte alto
	ld (ix+006h),000h		;53fc   ; lo que falta para pasarlo
	ld (ix+007h),000h		;5400   ; el byte alto
	push bc			;5404
	ld bc,00008h		;5405   ; el siguiente
	add ix,bc		;5408
	ld bc,00000h		;540a   ; lo escribe 0x53D2 o 0x5453
	add hl,bc			;540d
	pop bc			;540e
	ld (ix+000h),004h		;540f   ; lo mismo, del otro lado
	ld (ix+001h),000h		;5413   ; sus marcas
	ld (ix+002h),l		;5417   ; su linea
	ld (ix+003h),h		;541a   ; el byte alto
	ld (ix+004h),c		;541d   ; su columna
	ld (ix+005h),b		;5420   ; el byte alto
	ld (ix+006h),000h		;5423   ; lo que falta para pasarlo
	ld (ix+007h),000h		;5427   ; el byte alto
	push bc			;542b
	ld bc,00008h		;542c
	add ix,bc		;542f
	ld bc,00000h		;5431   ; lo escribe 0x53D5 o 0x5456
	add hl,bc			;5434
	pop bc			;5435
	pop af			;5436
	dec a			;5437
	jr nz,pareja_de_conos		;5438
	sra h		;543a   ; la salida, detras del ultimo
	rr l		;543c
	ld bc,0003ch		;543e
	add hl,bc			;5441   ; mas 60
	ld (052adh),hl		;5442   ; salida
	ret			;5445
conos_dificultad_2:		; 15 y 9 pasos, 50 lineas
	ld a,00fh		;5446
	ld (04b66h),a		;5448   ; cambia la instruccion de 0x4B65
	ld a,009h		;544b
	ld (04b6eh),a		;544d   ; cambia la instruccion de 0x4B6D
	ld hl,00032h		;5450
	ld (0540bh),hl		;5453   ; cambia la instruccion de 0x540A
	ld (05432h),hl		;5456   ; cambia la instruccion de 0x5431
	ld de,00062h		;5459
	ld bc,0004ah		;545c
	jp reparte_conos		;545f
conos_dificultad_3:		; 13 y 8 pasos, 42 lineas
	ld a,00dh		;5462
	ld (04b66h),a		;5464   ; cambia la instruccion de 0x4B65
	ld a,008h		;5467
	ld (04b6eh),a		;5469   ; cambia la instruccion de 0x4B6D
	ld hl,0002ah		;546c
	ld (0540bh),hl		;546f   ; cambia la instruccion de 0x540A
	ld (05432h),hl		;5472   ; cambia la instruccion de 0x5431
	ld de,00064h		;5475
	ld bc,00048h		;5478
	jp reparte_conos		;547b
espera_200:
	ld hl,000c8h		;547e
espera_hl:		; HL por 1,3 milisegundos
	ld b,000h		;5481
L_5483:
	nop			;5483
	djnz L_5483		;5484   ; 256 vueltas
	dec hl			;5486
	ld a,h			;5487
	or l			;5488
	jr nz,espera_hl		;5489
	ret			;548b
ensenia_vidas:		; El numero de vidas y una flecha, cinco veces
	xor a			;548c
	call apaga_aviso		;548d   ; apaga el dibujo
	ld b,005h		;5490   ; cinco veces
parpadea_vidas:
	push bc			;5492
	ld a,001h		;5493
	ld hl,095ffh		;5495   ; el pitido
	ld d,002h		;5498
	call suena		;549a
	ld a,004h		;549d   ; una flecha
	call enciende_aviso		;549f
	ld hl,00310h		;54a2   ; linea 3, columna 16
	ld (0b8c0h),hl		;54a5   ; posicion
	ld a,001h		;54a8   ; doble
	ld (0b8ffh),a		;54aa   ; letra doble
	ld a,030h		;54ad
	call escribe_letra		;54af   ; un 0 delante
	ld a,(053aeh)		;54b2   ; vidas
	call escribe_byte		;54b5   ; las vidas
	call espera_200		;54b8
	ld a,004h		;54bb   ; fuera la flecha
	call apaga_aviso		;54bd
	ld hl,00310h		;54c0   ; fila 16, columna 3
	ld (0b8c0h),hl		;54c3   ; posicion
	ld a,001h		;54c6
	ld (0b8ffh),a		;54c8   ; letra doble
	ld a,020h		;54cb   ; dos espacios encima
	call escribe_letra		;54cd
	ld a,020h		;54d0
	call escribe_letra		;54d2
	call espera_200		;54d5
	pop bc			;54d8
	djnz parpadea_vidas		;54d9
	ret			;54db
ensenia_intentos:		; El de intentos que quedan, tres veces
	xor a			;54dc
	call apaga_aviso		;54dd   ; apaga el dibujo
	ld b,003h		;54e0   ; tres veces
parpadea_intentos:
	push bc			;54e2
	ld a,001h		;54e3
	ld hl,095ffh		;54e5   ; el pitido
	ld d,002h		;54e8
	call suena		;54ea
	ld hl,00210h		;54ed   ; linea 2, columna 16
	ld (0b8c0h),hl		;54f0   ; posicion
	ld a,001h		;54f3
	ld (0b8ffh),a		;54f5   ; letra doble
	ld a,(053afh)		;54f8   ; los intentos
	cp 00ah		;54fb
	jr nc,con_dos_cifras		;54fd   ; si intentos >= 10
	ld a,030h		;54ff   ; un 0 delante
	call escribe_letra		;5501
con_dos_cifras:
	ld a,(053afh)		;5504   ; intentos
	call escribe_byte		;5507
	call espera_200		;550a
	ld hl,00210h		;550d   ; fila 16, columna 2
	ld (0b8c0h),hl		;5510   ; posicion
	ld a,001h		;5513
	ld (0b8ffh),a		;5515   ; letra doble
	ld a,020h		;5518   ; dos espacios encima
	call escribe_letra		;551a
	ld a,020h		;551d
	call escribe_letra		;551f
	call espera_200		;5522
	pop bc			;5525
	djnz parpadea_intentos		;5526
	ret			;5528

; ----------------------------------------------------------------------
; DATOS lo_que_hace_falta: Aciertos y cuadros por tramo
;   0x5529..0x552b  (2 bytes)
DATA_lo_que_hace_falta:
	defb 00fh,003h	; 5529

; ======================================================================
; CODIGO 0x552b..0x5783  (600 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PRUEBA 3: PASE LARGO =====
; Un companiero hace una carrera por un camino que se ensenia antes. Hay que dejar el balon donde acaba: se apunta con izquierda y
; derecha y la fuerza se carga con el boton.
; ----------------------------------------------------------------------
pase_largo:
	call arranque_maquina		;552b
	di			;552e
	call arranque_maquina		;552f
	call ajustes_pase		;5532   ; cuantos hacen falta
	call arranque_maquina		;5535
otra_tanda_de_pases:
	ld a,006h		;5538   ; seis intentos
	ld (053afh),a		;553a   ; intentos
	call azar		;553d   ; por cual de los ocho caminos se empieza
	and 007h		;5540
	ld (053b0h),a		;5542   ; una de las ocho jugadas
	xor a			;5545
	ld (05feeh),a		;5546   ; ningun acierto
	call prepara_campo_grande		;5549   ; el campo
	call ensenia_vidas		;554c   ; las vidas
otro_pase:
	call prepara_campo_grande		;554f   ; el campo desde el principio
	ld hl,05d17h		;5552   ; mandos companero
	ld (05d1ah),hl		;5555   ; lo que calcule pasos_hacia va a los mandos del companiero
	ld a,007h		;5558   ; parado
	ld (0b4d0h),a		;555a   ; dibujo jugador
	ld a,000h		;555d   ; el balon en su sitio
	ld (04c8eh),a		;555f   ; la pierde
	ld a,0ffh		;5562
	ld (052a8h),a		;5564   ; estado balon
	xor a			;5567
	ld (058d5h),a		;5568   ; sin bote
	ld hl,00005h		;556b   ; la flecha, cerca
	ld (05ec3h),hl		;556e   ; alcance flecha
	call elige_camino		;5571   ; el camino que toca
	xor a			;5574   ; la fase 0: correr
	ld (05f3ch),a		;5575   ; fase
	ld (05dd1h),a		;5578   ; pasos tramo
	ld (05d19h),a		;557b   ; alto
	call ensenia_camino		;557e   ; lo ensenia
	call ensenia_intentos		;5581   ; los intentos
	call suena_silbato		;5584   ; el silbato
	ld a,002h		;5587   ; el reloj de arena
	call enciende_aviso		;5589
se_mueve_o_apunta:
	call anda_libre		;558c   ; se puede andar hasta que se aprieta el boton
	call no_sale_de_su_zona		;558f   ; sin salirse de su zona
	ld hl,(052a9h)		;5592   ; la linea de la camara
	ld (0c9d2h),hl		;5595   ; p1
	ld hl,(052abh)		;5598   ; y la columna
	ld (0c9d4h),hl		;559b   ; p2
	call monta_campo		;559e   ; el campo
	call anda_el_camino		;55a1   ; un paso del companiero
	call pone_flecha		;55a4   ; el balon, en los pies del que pasa
	call pinta_escena		;55a7   ; pinta todo
	call vuelca_campo		;55aa   ; a la pantalla
	call escribe_lo_que_queda		;55ad   ; cuanto le queda al companiero
	call pausa_de_prueba		;55b0
	ld a,(0506dh)		;55b3   ; el boton: a apuntar
	bit 4,a		;55b6   ; el boton
	jp nz,a_apuntar		;55b8   ; si el bit 4 de mandos es 1
	ld a,(05f3ch)		;55bb   ; o ha llegado al final
	and a			;55be
	jr nz,a_apuntar		;55bf   ; ya esta quieto: se acabo andar
	jp se_mueve_o_apunta		;55c1
a_apuntar:
	ld a,001h		;55c4   ; el dibujo del angulo
	call enciende_aviso		;55c6
	call escribe_angulo		;55c9   ; los grados
suelta_el_boton:
	ld hl,(0412eh)		;55cc   ; que suelte el boton
	call lee_mandos		;55cf
	bit 4,e		;55d2
	jp nz,suelta_el_boton		;55d4
	ld hl,00000h		;55d7   ; parado
	ld (0506dh),hl		;55da   ; mandos
	ld hl,00005h		;55dd
	ld (05ec3h),hl		;55e0   ; alcance flecha
	xor a			;55e3
	ld (05d17h),a		;55e4   ; mandos companero
apunta:
	ld hl,(04582h)		;55e7   ; el angulo se guarda para ver si cambia
	ld (04584h),hl		;55ea   ; angulo antes
	call gira_la_flecha		;55ed   ; izquierda y derecha lo giran
	ld hl,(052a9h)		;55f0   ; camara y
	ld (0c9d2h),hl		;55f3   ; p1
	ld hl,(052abh)		;55f6   ; camara x
	ld (0c9d4h),hl		;55f9   ; p2
	call monta_campo		;55fc
	call pone_flecha		;55ff   ; la flecha en su sitio
	call pinta_escena_apuntando		;5602
	call vuelca_campo		;5605
	call escribe_angulo		;5608   ; los grados
	ld hl,(04582h)		;560b   ; si ha cambiado, suena
	ld de,(04584h)		;560e   ; angulo antes
	and a			;5612
	sbc hl,de		;5613
	call nz,suena_apuntar		;5615   ; ha cambiado: suena
	call pausa_de_prueba		;5618
	ld a,(0590ch)		;561b   ; el boton
	bit 4,a		;561e
	jp nz,carga_la_fuerza		;5620   ; si el bit 4 de mandos apuntando es 1
	jp apunta		;5623
carga_la_fuerza:
	xor a			;5626   ; apaga el dibujo
	call apaga_aviso		;5627
	xor a			;562a   ; la fuerza, a cero
	ld (05ec7h),a		;562b   ; fuerza
sube_la_fuerza:		; De 0 a 32, y otra vez
	ld a,(05ec7h)		;562e   ; una mas
	inc a			;5631
	cp 021h		;5632   ; 32 es lo mas
	jr c,L_5637		;5634   ; si fuerza + 1 < 33
	xor a			;5636   ; y vuelta a empezar
L_5637:
	ld (05ec7h),a		;5637   ; fuerza
	ld c,a			;563a   ; el tono baja cuanto mas fuerte
	ld a,050h		;563b   ; mas agudo cuanto mas fuerte
	sub c			;563d
	ld (095fdh),a		;563e
	call escribe_fuerza		;5641   ; la barra
	ld a,000h		;5644
	ld hl,095fch		;5646
	ld d,007h		;5649
	call suena		;564b
	ld a,(04912h)		;564e   ; un poco mas despacio
	and a			;5651   ; a 0, treinta
	ld hl,0001eh		;5652
	jr z,espera_y_mira		;5655
	ld hl,00019h		;5657
espera_y_mira:
	call espera_hl		;565a
	call gira_la_flecha		;565d   ; lee los mandos
	ld a,(0590ch)		;5660   ; mandos apuntando
	bit 4,a		;5663   ; mientras lo apriete, sigue subiendo
	jr z,sale_el_balon		;5665   ; si el bit 4 de mandos apuntando es 0
	jr sube_la_fuerza		;5667
sale_el_balon:
	xor a			;5669   ; todavia no llega
	ld (05ec9h),a		;566a   ; llega
	xor a			;566d
	ld (05d17h),a		;566e   ; el companiero se queda parado
	ld hl,0000fh		;5671
	ld (05ec3h),hl		;5674   ; alcance flecha
	call cae_en_su_sitio		;5677   ; donde cae y si es donde hay que
	ld hl,00005h		;567a
	ld (05ec3h),hl		;567d   ; alcance flecha
	ld a,(05ec7h)		;5680   ; la fuerza son los cuadros que vuela
	ld (0584ch),a		;5683   ; fuerza total
	inc a			;5686   ; y uno mas
	ld b,a			;5687
	srl a		;5688   ; la mitad: la subida
	ld (05850h),a		;568a   ; mitad del vuelo
	xor a			;568d
	ld (0584fh),a		;568e   ; a medio vuelo
cuadro_de_vuelo:
	push bc			;5691
	ld hl,00014h		;5692   ; una pausa por cuadro
	call espera_hl		;5695
	pop bc			;5698
	ld a,000h		;5699   ; un golpe
	ld hl,0968eh		;569b
	ld d,002h		;569e
L_56A0:
	push bc			;56a0
	ld a,(0584ch)		;56a1   ; los que faltan
	dec b			;56a4
	sub b			;56a5
	ld (0584eh),a		;56a6   ; para saber en cual va
	ld hl,(052a9h)		;56a9   ; camara y
	ld (0c9d2h),hl		;56ac   ; p1
	ld hl,(052abh)		;56af   ; camara x
	ld (0c9d4h),hl		;56b2   ; p2
	call monta_campo		;56b5
	call vuela_el_pase		;56b8   ; el balon un cuadro mas alla
	call pinta_escena_en_vuelo		;56bb   ; y todo lo demas
	call vuelca_campo		;56be
	call pausa_de_prueba		;56c1
	pop bc			;56c4   ; el cuadro siguiente
	djnz L_56A0		;56c5
	ld a,(05ec9h)		;56c7   ; ha llegado?
	and a			;56ca
	jp z,pase_malo		;56cb   ; si llega es 0
	call controla_y_tira		;56ce   ; si
	jp pase_siguiente		;56d1
con_el_companero_de_lejos:
	ld hl,(0b50ch)		;56d4   ; companero x
	ld (0b4e2h),hl		;56d7   ; balon x
	ld hl,(0b50ah)		;56da   ; companero y
	ld (0b4e0h),hl		;56dd   ; balon y
	jr L_56EE		;56e0
controla_y_tira:		; El companiero la baja y corre a la porteria
	ld hl,(0b4e2h)		;56e2   ; el companiero, donde el balon
	ld (0b50ch),hl		;56e5   ; companero x
	ld hl,(0b4e0h)		;56e8   ; balon y
	ld (0b50ah),hl		;56eb   ; companero y
L_56EE:
	call suena_golpe		;56ee   ; lo golpea
hacia_la_porteria:
	ld a,001h		;56f1   ; anda hacia arriba
	ld (05d17h),a		;56f3   ; mandos companero
	ld de,00132h		;56f6   ; a que altura esta
	and a			;56f9
	sbc hl,de		;56fa
	jp c,corre_el_campo		;56fc   ; muy arriba ya
	ld hl,0590ch		;56ff   ; lo que se calcule, a los mandos de apuntar: no importa
	ld (05d1ah),hl		;5702   ; mandos que pone
	ld a,005h		;5705   ; cinco pasos hasta alli
	ld (05d16h),a		;5707   ; pasos que quedan
	ld ix,0b55ch		;570a   ; adonde
	ld iy,0b4deh		;570e   ; desde donde
	call pasos_hacia		;5712
	ld b,005h		;5715   ; cinco cuadros
L_5717:
	push bc			;5717
	ld hl,(052a9h)		;5718   ; camara y
	ld (0c9d2h),hl		;571b   ; p1
	ld hl,(052abh)		;571e   ; camara x
	ld (0c9d4h),hl		;5721   ; p2
	call monta_campo		;5724
	call balon_al_pie		;5727
	call pinta_escena_en_vuelo		;572a
	call vuelca_campo		;572d
	call pausa_de_prueba		;5730
	pop bc			;5733
	djnz L_5717		;5734
acerca_la_porteria:
	ld hl,(0b4e0h)		;5736   ; balon y
	ld bc,00090h		;5739   ; linea 144
	and a			;573c
	sbc hl,bc		;573d
	jr c,corre_el_campo		;573f   ; si balon y < 144
	ld (0b4e0h),bc		;5741   ; no pasa de ahi
	push af			;5745
	ld a,021h		;5746   ; la raya, roja
	call pinta_raya		;5748
	pop af			;574b
corre_el_campo:
	ld de,00010h		;574c   ; 16 lineas de una vez
	ld b,001h		;574f
	call baja_el_campo		;5751   ; un cuadro
	ld de,00020h		;5754   ; y 32 en otros cuatro
	ld b,004h		;5757
	call baja_el_campo		;5759
	call vuelca_campo		;575c   ; a la pantalla
	call tira_el_companero		;575f   ; y tira a puerta
	ld a,(05feeh)		;5762   ; un acierto mas
	inc a			;5765
	ld (05feeh),a		;5766   ; aciertos
	call escribe_aciertos		;5769
	ld hl,002bch		;576c
	call espera_hl		;576f
	ret			;5772
pinta_raya:
	push bc			;5773   ; la VRAM
	push hl			;5774
	ld hl,02268h		;5775
	ld b,020h		;5778   ; 32 bytes
L_577A:
	call byte_a_vram		;577a   ; el color a cada linea
	inc hl			;577d
	djnz L_577A		;577e   ; los cuatro caracteres
	pop hl			;5780
	pop bc			;5781
	ret			;5782

; ----------------------------------------------------------------------
; DATOS sin_llamar_fallo: Poner la fase 1 y acabar como un pase malo. No llega
;   nadie
;   0x5783..0x5787  (4 bytes)
DATA_sin_llamar_fallo:
	defb 03eh,001h,018h,001h	; 5783

; ======================================================================
; CODIGO 0x5787..0x584c  (197 bytes)
; ======================================================================


pase_malo:
	xor a			;5787
	ld (05f3ch),a		;5788   ; fase
	call ensenia_el_fallo		;578b
pase_siguiente:
	ld a,(053afh)		;578e   ; los intentos
	dec a			;5791
	ld (053afh),a		;5792   ; intentos
	jp nz,otro_pase		;5795   ; si intentos - 1 no es 0
fin_de_los_pases:
	ld a,(05529h)		;5798   ; hacen falta
	ld c,a			;579b   ; los que hacen falta
	ld a,(05feeh)		;579c   ; aciertos
	cp c			;579f
	jp nc,pases_superados		;57a0   ; llega
	ld a,(053aeh)		;57a3   ; una vida menos
	dec a			;57a6
	ld (053aeh),a		;57a7   ; vidas
	jp nz,otra_tanda_de_pases		;57aa   ; otros seis
	jp prueba_acabada		;57ad
pases_superados:
	call suena_superada		;57b0   ; el rugido
	jp prueba_acabada		;57b3
ensenia_el_fallo:		; Ocho veces, donde tenia que haber caido
	xor a			;57b6   ; el companiero, quieto
	ld (05d17h),a		;57b7   ; mandos companero
	ld b,008h		;57ba   ; ocho veces
parpadeo_del_fallo:
	push bc			;57bc
	ld hl,(052a9h)		;57bd   ; camara y
	ld (0c9d2h),hl		;57c0   ; p1
	ld hl,(052abh)		;57c3   ; camara x
	ld (0c9d4h),hl		;57c6   ; p2
	call monta_campo		;57c9
	call pinta_escena_en_vuelo		;57cc   ; sin la marca
	call vuelca_campo		;57cf
	ld hl,(052a9h)		;57d2   ; camara y
	ld (0c9d2h),hl		;57d5   ; p1
	ld hl,(052abh)		;57d8   ; camara x
	ld (0c9d4h),hl		;57db   ; p2
	call monta_campo		;57de
	call pinta_marca		;57e1   ; y con ella
	ld a,(05f3ch)		;57e4   ; en la fase 1, el balon donde estaba
	cp 001h		;57e7
	call z,pinta_balon_y_sombra		;57e9   ; si fase es 1
	call pinta_jugador		;57ec   ; el que pasa
	ld a,(05f3ch)		;57ef   ; fase
	and a			;57f2
	call z,pinta_companero		;57f3   ; en la 0, tambien el companiero
	call pinta_porteria		;57f6
	call vuelca_campo		;57f9
	pop bc			;57fc
	djnz parpadeo_del_fallo		;57fd
	ld hl,001f4h		;57ff   ; y medio segundo
	call espera_hl		;5802
	ret			;5805
baja_el_campo:		; B veces DE lineas
	push bc			;5806
	ld hl,(052a9h)		;5807   ; la camara sube
	and a			;580a
	sbc hl,de		;580b
	ld (052a9h),hl		;580d   ; camara y
	ld ix,0b4d0h		;5810   ; dibujo jugador
	ld b,00ah		;5814   ; diez fichas
baja_una_ficha:
	push bc			;5816
	ld l,(ix+002h)		;5817   ; y la suya sube lo mismo
	ld h,(ix+003h)		;581a   ; su linea, el byte alto
	and a			;581d
	sbc hl,de		;581e
	ld (ix+002h),l		;5820   ; su linea
	ld (ix+003h),h		;5823   ; su linea, el byte alto
	ld bc,0000eh		;5826   ; 14 bytes por ficha
	add ix,bc		;5829
	pop bc			;582b
	djnz baja_una_ficha		;582c
	push de			;582e
	ld hl,(052a9h)		;582f   ; camara y
	ld (0c9d2h),hl		;5832   ; p1
	ld hl,(052abh)		;5835   ; camara x
	ld (0c9d4h),hl		;5838   ; p2
	call monta_campo		;583b
	call balon_al_pie		;583e   ; el balon
	call pinta_escena_en_vuelo		;5841
	call vuelca_campo		;5844
	pop de			;5847
	pop bc			;5848
	djnz baja_el_campo		;5849
	ret			;584b

; ----------------------------------------------------------------------
; DATOS estado_del_vuelo: Fuerza, y lo que falta
;   0x584c..0x5851  (5 bytes)
DATA_estado_del_vuelo:
	defb 000h,000h,000h,000h,000h	; 584c

; ======================================================================
; CODIGO 0x5851..0x58b5  (100 bytes)
; ======================================================================


anda_libre:		; Mueve al jugador con los mandos y le deja el angulo de hacia donde mira
	ld hl,(0b4d2h)		;5851   ; jugador y
	ld (05958h),hl		;5854   ; donde estaba, por si se sale
	ld hl,(0b4d4h)		;5857   ; jugador x
	ld (0595ah),hl		;585a   ; x antes
	ld hl,(0412eh)		;585d   ; teclas elegidas
	call lee_mandos		;5860
	ld (0506dh),de		;5863   ; los mandos
	ld hl,(0b4d4h)		;5867   ; jugador x
	ld a,e			;586a
	and 00fh		;586b
	jr z,L_58B4		;586d
de_lado:
	and 00ch		;586f   ; izquierda o derecha
	jr z,de_largo		;5871
	ld bc,0ffffh		;5873   ; un paso a la izquierda
	bit 2,a		;5876
	jr nz,L_587D		;5878
	ld bc,00001h		;587a   ; o a la derecha
L_587D:
	add hl,bc			;587d
	ld (0b4d4h),hl		;587e   ; jugador x
de_largo:
	ld hl,(0b4d2h)		;5881   ; jugador y
	ld a,e			;5884
	and 003h		;5885   ; arriba o abajo
	jr z,angulo_del_paso		;5887
	ld bc,0ffffh		;5889   ; una linea arriba
	bit 0,a		;588c
	jr nz,L_5893		;588e
	ld bc,00001h		;5890   ; o abajo
L_5893:
	add hl,bc			;5893
	ld (0b4d2h),hl		;5894   ; jugador y
angulo_del_paso:
	ld a,(0506dh)		;5897   ; el angulo segun el mando
	and 00fh		;589a
	add a,a			;589c   ; dos bytes por mando
	ld l,a			;589d
	ld h,000h		;589e
	ld de,058b5h		;58a0   ; mandos a angulo
	add hl,de			;58a3
	ld e,(hl)			;58a4
	inc hl			;58a5
	ld d,(hl)			;58a6
	ld (04582h),de		;58a7   ; angulo
	ld a,(058d5h)		;58ab   ; la sombra cambia un cuadro si y otro no
	inc a			;58ae
	and 001h		;58af
	ld (058d5h),a		;58b1   ; bote
L_58B4:
	ret			;58b4

; ----------------------------------------------------------------------
; DATOS mandos_a_angulo: Cada mando, en grados
;   0x58b5..0x58d5  (32 bytes)
DATA_mandos_a_angulo:
	defw 00000h,0005ah,0010eh,00000h,000b4h,00087h,000e1h,000b4h	; 58b5
	defw 00000h,0002dh,0013bh,00000h,00000h,0005ah,0010eh,00000h	; 58c5

; ----------------------------------------------------------------------
; DATOS bote_del_balon
;   0x58d5..0x58d6  (1 bytes)
DATA_bote_del_balon:
	defb 000h	; 58d5

; ======================================================================
; CODIGO 0x58d6..0x590c  (54 bytes)
; ======================================================================


gira_la_flecha:		; De 5 en 5 grados
	ld hl,(0412eh)		;58d6   ; teclas elegidas
	call lee_mandos		;58d9   ; los mandos
	ld (0590ch),de		;58dc   ; mandos apuntando
	ld hl,(04582h)		;58e0   ; el angulo
	ld a,e			;58e3
	and 00ch		;58e4   ; izquierda o derecha
	jr z,L_590B		;58e6
	ld bc,00005h		;58e8   ; de cinco en cinco
	bit 2,a		;58eb   ; a la izquierda, cinco mas
	jr z,gira_al_otro_lado		;58ed
	add hl,bc			;58ef
	ld e,l			;58f0
	ld d,h			;58f1
	ld bc,00168h		;58f2   ; 360
	sbc hl,bc		;58f5
	jr c,guarda_angulo		;58f7
pasa_de_360:
	ld de,00000h		;58f9
	jr guarda_angulo		;58fc
gira_al_otro_lado:
	sbc hl,bc		;58fe   ; a la derecha, cinco menos
	ld e,l			;5900
	ld d,h			;5901
	jr nc,guarda_angulo		;5902
pasa_de_0:
	ld de,00163h		;5904   ; de 0 pasa a 355
guarda_angulo:
	ld (04582h),de		;5907   ; angulo
L_590B:
	ret			;590b

; ----------------------------------------------------------------------
; DATOS mandos_al_apuntar
;   0x590c..0x590e  (2 bytes)
DATA_mandos_al_apuntar:
	defb 000h,000h	; 590c

; ======================================================================
; CODIGO 0x590e..0x5958  (74 bytes)
; ======================================================================


no_sale_de_su_zona:
	ld ix,0b4d0h		;590e   ; dibujo jugador
no_sale_ix:		; Si se sale, vuelve adonde estaba
	ld l,(ix+002h)		;5912   ; su linea
	ld h,(ix+003h)		;5915   ; su linea, el byte alto
	and a			;5918
	ld bc,0012dh		;5919   ; de la 301...
	sbc hl,bc		;591c
	jr c,lo_devuelve		;591e
	ld de,0007ah		;5920   ; ...a la 422
	sbc hl,de		;5923
	jr nc,lo_devuelve		;5925
	ld l,(ix+004h)		;5927   ; su columna
	ld h,(ix+005h)		;592a   ; su columna, el byte alto
	ld bc,00007h		;592d   ; de la 7...
	and a			;5930
	sbc hl,bc		;5931
	jr c,lo_devuelve		;5933
	ld bc,00040h		;5935   ; ...a la 70
	sbc hl,bc		;5938
	jr nc,lo_devuelve		;593a
	ld b,000h		;593c   ; dentro
	ld a,001h		;593e
	and a			;5940
	ret			;5941
lo_devuelve:
	ld hl,(05958h)		;5942   ; y antes
	ld (ix+002h),l		;5945   ; su linea
	ld (ix+003h),h		;5948   ; su linea, el byte alto
	ld hl,(0595ah)		;594b   ; x antes
	ld (ix+004h),l		;594e   ; su columna
	ld (ix+005h),h		;5951   ; su columna, el byte alto
	ld b,001h		;5954
	xor a			;5956
	ret			;5957

; ----------------------------------------------------------------------
; DATOS sitio_de_antes
;   0x5958..0x595c  (4 bytes)
DATA_sitio_de_antes:
	defw 00000h,00000h	; 5958

; ======================================================================
; CODIGO 0x595c..0x5a5d  (257 bytes)
; ======================================================================


escribe_angulo:
	ld a,001h		;595c   ; letra doble
	ld (0b8ffh),a		;595e   ; letra doble
	ld hl,00110h		;5961   ; linea 16, columna 1
	ld (0b8c0h),hl		;5964   ; posicion
	ld hl,(04582h)		;5967   ; el angulo
	push hl			;596a
	ld de,00064h		;596b   ; con menos de tres cifras, un espacio
	sbc hl,de		;596e
	jr nc,L_5986		;5970   ; si angulo >= 100
	ld a,020h		;5972
	call escribe_letra		;5974
	pop hl			;5977
	push hl			;5978
	and a			;5979
	ld de,0000ah		;597a   ; y con una, dos
	sbc hl,de		;597d
	jr nc,L_5986		;597f
	ld a,020h		;5981
	call escribe_letra		;5983
L_5986:
	pop hl			;5986
	call 0bf58h		;5987   ; el numero
	xor a			;598a
	ld (0b8ffh),a		;598b   ; letra doble
	ret			;598e
escribe_fuerza:		; El numero y la barra de la derecha
	ld a,001h		;598f   ; letra doble
	ld (0b8ffh),a		;5991   ; letra doble
	ld hl,01a08h		;5994   ; linea 8, columna 26
	ld (0b8c0h),hl		;5997   ; posicion
	ld a,(05ec7h)		;599a   ; fuerza
	push af			;599d
	and a			;599e
	sub 00ah		;599f
	jr nc,L_59A8		;59a1   ; una cifra: un espacio delante
	ld a,020h		;59a3
	call escribe_letra		;59a5
L_59A8:
	pop af			;59a8
	call escribe_byte		;59a9   ; el numero
	xor a			;59ac
	ld (0b8ffh),a		;59ad   ; letra doble
	ld ix,pinta_marca		;59b0   ; el principio de la barra
	ld a,(05ec7h)		;59b4   ; fuerza
	ld c,a			;59b7
	ld b,010h		;59b8   ; dieciseis trozos
trozo_de_barra:
	push bc			;59ba
	ld a,b			;59bb   ; cuantos van llenos
	dec a			;59bc
	ld d,000h		;59bd
	ld e,000h		;59bf
	add a,a			;59c1
	cp c			;59c2
	jr nc,pinta_trozo_de_barra		;59c3
	ld e,01fh		;59c5   ; encendido por un lado...
	ld d,0f8h		;59c7   ; ...y por el otro
pinta_trozo_de_barra:
	call sitio_en_la_barra		;59c9   ; su sitio
	ld a,e			;59cc
	call byte_a_vram		;59cd   ; la columna izquierda
	push bc			;59d0
	ld bc,00008h		;59d1   ; ocho bytes mas alla
	add hl,bc			;59d4
	pop bc			;59d5
	ld a,d			;59d6
	call byte_a_vram		;59d7   ; y la derecha
	ld bc,00004h		;59da   ; el trozo siguiente
	add ix,bc		;59dd
	pop bc			;59df
	djnz trozo_de_barra		;59e0
	ret			;59e2
sitio_en_la_barra:
	push af			;59e3
	push bc			;59e4
	push ix		;59e5   ; IX lleva la cuenta: menos 0x5A03 y entre dos
	pop hl			;59e7
	ld bc,l5a03h		;59e8
	and a			;59eb
	sbc hl,bc		;59ec
	srl h		;59ee
	rr l		;59f0
	ld h,l			;59f2   ; de ahi salen la fila y la linea
	srl h		;59f3
	srl h		;59f5
	srl h		;59f7
	ld a,l			;59f9
	and 007h		;59fa
	ld l,a			;59fc
	ld bc,000d0h		;59fd   ; 0x00D0: columna 26
	add hl,bc			;5a00
	pop bc			;5a01
	pop af			;5a02
L_5A03:
	ret			;5a03
pinta_escena:
	call pinta_balon_y_sombra		;5a04   ; el balon
	call pinta_jugador		;5a07   ; el que pasa
	call pinta_porteria		;5a0a   ; la porteria
	call pinta_companero		;5a0d   ; el companiero
	ret			;5a10
pinta_escena_apuntando:
	call pinta_balon_y_sombra		;5a11   ; el balon
	call pinta_flecha		;5a14   ; la flecha
	ld ix,0b4d0h		;5a17   ; el que pasa, mirando hacia donde apunta
	ld a,(04586h)		;5a1b   ; la pose que dio el angulo
	ld c,a			;5a1e
	ld e,001h		;5a1f
	call pinta_quieto		;5a21
	call pinta_porteria		;5a24   ; la porteria
	call pinta_companero		;5a27
	ret			;5a2a
pinta_escena_en_vuelo:
	call pinta_marca		;5a2b   ; la marca
	call pinta_balon_y_sombra		;5a2e   ; el balon
	call pinta_jugador		;5a31   ; el que pasa
	call pinta_companero		;5a34   ; el companiero
	call pinta_porteria		;5a37   ; y la porteria encima
	ret			;5a3a
pinta_marca:		; Donde hay que dejarla
	ld b,001h		;5a3b   ; una
	ld ix,0b524h		;5a3d
	ld (ix+001h),0c0h		;5a41   ; a la vista
	ld (ix+000h),015h		;5a45   ; el dibujo 21
	jp pinta_fichas_ix		;5a49
pinta_flecha:
	ld b,001h		;5a4c
	ld ix,0b516h		;5a4e
	ld (ix+001h),0c0h		;5a52   ; sus marcas
	ld (ix+000h),010h		;5a56   ; el dibujo 16
	jp pinta_fichas_ix		;5a5a

; ----------------------------------------------------------------------
; DATOS sin_llamar_marca: Pintar el sitio donde cae. No lo llama nadie
;   0x5a5d..0x5a6e  (17 bytes)
DATA_sin_llamar_marca:
	defb 006h,001h,0ddh,021h,0fah,0b4h,0ddh,036h,001h,0c0h,0ddh,036h,000h,013h,0c3h,05ch	; 5a5d  ...!...6...6...\
	defb 051h	; 5a6d

; ======================================================================
; CODIGO 0x5a6e..0x5be3  (373 bytes)
; ======================================================================


pinta_balon_y_sombra:
	ld b,001h		;5a6e
	ld ix,0b4ech		;5a70
	ld (ix+001h),0c0h		;5a74   ; a la vista
	ld (ix+000h),013h		;5a78   ; la sombra, dibujo 19
	call pinta_fichas_ix		;5a7c
	ld b,001h		;5a7f
	ld ix,0b4deh		;5a81   ; dibujo balon
	ld (ix+001h),0c0h		;5a85   ; a la vista
	ld a,(058d5h)		;5a89   ; el balon, 17 o 18
	add a,011h		;5a8c
	ld (ix+000h),a		;5a8e   ; su dibujo
	jp pinta_fichas_ix		;5a91
pinta_companero:
	ld ix,0b508h		;5a94   ; sus mandos dicen el dibujo
	ld a,(05d17h)		;5a98   ; mandos companero
	jp pinta_uno_que_anda		;5a9b
pinta_porteria:
	ld b,001h		;5a9e
	ld ix,0b532h		;5aa0
	ld (ix+001h),0c0h		;5aa4   ; el portero, dibujo 15
	ld (ix+000h),00fh		;5aa8   ; su dibujo
	call pinta_fichas_ix		;5aac
	ld b,001h		;5aaf
	ld ix,0b540h		;5ab1
	ld (ix+001h),0c0h		;5ab5   ; y la porteria, dibujo 20
	ld (ix+000h),014h		;5ab9   ; su dibujo
	jp pinta_fichas_ix		;5abd
pone_flecha:
	call portero_sigue		;5ac0   ; el portero, a lo suyo
	call angulo_a_vector		;5ac3   ; hacia donde apunta
	call balon_en_su_mano		;5ac6   ; el balon en los pies
	ld bc,0000fh		;5ac9   ; la flecha va a 15
	call vector_por		;5acc
	sra h		;5acf   ; de lado son la mitad: los pasos son de dos puntos
	rr l		;5ad1
	ld bc,(0b4d4h)		;5ad3   ; jugador x
	add hl,bc			;5ad7
	dec hl			;5ad8
	ld (0b51ah),hl		;5ad9   ; su columna
	ld hl,(0b4d2h)		;5adc   ; jugador y
	and a			;5adf
	sbc hl,de		;5ae0
	ld (0b518h),hl		;5ae2   ; y su linea
	ret			;5ae5
balon_en_su_mano:
	ld bc,(05ec3h)		;5ae6   ; a que distancia
	call vector_por		;5aea
	sra h		;5aed   ; la mitad
	rr l		;5aef
	ld bc,(0b4d4h)		;5af1   ; jugador x
	add hl,bc			;5af5
	dec hl			;5af6
	ld (0b4e2h),hl		;5af7   ; la columna del balon
	ld bc,(05ec5h)		;5afa   ; mas lo alto que vaya
	add hl,bc			;5afe
	ld (0b4f0h),hl		;5aff   ; la columna de la sombra
	ld hl,(0b4d2h)		;5b02   ; la linea del jugador
	and a			;5b05
	sbc hl,de		;5b06
	ld (0b4e0h),hl		;5b08   ; la del balon
	ld (0b4eeh),hl		;5b0b   ; y la de la sombra
	ret			;5b0e
vector_por:		; El angulo por BC: HL de lado y DE de largo
	push bc			;5b0f
	ld hl,(04589h)		;5b10   ; el seno
	call multiplica		;5b13   ; por la distancia
	ld l,h			;5b16   ; y entre 256
	ld h,000h		;5b17
	ld a,(0458ch)		;5b19   ; su signo
	and a			;5b1c
	jr z,y_de_lado_tambien		;5b1d   ; si signo de largo es 0
	ld c,l			;5b1f
	ld b,h			;5b20
	ld hl,00000h		;5b21   ; cambiado
	sbc hl,bc		;5b24
y_de_lado_tambien:
	ex de,hl			;5b26
	pop bc			;5b27
	ld hl,(04587h)		;5b28   ; el coseno
	call multiplica		;5b2b
	ld l,h			;5b2e
	ld h,000h		;5b2f
	ld a,(0458bh)		;5b31   ; su signo
	and a			;5b34
	jr z,fin_vector		;5b35   ; si signo de lado es 0
	ld c,l			;5b37
	ld b,h			;5b38
	ld hl,00000h		;5b39   ; cambiado
	sbc hl,bc		;5b3c
fin_vector:
	ret			;5b3e
vuela_el_pase:
	call portero_sigue		;5b3f
	ld a,(0584ch)		;5b42   ; lo que va a volar
	ld b,a			;5b45
	ld a,(0584eh)		;5b46   ; lo que falta
	ld c,a			;5b49
	ld ix,0b744h		;5b4a   ; la altura de cada cuadro
	ld e,b			;5b4e
	srl e		;5b4f   ; la mitad
	cp e			;5b51
	jr c,L_5B59		;5b52
la_mitad_del_vuelo:
	ld a,b			;5b54   ; en la segunda mitad, al reves
	sub c			;5b55
	ld (05be3h),a		;5b56   ; vuelo que va
L_5B59:
	sla a		;5b59   ; dos bytes por cuadro
	ld e,a			;5b5b
	ld d,000h		;5b5c
	add ix,de		;5b5e
	ld l,(ix+000h)		;5b60   ; la altura
	ld h,000h		;5b63
	ld (05ec5h),hl		;5b65   ; altura
	ld a,(ix+001h)		;5b68   ; y si es el balon grande
	ld (058d5h),a		;5b6b   ; bote
	ld a,c			;5b6e
	cp b			;5b6f
	jr nz,avanza_dos		;5b70
	ld a,(05ec7h)		;5b72   ; el ultimo cuadro: el sitio exacto
	add a,a			;5b75
	ld l,a			;5b76
	ld h,000h		;5b77
	ld bc,00005h		;5b79
	add hl,bc			;5b7c
	ld (05ec3h),hl		;5b7d   ; alcance flecha
	jr sombra_y_companero		;5b80
avanza_dos:
	ld hl,(05ec3h)		;5b82   ; dos mas alla en cada cuadro
	ld bc,00002h		;5b85
	add hl,bc			;5b88
	ld (05ec3h),hl		;5b89   ; alcance flecha
sombra_y_companero:
	call balon_en_su_mano		;5b8c
	ld a,(05ec9h)		;5b8f   ; llega adonde hay que ir?
	and a			;5b92
	jr z,sigue_el_camino		;5b93   ; si llega es 0
	ld a,(05850h)		;5b95   ; desde la mitad, el companiero va hacia el balon
	ld b,a			;5b98
	ld a,(0584eh)		;5b99   ; falta por volar
	cp b			;5b9c
	jr c,sigue_el_camino		;5b9d   ; si falta por volar < mitad del vuelo
	ld a,001h		;5b9f
	ld (0584fh),a		;5ba1   ; a medio vuelo
	ld (05d19h),a		;5ba4   ; alto
	call acerca_al_companero		;5ba7
	ld a,(0584ch)		;5baa   ; los cuadros
	ld b,a			;5bad
	ld a,(0584eh)		;5bae   ; falta por volar
	cp b			;5bb1
	jr z,ya_ha_llegado		;5bb2   ; si falta por volar es fuerza total
L_5BB4:
	ld hl,(0b50ah)		;5bb4   ; su linea
	ld bc,(05ecah)		;5bb7   ; paso y
	add hl,bc			;5bbb
	ld (0b50ah),hl		;5bbc   ; companero y
	ld hl,(0b50ch)		;5bbf   ; y su columna
	ld bc,(05ecch)		;5bc2   ; paso x
	add hl,bc			;5bc6
	ld (0b50ch),hl		;5bc7   ; companero x
	ret			;5bca
ya_ha_llegado:
	ld hl,(0b4fch)		;5bcb   ; donde cae
	ld (0b50ah),hl		;5bce   ; companero y
	ld hl,(0b4feh)		;5bd1   ; caida x
	ld (0b50ch),hl		;5bd4   ; companero x
	ret			;5bd7
sigue_el_camino:
	ld a,(05f3ch)		;5bd8   ; mientras tanto, sigue su camino
	cp 002h		;5bdb
	jr z,L_5BB4		;5bdd   ; si fase es 2
	call anda_el_camino		;5bdf
	ret			;5be2

; ----------------------------------------------------------------------
; DATOS cuadro_de_vuelo_que_va
;   0x5be3..0x5be4  (1 bytes)
DATA_cuadro_de_vuelo_que_va:
	defb 000h	; 5be3

; ======================================================================
; CODIGO 0x5be4..0x5c50  (108 bytes)
; ======================================================================


balon_al_pie:
	call portero_sigue		;5be4
	ld hl,(0b4e0h)		;5be7   ; el balon con el
	ld bc,(05ecah)		;5bea   ; paso y
	add hl,bc			;5bee
	ld (0b4e0h),hl		;5bef   ; balon y
	ld hl,(0b4e2h)		;5bf2   ; balon x
	ld bc,(05ecch)		;5bf5   ; paso x
	add hl,bc			;5bf9
	ld (0b4e2h),hl		;5bfa   ; balon x
	ret			;5bfd
cae_en_su_sitio:
	call donde_cae		;5bfe
	jp cae_en_la_marca		;5c01
donde_cae:		; La fuerza por dos mas cinco, en la direccion de la flecha
	call angulo_a_vector		;5c04
	ld a,(05ec7h)		;5c07   ; la fuerza por dos
	add a,a			;5c0a
	ld l,a			;5c0b
	ld h,000h		;5c0c
	ld bc,00005h		;5c0e   ; mas cinco
	add hl,bc			;5c11
	ld c,l			;5c12
	ld b,h			;5c13
	call vector_por		;5c14   ; en esa direccion
	sra h		;5c17   ; la mitad de lado
	rr l		;5c19
	ld bc,(0b4d4h)		;5c1b   ; desde el que pasa
	add hl,bc			;5c1f
	dec hl			;5c20
	ld (0b4feh),hl		;5c21   ; caida x
	ld hl,(0b4d2h)		;5c24   ; y de largo
	and a			;5c27
	sbc hl,de		;5c28
	ld (0b4fch),hl		;5c2a   ; caida y
	ret			;5c2d
cae_en_el_que_juega:
	ld iy,0b508h		;5c2e   ; el delantero
	jr mide_la_caida		;5c32
cae_en_la_marca:
	ld iy,0b524h		;5c34   ; la marca
mide_la_caida:		; A menos de 8, vale
	ld ix,0b4fah		;5c38   ; donde cae
	call distancia_entre_fichas		;5c3c
	ld (05c50h),hl		;5c3f   ; lo que los separa
	xor a			;5c42
	ld bc,00008h		;5c43   ; ocho
	sbc hl,bc		;5c46
	jr nc,L_5C4C		;5c48
	ld a,001h		;5c4a   ; llega
L_5C4C:
	ld (05ec9h),a		;5c4c   ; llega
	ret			;5c4f

; ----------------------------------------------------------------------
; DATOS distancia_a_la_marca
;   0x5c50..0x5c52  (2 bytes)
DATA_distancia_a_la_marca:
	defw 00000h	; 5c50

; ======================================================================
; CODIGO 0x5c52..0x5d12  (192 bytes)
; ======================================================================


acerca_al_companero:
	ld a,(0584eh)		;5c52   ; los cuadros que quedan
	ld c,a			;5c55
	ld a,(0584ch)		;5c56   ; fuerza total
	sub c			;5c59
	ld (05d16h),a		;5c5a   ; pasos que quedan
	ld ix,0b4fah		;5c5d
	ld iy,0b508h		;5c61
	jp pasos_hacia		;5c65
pasos_hacia:		; De IY a IX en pasos_que_quedan pasos: lo que hay que andar cada vez, y hacia donde mira
	ld l,(ix+002h)		;5c68   ; adonde
	ld h,(ix+003h)		;5c6b   ; su linea, el byte alto
	ld e,(iy+002h)		;5c6e   ; desde donde
	ld d,(iy+003h)		;5c71
	ld c,l			;5c74
	ld b,h			;5c75
	push ix		;5c76
	ld ix,(05d1ah)		;5c78   ; los mandos que salgan
	ld (ix+000h),000h		;5c7c   ; a cero
	ld (ix+001h),000h		;5c80   ; y el byte de al lado
	sbc hl,de		;5c84   ; lo que hay de largo
	ld (05d12h),hl		;5c86   ; dif y
	jr z,L_5CAE		;5c89
	jr nc,hacia_abajo		;5c8b
hacia_arriba:
	set 0,(ix+000h)		;5c8d   ; arriba
	ex de,hl			;5c91
	sbc hl,bc		;5c92
	ld a,(05d16h)		;5c94   ; entre los pasos que quedan
	ld c,a			;5c97
	ld b,000h		;5c98
	call divide		;5c9a
	ld c,l			;5c9d
	ld b,h			;5c9e
	ld hl,00000h		;5c9f   ; y cambia el signo
	and a			;5ca2
	sbc hl,bc		;5ca3
	ld (05ecah),hl		;5ca5   ; paso y
	jr y_de_lado		;5ca8
hacia_abajo:
	set 1,(ix+000h)		;5caa   ; abajo
L_5CAE:
	ld a,(05d16h)		;5cae   ; pasos que quedan
	ld c,a			;5cb1
	ld b,000h		;5cb2
	call divide		;5cb4
	ld (05ecah),hl		;5cb7   ; paso y
y_de_lado:
	pop ix		;5cba
	ld l,(ix+004h)		;5cbc   ; y de lado
	ld h,(ix+005h)		;5cbf   ; su columna, el byte alto
	ld e,(iy+004h)		;5cc2
	ld d,(iy+005h)		;5cc5
	ld c,l			;5cc8
	ld b,h			;5cc9
	sbc hl,de		;5cca
	ld (05d14h),hl		;5ccc   ; dif x
	ld ix,(05d1ah)		;5ccf   ; mandos que pone
	jr z,L_5CF8		;5cd3
	jr nc,a_la_derecha		;5cd5
a_la_izquierda:
	set 2,(ix+000h)		;5cd7   ; izquierda
	ex de,hl			;5cdb
	sbc hl,bc		;5cdc
	ld a,(05d16h)		;5cde   ; pasos que quedan
	ld c,a			;5ce1
	ld b,000h		;5ce2
	call divide		;5ce4
	ld c,l			;5ce7
	ld b,h			;5ce8
	ld hl,00000h		;5ce9   ; y cambia el signo
	and a			;5cec
	sbc hl,bc		;5ced
	ld (05ecch),hl		;5cef   ; paso x
	jr si_no_anda		;5cf2
a_la_derecha:
	set 3,(ix+000h)		;5cf4   ; derecha
L_5CF8:
	ld a,(05d16h)		;5cf8   ; pasos que quedan
	ld c,a			;5cfb
	ld b,000h		;5cfc
	call divide		;5cfe
	ld (05ecch),hl		;5d01   ; paso x
si_no_anda:
	ld a,l			;5d04   ; si no se mueve nada
	or h			;5d05
	ret nz			;5d06
	ld hl,(05ecah)		;5d07   ; paso y
	ld a,l			;5d0a
	or h			;5d0b
	ret nz			;5d0c
	ld (ix+000h),000h		;5d0d   ; ningun mando
	ret			;5d11

; ----------------------------------------------------------------------
; DATOS pasos_del_que_corre: Diferencias, pasos y mandos
;   0x5d12..0x5d1c  (10 bytes)
DATA_pasos_del_que_corre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d12  ..........

; ======================================================================
; CODIGO 0x5d1c..0x5dd1  (181 bytes)
; ======================================================================


portero_sigue:		; Se mueve de lado con el que tiene el balon, entre las columnas 33 y 44
	ld hl,(0b50ch)		;5d1c   ; el del balon
	ld de,(0b536h)		;5d1f   ; el portero
	and a			;5d23
	sbc hl,de		;5d24
	jr c,portero_a_la_izquierda		;5d26   ; si companero x < portero x
portero_a_la_derecha:
	ld l,e			;5d28
	ld h,d			;5d29
	ex de,hl			;5d2a
	ld bc,0002ch		;5d2b   ; la columna 44 es el tope
	sbc hl,bc		;5d2e
	ret nc			;5d30   ; si portero x >= 44
	ex de,hl			;5d31
	ld bc,00001h		;5d32   ; un paso
	add hl,bc			;5d35
	ld (0b536h),hl		;5d36   ; portero x
	ret			;5d39
portero_a_la_izquierda:
	ex de,hl			;5d3a
	ld e,l			;5d3b
	ld d,h			;5d3c
	ld bc,00021h		;5d3d   ; la 33 es el otro
	sbc hl,bc		;5d40
	ret c			;5d42
	ex de,hl			;5d43
	ld bc,00001h		;5d44   ; un paso
	sbc hl,bc		;5d47
	ld (0b536h),hl		;5d49   ; portero x
	ret			;5d4c
anda_el_camino:		; Un paso del que corre por el camino
	ld a,(05dd1h)		;5d4d   ; le quedan pasos de este tramo?
	and a			;5d50
	jr z,tramo_nuevo		;5d51   ; si pasos tramo es 0
	dec a			;5d53
	ld (05dd1h),a		;5d54   ; pasos tramo
	inc a			;5d57
	ld (05d16h),a		;5d58   ; pasos que quedan
	ld ix,0b54eh		;5d5b   ; adonde va
	ld iy,0b508h		;5d5f   ; el companiero
	call pasos_hacia		;5d63   ; cuanto anda cada vez
	ld hl,(0b50ah)		;5d66   ; su linea
	ld bc,(05ecah)		;5d69   ; paso y
	add hl,bc			;5d6d
	ld (0b50ah),hl		;5d6e   ; companero y
	ld hl,(0b50ch)		;5d71   ; y su columna
	ld bc,(05ecch)		;5d74   ; paso x
	add hl,bc			;5d78
	ld (0b50ch),hl		;5d79   ; companero x
	ret			;5d7c
tramo_nuevo:
	ld a,(0552ah)		;5d7d   ; los pasos de cada tramo, segun la dificultad
	ld (05dd1h),a		;5d80   ; pasos tramo
	ld ix,(05f39h)		;5d83   ; el punto de ahora
	ld l,(ix+000h)		;5d87   ; su linea
	ld h,(ix+001h)		;5d8a   ; su linea, el byte alto
	ld (0b50ah),hl		;5d8d   ; ahi esta
	ld e,(ix+002h)		;5d90   ; su columna
	ld d,(ix+003h)		;5d93   ; su columna, el byte alto
	ld (0b50ch),de		;5d96   ; companero x
	ld l,(ix+004h)		;5d9a   ; y el siguiente
	ld h,(ix+005h)		;5d9d   ; el byte alto
	ld (0b550h),hl		;5da0   ; es adonde va
	ld l,(ix+006h)		;5da3   ; la columna del siguiente
	ld h,(ix+007h)		;5da6   ; el byte alto
	ld (0b552h),hl		;5da9   ; destino x
	ld bc,00004h		;5dac   ; un punto mas
	add ix,bc		;5daf
	ld (05f39h),ix		;5db1   ; punto actual
	ld a,(05f36h)		;5db5   ; con cuantos por andar se acaba el tiempo
	ld c,a			;5db8
	ld a,(05f3bh)		;5db9   ; uno menos
	dec a			;5dbc
	cp c			;5dbd
	ld (05f3bh),a		;5dbe   ; puntos que quedan
	ret nc			;5dc1   ; si puntos que quedan - 1 >= los que se ven
	ld c,a			;5dc2
	ld a,001h		;5dc3   ; fase 1
	ld (05f3ch),a		;5dc5   ; fase
	ld a,c			;5dc8
	and a			;5dc9
	ret nz			;5dca   ; y al llegar al ultimo
fin_del_camino:
	ld a,002h		;5dcb   ; fase 2
	ld (05f3ch),a		;5dcd   ; fase
	ret			;5dd0

; ----------------------------------------------------------------------
; DATOS pasos_del_tramo
;   0x5dd1..0x5dd2  (1 bytes)
DATA_pasos_del_tramo:
	defb 000h	; 5dd1

; ======================================================================
; CODIGO 0x5dd2..0x5ec3  (241 bytes)
; ======================================================================


ensenia_camino:		; Punto a punto; luego se queda un rato y parpadea, menos cuanto mas dificil
	xor a			;5dd2   ; quieto
	ld (05d17h),a		;5dd3   ; mandos companero
	ld hl,(052a9h)		;5dd6   ; camara y
	ld (0c9d2h),hl		;5dd9   ; p1
	ld hl,(052abh)		;5ddc   ; camara x
	ld (0c9d4h),hl		;5ddf   ; p2
	call monta_campo		;5de2   ; el campo
	call pinta_porteria		;5de5
	ld a,(05f35h)		;5de8   ; los puntos
	ld ix,(05f37h)		;5deb   ; camino
	ld b,a			;5def
	ld a,001h		;5df0   ; que se vean salir de uno en uno
	ld (05f3ch),a		;5df2   ; fase
	call pinta_camino		;5df5
	call pausa_de_prueba		;5df8   ; la pausa de prueba
	ld hl,00190h		;5dfb   ; el tiempo que se ve lo escribe 0x466E o 0x46B0
	call espera_hl		;5dfe   ; se queda un rato
	xor a			;5e01
	ld (05f3ch),a		;5e02   ; fase
	ld b,008h		;5e05   ; los parpadeos los escribe 0x4672 o 0x46B4
	ld a,b			;5e07   ; sin parpadeos en la dificultad 3
	and a			;5e08
	ret z			;5e09
parpadea_camino:
	push bc			;5e0a
	ld a,b			;5e0b
	ld (05d16h),a		;5e0c   ; pasos que quedan
	call suena_apuntar		;5e0f   ; pita
	ld hl,(052a9h)		;5e12   ; camara y
	ld (0c9d2h),hl		;5e15   ; p1
	ld hl,(052abh)		;5e18   ; camara x
	ld (0c9d4h),hl		;5e1b   ; p2
	call monta_campo		;5e1e
	call pinta_porteria		;5e21
	ld a,(05f35h)		;5e24   ; puntos camino
	ld ix,(05f37h)		;5e27   ; camino
	ld b,a			;5e2b
	ld hl,05d16h		;5e2c   ; un cuadro si y otro no
	bit 0,(hl)		;5e2f
	jr nz,sin_el_ultimo		;5e31   ; si el bit 0 de pasos que quedan es 1
	dec b			;5e33   ; sin la marca
sin_el_ultimo:
	call pinta_camino		;5e34
	call vuelca_campo		;5e37
	ld hl,00019h		;5e3a   ; un rato por cuadro
	call espera_hl		;5e3d
	pop bc			;5e40
	djnz parpadea_camino		;5e41
	ret			;5e43
pinta_camino:
	ld c,b			;5e44
un_punto:
	push bc			;5e45
	ld l,(ix+000h)		;5e46   ; el punto
	ld h,(ix+001h)		;5e49   ; su linea, el byte alto
	ld a,b			;5e4c
	cp 001h		;5e4d   ; el ultimo es la marca
	jr z,primero_o_ultimo		;5e4f
L_5E51:
	ld de,(052a9h)		;5e51   ; menos la camara
	and a			;5e55
	sbc hl,de		;5e56
	ld (0c9d2h),hl		;5e58   ; p1
	ld e,(ix+002h)		;5e5b   ; su columna
	ld d,(ix+003h)		;5e5e   ; su columna, el byte alto
	ld (0c9d4h),de		;5e61   ; p2
	ld hl,07c5eh		;5e65   ; un punto
L_5E68:
	ld e,(hl)			;5e68
	inc hl			;5e69
	ld d,(hl)			;5e6a
	ld hl,07ca4h		;5e6b   ; dibujos campo grande 1
pinta_el_punto:
	add hl,de			;5e6e
	ld (0c9d6h),hl		;5e6f   ; p3
	ld hl,00000h		;5e72
	ld (0c9d8h),hl		;5e75   ; p4
	push ix		;5e78
	call pinta_dibujo		;5e7a
	ld a,(05f3ch)		;5e7d   ; de uno en uno?
	and a			;5e80
	jr z,pasa_punto		;5e81   ; si fase es 0
	call vuelca_campo		;5e83   ; a la pantalla
	ld hl,00019h		;5e86
	call espera_hl		;5e89
pasa_punto:
	pop ix		;5e8c
	ld bc,00004h		;5e8e   ; cuatro bytes por punto
	add ix,bc		;5e91
	pop bc			;5e93
	djnz un_punto		;5e94
	ret			;5e96
primero_o_ultimo:		; El de la salida no lleva punto; el del final, la marca
	ld a,(05f35h)		;5e97   ; puntos camino
	cp c			;5e9a
	jr nz,L_5E51		;5e9b
	ld de,0fffah		;5e9d
	add hl,de			;5ea0
	ld (0b526h),hl		;5ea1   ; marca y
	ld de,(052a9h)		;5ea4   ; camara y
	and a			;5ea8
	sbc hl,de		;5ea9
	ld (0c9d2h),hl		;5eab   ; p1
	ld l,(ix+002h)		;5eae   ; su columna
	ld h,(ix+003h)		;5eb1   ; su columna, el byte alto
	ld de,0ffffh		;5eb4   ; la marca va un paso a la izquierda
	add hl,de			;5eb7
	ld (0b528h),hl		;5eb8   ; marca x
	ld (0c9d4h),hl		;5ebb   ; p2
	ld hl,07c68h		;5ebe
	jr L_5E68		;5ec1

; ----------------------------------------------------------------------
; DATOS estado_del_pase: Alcance de la flecha, altura, fuerza, si llega y lo
;   que anda cada paso
;   0x5ec3..0x5ed6  (19 bytes)
DATA_estado_del_pase:
	defw 0000ah,00000h,00020h,00000h,00000h	; 5ec3
	defb 000h	; 5ecd
	defb 000h	; 5ece
	defb 000h	; 5ecf
	defb 000h	; 5ed0
	defb 000h	; 5ed1
	defb 000h	; 5ed2
	defb 000h	; 5ed3
	defb 000h	; 5ed4
	defb 000h	; 5ed5

; ======================================================================
; CODIGO 0x5ed6..0x5f34  (94 bytes)
; ======================================================================


escribe_lo_que_queda:
	ld a,(05f36h)		;5ed6   ; los que se ven
	ld e,a			;5ed9   ; los que quedan
	ld a,(05f3bh)		;5eda   ; puntos que quedan
	sub e			;5edd
	ret c			;5ede   ; ninguno
	ld e,a			;5edf
	ld a,001h		;5ee0   ; letra doble
	ld (0b8ffh),a		;5ee2   ; letra doble
	ld hl,00310h		;5ee5   ; linea 16, columna 3
	ld (0b8c0h),hl		;5ee8   ; posicion
	ld a,e			;5eeb
	cp 00ah		;5eec   ; una cifra: un espacio
	jr nc,L_5EF7		;5eee   ; si puntos que quedan - los que se ven >= 10
	push af			;5ef0
	ld a,020h		;5ef1
	call escribe_letra		;5ef3
	pop af			;5ef6
L_5EF7:
	call escribe_byte		;5ef7   ; el numero
	xor a			;5efa
	ld (0b8ffh),a		;5efb   ; letra doble
	ret			;5efe
elige_camino:		; El siguiente de los ocho
	ld a,(053b0h)		;5eff   ; la siguiente
	inc a			;5f02
	and 007h		;5f03   ; de ocho
	ld (053b0h),a		;5f05   ; cual jugada
	ld hl,06d1bh		;5f08   ; la tabla
	ld c,a			;5f0b
	sla c		;5f0c
	ld b,000h		;5f0e
	add hl,bc			;5f10
	ld c,(hl)			;5f11
	inc hl			;5f12
	ld b,(hl)			;5f13
	push bc			;5f14
	pop ix		;5f15
	ld a,(ix+000h)		;5f17   ; cuantos puntos
	ld (05f35h),a		;5f1a   ; puntos camino
	ld (05f3bh),a		;5f1d   ; puntos que quedan
	ld a,(ix+001h)		;5f20   ; con cuantos por andar acaba
	ld (05f36h),a		;5f23   ; los que se ven
	push ix		;5f26   ; detras van los puntos
	pop hl			;5f28
	ld bc,00006h		;5f29
	add hl,bc			;5f2c
	ld (05f37h),hl		;5f2d   ; camino
	ld (05f39h),hl		;5f30   ; punto actual
	ret			;5f33

; ----------------------------------------------------------------------
; DATOS estado_del_camino: Puntos, los que se escriben, el camino, por donde
;   va, los que quedan y la fase
;   0x5f34..0x5f3d  (9 bytes)
DATA_estado_del_camino:
	defb 000h,013h,000h	; 5f34
	defw 06d3dh,06d3dh	; 5f37
	defb 013h	; 5f3b
	defb 000h	; 5f3c

; ======================================================================
; CODIGO 0x5f3d..0x5fee  (177 bytes)
; ======================================================================


prepara_campo_grande:		; El campo de los pases, los remates y los penaltis
	ld hl,0b636h		;5f3d   ; el mapa
	ld (0c9d2h),hl		;5f40   ; p1
	ld hl,08ef2h		;5f43   ; las fichas
	ld (0c9d4h),hl		;5f46   ; p2
	ld a,00ah		;5f49   ; diez de ancho
	ld (0c9d6h),a		;5f4b   ; p3
	ld a,001h		;5f4e
	ld (0c9dah),a		;5f50   ; p5
	call prepara_campo		;5f53
	ld hl,07c3eh		;5f56   ; los dibujos, en las rutinas que los usan
	ld (050fdh),hl		;5f59   ; cambia la instruccion de 0x50FC
	ld hl,07ca4h		;5f5c   ; dibujos campo grande 1
	ld (05104h),hl		;5f5f   ; cambia la instruccion de 0x5103
	ld hl,07c3eh		;5f62   ; tabla campo grande
	ld (0518bh),hl		;5f65   ; cambia la instruccion de 0x518A
	ld hl,07ca4h		;5f68   ; dibujos campo grande 1
	ld (05192h),hl		;5f6b   ; cambia la instruccion de 0x5191
	ld hl,00090h		;5f6e   ; la camara
	ld (052a9h),hl		;5f71   ; camara y
	ld hl,00004h		;5f74
	ld (052abh),hl		;5f77   ; camara x
	ld hl,0005ah		;5f7a   ; mirando a la derecha: 90 grados
	ld (04582h),hl		;5f7d   ; angulo
	ld hl,(052a9h)		;5f80   ; el que pasa, abajo
	add hl,hl			;5f83
	ld bc,00080h		;5f84
	add hl,bc			;5f87
	ld (0b4d2h),hl		;5f88   ; jugador y
	ld hl,(052abh)		;5f8b   ; y en medio
	ld bc,0003ch		;5f8e
	add hl,bc			;5f91
	ld (0b4d4h),hl		;5f92   ; jugador x
	ld hl,00000h		;5f95
	ld (05ec5h),hl		;5f98   ; altura
	ld hl,0b586h		;5f9b   ; el portero y la porteria, en su sitio
	ld de,0b532h		;5f9e
	ld bc,0001ch		;5fa1
	ldir		;5fa4
	call pinta_pantalla_de_prueba		;5fa6   ; el marco
	ld hl,(052a9h)		;5fa9   ; camara y
	ld (0c9d2h),hl		;5fac   ; p1
	ld hl,(052abh)		;5faf   ; camara x
	ld (0c9d4h),hl		;5fb2   ; p2
	call monta_campo		;5fb5
	call pinta_porteria		;5fb8   ; el portero y la porteria
	ld a,0f1h		;5fbb   ; la raya de abajo del marco
	call pinta_raya		;5fbd
	ld hl,070c5h		;5fc0   ; ANGULO y FUERZA
	call escribe		;5fc3
	call vuelca_campo		;5fc6   ; a la pantalla
	ret			;5fc9
escribe_aciertos:
	ld a,(05feeh)		;5fca   ; los aciertos
	ld hl,01d0dh		;5fcd   ; linea 13, columna 29
	ld b,001h		;5fd0
escribe_dos_cifras:
	ld (0b8c0h),hl		;5fd2   ; posicion
	ld c,a			;5fd5
	ld a,b			;5fd6
	ld (0b8ffh),a		;5fd7   ; letra doble
	ld a,c			;5fda
	cp 00ah		;5fdb   ; una cifra
	jr nc,ya_tiene_dos		;5fdd
	push af			;5fdf
	ld a,020h		;5fe0   ; un espacio delante
	call escribe_letra		;5fe2
	pop af			;5fe5
ya_tiene_dos:
	call escribe_byte		;5fe6
	xor a			;5fe9
	ld (0b8ffh),a		;5fea   ; letra doble
	ret			;5fed

; ----------------------------------------------------------------------
; DATOS aciertos_que_lleva
;   0x5fee..0x5fef  (1 bytes)
DATA_aciertos_que_lleva:
	defb 000h	; 5fee

; ======================================================================
; CODIGO 0x5fef..0x6226  (567 bytes)
; ======================================================================


pausa_de_prueba:		; Con la 6 se para y con la 9 sigue: solo mientras se juega. Un resto de cuando lo hacian
	ld a,006h		;5fef   ; la 6
	call mira_tecla		;5ff1
	ret nz			;5ff4
espera_la_9:
	ld a,009h		;5ff5   ; la 9
	call mira_tecla		;5ff7
	jr nz,espera_la_9		;5ffa
	ret			;5ffc

; ----------------------------------------------------------------------
; ===== PRUEBA 4: REMATES =====
; Al reves que en la anterior: el que pasa es el otro. Se lleva al delantero adonde va a caer el balon y se remata con el boton.
; ----------------------------------------------------------------------
remates:
	call arranque_maquina		;5ffd
	di			;6000
	call arranque_maquina		;6001
	call ajustes_remates		;6004   ; los ajustes de esta dificultad
	ld a,(05529h)		;6007   ; uno mas
	inc a			;600a
	ld (05529h),a		;600b   ; hacen falta
	call arranque_maquina		;600e
otra_tanda_de_remates:
	ld a,00ah		;6011   ; diez intentos
	ld (053afh),a		;6013   ; intentos
	call azar		;6016
	and 007h		;6019   ; una de las ocho jugadas
	ld (053b0h),a		;601b   ; cual jugada
	xor a			;601e
	ld (05feeh),a		;601f   ; ningun acierto
	call prepara_campo_grande		;6022   ; el campo
	call ensenia_vidas		;6025   ; las vidas
otro_remate:
	call prepara_campo_grande		;6028   ; el campo otra vez
	ld hl,0506dh		;602b   ; lo que calcule pasos_hacia va a los mandos del que pasa
	ld (05d1ah),hl		;602e   ; mandos que pone
	ld a,007h		;6031   ; parado
	ld (0b4d0h),a		;6033   ; dibujo jugador
	ld a,000h		;6036
	ld (04c8eh),a		;6038   ; la pierde
	ld a,0ffh		;603b
	ld (052a8h),a		;603d   ; estado balon
	xor a			;6040
	ld (058d5h),a		;6041   ; sin bote
	ld hl,00005h		;6044
	ld (05ec3h),hl		;6047   ; alcance flecha
	call elige_jugada		;604a   ; que jugada
	xor a			;604d
	ld (05f3ch),a		;604e   ; corre
	ld (05dd1h),a		;6051   ; pasos tramo
	ld (05d19h),a		;6054   ; alto
	ld hl,(052a9h)		;6057   ; el delantero sale siempre del mismo sitio
	add hl,hl			;605a   ; su linea
	ld bc,00050h		;605b
	add hl,bc			;605e
	ld (0b50ah),hl		;605f   ; companero y
	ld hl,(052abh)		;6062   ; y su columna
	ld bc,00014h		;6065
	add hl,bc			;6068
	ld (0b50ch),hl		;6069   ; companero x
	xor a			;606c
	ld (06226h),a		;606d   ; aun no ha pasado
	call ensenia_camino		;6070   ; ensenia el camino del que pasa
	call ensenia_intentos		;6073   ; los intentos
	call suena_silbato		;6076   ; el silbato
bucle_remates:
	call mueve_delantero		;6079   ; el delantero, con los mandos
	call delantero_en_su_zona		;607c   ; dentro de su zona
	ld hl,(052a9h)		;607f   ; camara y
	ld (0c9d2h),hl		;6082   ; p1
	ld hl,(052abh)		;6085   ; la columna
	ld (0c9d4h),hl		;6088   ; p2
	call monta_campo		;608b   ; el campo
	call mueve_al_que_pasa		;608e   ; el que pasa y el balon
	call pinta_escena		;6091   ; pinta todo
	call vuelca_campo		;6094   ; a la pantalla
	call pausa_de_prueba		;6097
	ld a,(05f3ch)		;609a   ; ha llegado el balon?
	cp 002h		;609d
	jp z,llega_el_balon		;609f   ; si fase es 2
	jp bucle_remates		;60a2
llega_el_balon:
	call cae_en_el_que_juega		;60a5   ; donde cae
	ld a,(05ec9h)		;60a8   ; llega
	and a			;60ab
	jp nz,a_rematar		;60ac   ; si llega no es 0
remate_fallado:
	ld a,001h		;60af   ; fallado
	ld (05f3ch),a		;60b1   ; fase
	call ensenia_el_fallo		;60b4   ; ensenia donde caia
remate_siguiente:
	ld a,(053afh)		;60b7   ; los intentos
	dec a			;60ba
	ld (053afh),a		;60bb   ; intentos
	jp nz,otro_remate		;60be   ; si intentos - 1 no es 0
	ld a,(05529h)		;60c1   ; los que hacen falta
	ld c,a			;60c4
	ld a,(05feeh)		;60c5   ; aciertos
	cp c			;60c8
	jp nc,remates_superados		;60c9   ; si aciertos >= hacen falta
	ld a,(053aeh)		;60cc   ; una vida menos
	dec a			;60cf
	ld (053aeh),a		;60d0   ; vidas
	jp nz,otra_tanda_de_remates		;60d3   ; otros diez
	jp prueba_acabada		;60d6
remates_superados:
	call suena_superada		;60d9   ; el rugido
	jp prueba_acabada		;60dc
a_rematar:
	ld hl,(052a9h)		;60df   ; camara y
	ld (0c9d2h),hl		;60e2   ; p1
	ld hl,(052abh)		;60e5   ; camara x
	ld (0c9d4h),hl		;60e8   ; p2
	call monta_campo		;60eb   ; el campo
	call pinta_escena_en_vuelo		;60ee   ; el balon
	call vuelca_campo		;60f1
	ld a,000h		;60f4   ; enciende el balon: hay que chutar
	call enciende_aviso		;60f6
	ld bc,00032h		;60f9   ; cincuenta vueltas para apretar el boton
espera_el_boton:
	push bc			;60fc
	ld hl,(0412eh)		;60fd   ; los mandos
	call lee_mandos		;6100
	bit 4,e		;6103   ; el boton
	jr nz,rematada		;6105
	ld hl,0000fh		;6107   ; la pausa la escribe 0x467C
	call espera_hl		;610a
	pop bc			;610d   ; una vuelta menos
	dec bc			;610e
	ld a,b			;610f
	or c			;6110
	jr nz,espera_el_boton		;6111
	xor a			;6113   ; apaga el boton
	call apaga_aviso		;6114
	jp remate_fallado		;6117
rematada:
	xor a			;611a   ; apaga el boton
	call apaga_aviso		;611b
	call suena_golpe		;611e   ; lo golpea
	call con_el_companero_de_lejos		;6121   ; y hacia la porteria, como en los pases
	jp remate_siguiente		;6124
mueve_delantero:
	ld hl,(0b50ah)		;6127   ; donde estaba, por si se sale
	ld (05958h),hl		;612a   ; y antes
	ld hl,(0b50ch)		;612d   ; companero x
	ld (0595ah),hl		;6130   ; x antes
	ld hl,(0412eh)		;6133   ; los mandos
	call lee_mandos		;6136
	ld (05d17h),de		;6139   ; mandos companero
	ld hl,(0b50ch)		;613d   ; companero x
	ld a,e			;6140
	and 00fh		;6141   ; anda?
	jr z,L_616D		;6143
delantero_de_lado:
	and 00ch		;6145
	jr z,delantero_de_largo		;6147
	ld bc,0ffffh		;6149   ; un paso a la izquierda
	bit 2,a		;614c
	jr nz,L_6153		;614e
	ld bc,00001h		;6150   ; o a la derecha
L_6153:
	add hl,bc			;6153
	ld (0b50ch),hl		;6154   ; companero x
delantero_de_largo:
	ld hl,(0b50ah)		;6157   ; companero y
	ld a,e			;615a
	and 003h		;615b
	jr z,L_616D		;615d
	ld bc,0ffffh		;615f   ; una linea arriba
	bit 0,a		;6162
	jr nz,L_6169		;6164
	ld bc,00001h		;6166   ; o abajo
L_6169:
	add hl,bc			;6169
	ld (0b50ah),hl		;616a   ; companero y
L_616D:
	ret			;616d
mueve_al_que_pasa:
	call corre_o_pasa		;616e   ; el que pasa
	call portero_sigue		;6171   ; el portero
	call balon_del_pase		;6174   ; y el balon
	ret			;6177
corre_o_pasa:
	ld a,(06226h)		;6178   ; ya ha pasado
	and a			;617b
	ret nz			;617c   ; si ya pasada no es 0
	ld a,(05dd1h)		;617d   ; le quedan pasos de este tramo?
	and a			;6180
	jr z,siguiente_tramo		;6181   ; si pasos tramo es 0
	dec a			;6183
	ld (05dd1h),a		;6184   ; pasos tramo
	inc a			;6187
	ld (05d16h),a		;6188   ; pasos que quedan
	ld ix,0b54eh		;618b   ; adonde va
	ld iy,0b4d0h		;618f   ; el que pasa
	call pasos_hacia		;6193
	ld hl,(0b4d2h)		;6196   ; su linea
	ld bc,(05ecah)		;6199   ; paso y
	add hl,bc			;619d
	ld (0b4d2h),hl		;619e   ; jugador y
	ld hl,(0b4d4h)		;61a1   ; y su columna
	ld bc,(05ecch)		;61a4   ; paso x
	add hl,bc			;61a8
	ld (0b4d4h),hl		;61a9   ; jugador x
	call angulo_del_que_pasa		;61ac   ; hacia donde mira
	ret			;61af
siguiente_tramo:
	ld a,(0552ah)		;61b0   ; los pasos de cada tramo
	ld (05dd1h),a		;61b3   ; pasos tramo
	ld ix,(05f39h)		;61b6   ; el punto de ahora
	ld l,(ix+000h)		;61ba   ; su linea
	ld h,(ix+001h)		;61bd   ; su linea, el byte alto
	ld (0b4d2h),hl		;61c0   ; ahi esta
	ld e,(ix+002h)		;61c3   ; su columna
	ld d,(ix+003h)		;61c6   ; su columna, el byte alto
	ld (0b4d4h),de		;61c9   ; jugador x
	ld l,(ix+004h)		;61cd   ; la linea del siguiente
	ld h,(ix+005h)		;61d0   ; el byte alto
	ld (0b550h),hl		;61d3   ; y adonde va
	ld l,(ix+006h)		;61d6   ; la columna del siguiente
	ld h,(ix+007h)		;61d9   ; el byte alto
	ld (0b552h),hl		;61dc   ; destino x
	ld bc,00004h		;61df   ; un punto mas
	add ix,bc		;61e2
	ld (05f39h),ix		;61e4   ; punto actual
	ld a,(05f3bh)		;61e8   ; al llegar al final, pasa
	dec a			;61eb
	cp 002h		;61ec
	ld (05f3bh),a		;61ee   ; puntos que quedan
	ret nc			;61f1   ; si puntos que quedan - 1 >= 2
	push af			;61f2
	call da_el_pase		;61f3
	pop af			;61f6
	ret			;61f7
da_el_pase:
	ld a,001h		;61f8   ; fase 1
	ld (05f3ch),a		;61fa   ; fase
	ld (06226h),a		;61fd   ; ya pasada
	ld hl,(062ddh)		;6200   ; el angulo de esta jugada
	ld (04582h),hl		;6203   ; angulo
	ld hl,0000fh		;6206   ; la distancia hasta el balon
	ld (05ec3h),hl		;6209   ; alcance flecha
	call donde_cae		;620c   ; donde va a caer
	ld hl,00005h		;620f
	ld (05ec3h),hl		;6212   ; alcance flecha
	ld a,(05ec7h)		;6215   ; los cuadros que vuela
	ld (0584ch),a		;6218   ; fuerza total
	xor a			;621b
	ld (0584fh),a		;621c   ; a medio vuelo
	ld (0584eh),a		;621f   ; falta por volar
	ld (0506dh),a		;6222   ; el que ha pasado se queda quieto
	ret			;6225

; ----------------------------------------------------------------------
; DATOS ya_ha_pasado
;   0x6226..0x6227  (1 bytes)
DATA_ya_ha_pasado:
	defb 000h	; 6226

; ======================================================================
; CODIGO 0x6227..0x62dd  (182 bytes)
; ======================================================================


balon_del_pase:
	ld a,(06226h)		;6227   ; ya pasada
	and a			;622a
	jp z,aun_no_pasa		;622b   ; si ya pasada es 0
	ld a,(0584ch)		;622e   ; los cuadros
	ld b,a			;6231
	ld a,(0584eh)		;6232   ; por donde va
	cp b			;6235
	jr z,sigue_el_pase		;6236   ; si falta por volar es fuerza total
	jr nc,pase_llega		;6238   ; si falta por volar >= fuerza total
sigue_el_pase:
	inc a			;623a
	ld (0584eh),a		;623b   ; falta por volar
	dec a			;623e
	ld c,a			;623f
	ld ix,0b744h		;6240   ; la altura de cada cuadro
	ld e,b			;6244   ; la mitad
	srl e		;6245
	cp e			;6247
	jr c,altura_del_pase		;6248
	ld a,b			;624a   ; la otra mitad, al reves
	sub c			;624b
	ld (05be3h),a		;624c   ; vuelo que va
altura_del_pase:
	sla a		;624f
	ld e,a			;6251
	ld d,000h		;6252
	add ix,de		;6254
	ld l,(ix+000h)		;6256   ; la altura
	ld h,000h		;6259
	ld (05ec5h),hl		;625b   ; altura
	ld a,(ix+001h)		;625e   ; y si es el balon grande
	ld (058d5h),a		;6261   ; bote
	ld a,c			;6264   ; el ultimo: el sitio exacto
	cp b			;6265
	jr nz,avanza_el_pase		;6266
	ld a,(05ec7h)		;6268   ; fuerza
	add a,a			;626b
	ld l,a			;626c
	ld h,000h		;626d
	ld bc,00005h		;626f
	add hl,bc			;6272
	ld (05ec3h),hl		;6273   ; alcance flecha
	jr y_lo_pone		;6276
avanza_el_pase:
	ld hl,(05ec3h)		;6278   ; dos mas alla
	ld bc,00002h		;627b
	add hl,bc			;627e
	ld (05ec3h),hl		;627f   ; alcance flecha
y_lo_pone:
	call pone_el_balon		;6282
	ret			;6285
pase_llega:
	ld a,002h		;6286   ; fase 2
	ld (05f3ch),a		;6288   ; fase
	ret			;628b
aun_no_pasa:
	call angulo_a_vector		;628c   ; mientras no pasa, lo lleva delante
pone_el_balon:
	ld bc,(05ec3h)		;628f   ; alcance flecha
	call vector_por		;6293
	sra h		;6296   ; la mitad de lado
	rr l		;6298
	ld bc,(0b4d4h)		;629a   ; la columna
	add hl,bc			;629e
	dec hl			;629f
	ld (0b4e2h),hl		;62a0   ; balon x
	ld bc,(05ec5h)		;62a3   ; mas la altura
	add hl,bc			;62a7
	ld (0b4f0h),hl		;62a8   ; sombra x
	ld hl,(0b4d2h)		;62ab   ; y la linea
	and a			;62ae
	sbc hl,de		;62af
	ld (0b4e0h),hl		;62b1   ; balon y
	ld (0b4eeh),hl		;62b4   ; sombra y
	ret			;62b7
angulo_del_que_pasa:
	ld a,(0506dh)		;62b8   ; los mandos que lleva
	and 00fh		;62bb
	add a,a			;62bd
	ld l,a			;62be
	ld h,000h		;62bf
	ld de,058b5h		;62c1   ; su angulo
	add hl,de			;62c4
	ld e,(hl)			;62c5
	inc hl			;62c6
	ld d,(hl)			;62c7
	ld (04582h),de		;62c8   ; angulo
	ld a,(058d5h)		;62cc   ; la sombra cambia
	inc a			;62cf
	and 001h		;62d0
	ld (058d5h),a		;62d2   ; bote
	ret			;62d5
delantero_en_su_zona:
	ld ix,0b508h		;62d6   ; el delantero
	jp no_sale_ix		;62da

; ----------------------------------------------------------------------
; DATOS angulo_de_la_jugada
;   0x62dd..0x62df  (2 bytes)
DATA_angulo_de_la_jugada:
	defw 00000h	; 62dd

; ======================================================================
; CODIGO 0x62df..0x6500  (545 bytes)
; ======================================================================


elige_jugada:
	ld a,(053b0h)		;62df   ; la siguiente
	inc a			;62e2
	and 007h		;62e3   ; de ocho
	ld (053b0h),a		;62e5   ; cual jugada
	ld hl,06d2bh		;62e8   ; la tabla de los remates
	ld c,a			;62eb
	sla c		;62ec
	ld b,000h		;62ee
	add hl,bc			;62f0
	ld c,(hl)			;62f1
	inc hl			;62f2
	ld b,(hl)			;62f3
	push bc			;62f4
	pop ix		;62f5
	ld a,(ix+000h)		;62f7   ; cuantos puntos
	ld (05f35h),a		;62fa   ; puntos camino
	ld (05f3bh),a		;62fd   ; puntos que quedan
	ld a,(ix+001h)		;6300   ; con cuantos por andar acaba
	ld (05f36h),a		;6303   ; los que se ven
	ld l,(ix+002h)		;6306   ; el angulo del pase
	ld h,(ix+003h)		;6309   ; el byte alto
	ld (062ddh),hl		;630c   ; angulo del pase
	ld l,(ix+004h)		;630f   ; y su fuerza
	ld h,(ix+005h)		;6312   ; el byte alto
	ld (05ec7h),hl		;6315   ; fuerza
	push ix		;6318
	pop hl			;631a   ; detras van los puntos
	ld bc,00006h		;631b
	add hl,bc			;631e
	ld (05f37h),hl		;631f   ; camino
	ld (05f39h),hl		;6322   ; punto actual
	ret			;6325

; ----------------------------------------------------------------------
; ===== PRUEBA 2: CONTROL DE BALON =====
; Dar toques sin que se caiga. Al tocarlo se enciende la flecha del lado al que va; hay que ponerse a tiempo con el mando de esa parte.
; ----------------------------------------------------------------------
control_de_balon:
	call arranque_maquina		;6326
	call ajustes_control		;6329   ; los ajustes de esta dificultad
	call arranque_maquina		;632c
otra_vez_control:
	xor a			;632f
	ld (05feeh),a		;6330   ; ningun toque
	ld (052afh),a		;6333   ; balon sin girar
	ld (052a8h),a		;6336   ; estado balon
	call prepara_control		;6339   ; el campo y el jugador
	ld hl,0001eh		;633c   ; las vueltas entre cuadro y cuadro
	ld (06500h),hl		;633f   ; ritmo
	ld a,004h		;6342   ; empieza en la cabeza
	ld (06671h),a		;6344   ; va a
	ld a,007h		;6347   ; desde el suelo
	ld (06670h),a		;6349   ; viene de
	xor a			;634c
	ld (066a2h),a		;634d   ; sin flechas
	ld (06503h),a		;6350   ; acaba de tocar
	call ensenia_vidas		;6353   ; las vidas
	call suena_silbato		;6356   ; el silbato
toque_siguiente:		; Cada vez mas deprisa
	ld hl,(06500h)		;6359   ; el ritmo
	ld bc,00003h		;635c
	ld a,(06503h)		;635f   ; acaba de tocar
	jr nz,L_6367		;6362   ; mira lo que ha dejado el cp de antes, no la variable: la primera vez suma y las demas resta
	add hl,bc			;6364
	jr pone_ritmo		;6365
L_6367:
	sbc hl,bc		;6367   ; con el acarreo del cp: cuatro menos cada toque
	jr c,ritmo_minimo		;6369
	jr z,ritmo_minimo		;636b
	jr pone_ritmo		;636d
ritmo_minimo:
	ld hl,00001h		;636f
pone_ritmo:
	ld (06500h),hl		;6372   ; ritmo
	xor a			;6375
	ld (06503h),a		;6376   ; acaba de tocar
	call pinta_flechas		;6379   ; las flechas del lado al que va
	call escribe_aciertos		;637c   ; los toques
sube_y_baja:
	xor a			;637f
	ld (06675h),a		;6380   ; al reves
	ld (06673h),a		;6383   ; paso del vuelo
	ld (06672h),a		;6386   ; desde el principio del recorrido
	ld a,002h		;6389
	ld (06676h),a		;638b   ; de dos en dos bytes
cuadro_de_toques:
	call balon_de_toques		;638e   ; el balon
	call mira_la_pose		;6391   ; el mando
	ld hl,(052a9h)		;6394   ; camara y
	ld (0c9d2h),hl		;6397   ; p1
	ld hl,(052abh)		;639a   ; camara x
	ld (0c9d4h),hl		;639d   ; el campo
	call monta_campo		;63a0
	call pinta_michel		;63a3   ; el jugador en su pose
	call pinta_balon_de_toques		;63a6   ; y el balon encima
	call vuelca_campo		;63a9   ; a la pantalla
	ld hl,(06500h)		;63ac   ; lo que dure cada cuadro
	call espera_hl		;63af
	ld a,(06672h)		;63b2   ; once cuadros por toque
	cp 00bh		;63b5
	jr nc,cae_el_balon		;63b7   ; si cuadros vuelo >= 11
	ld a,010h		;63b9   ; la tecla 16 (fila 2, bit 0 del teclado): salta a la prueba siguiente. Un resto de cuando la hacian, sin anunciar
	call mira_tecla		;63bb
	jr nz,cuadro_de_toques		;63be
	jp prueba_acabada		;63c0   ; con lo que lleve
cae_el_balon:
	ld a,001h		;63c3
	ld (06598h),a		;63c5   ; la pose no dura
	ld a,(0666fh)		;63c8   ; la pose que pide ese sitio
	ld c,a			;63cb
	ld a,(0674bh)		;63cc   ; esta en ella?
	cp c			;63cf
	jr nz,se_cae		;63d0   ; no: se cae
	ld a,000h		;63d2   ; bien: un toque
	ld hl,095c8h		;63d4
	ld d,001h		;63d7
	call suena		;63d9
	ld a,001h		;63dc   ; ya hay uno
	ld (06503h),a		;63de   ; acaba de tocar
	ld a,(06671h)		;63e1   ; adonde va ahora
	ld (06670h),a		;63e4   ; viene de
	cp 001h		;63e7   ; en la rodilla de un extremo, al otro lado
	ld c,002h		;63e9
	ld b,001h		;63eb
	jr z,en_un_extremo		;63ed   ; si va a es 1
	cp 007h		;63ef   ; y en el otro, igual
	ld c,006h		;63f1
	ld b,0ffh		;63f3
	jr z,en_un_extremo		;63f5   ; si va a es 7
al_azar_de_lado:
	call elige_lado		;63f7
	add a,l			;63fa
sera_ahi:
	ld (06671h),a		;63fb   ; va a
	ld a,004h		;63fe
	ld (0659ch),a		;6400   ; cuatro cuadros sin mirar el mando
	jp cuenta_toque		;6403
en_un_extremo:
	ld a,b			;6406   ; el lado que se enciende
	ld (066a2h),a		;6407   ; hacia donde
	ld a,c			;640a
	jr sera_ahi		;640b
se_cae:
	ld a,(06671h)		;640d   ; adonde iba
	ld c,a			;6410
	ld a,000h		;6411   ; al suelo
	ld (06671h),a		;6413   ; va a
	ld a,007h		;6416   ; al suelo
	ld (06670h),a		;6418   ; viene de
	ld a,002h		;641b
	ld (06676h),a		;641d   ; de dos en dos
	xor a			;6420
	ld (06675h),a		;6421   ; al reves
	ld a,c			;6424   ; cuanto mas alto, mas tarda
	ld b,001h		;6425
	cp 004h		;6427
	jr z,cuanto_tarda		;6429   ; si va a es 4
	cp 005h		;642b
	jr z,cuanto_tarda		;642d   ; si va a es 5
	cp 003h		;642f
	jr z,cuanto_tarda		;6431   ; si va a es 3
	ld b,002h		;6433
	cp 002h		;6435
	jr z,cuanto_tarda		;6437   ; si va a es 2
	cp 006h		;6439
	jr z,cuanto_tarda		;643b   ; si va a es 6
	ld b,002h		;643d
cuanto_tarda:
	ld a,b			;643f
	ld (06672h),a		;6440   ; por donde empieza a caer
	ld c,a			;6443
	add a,a			;6444
	ld (06673h),a		;6445   ; paso del vuelo
	ld a,017h		;6448   ; 23 cuadros menos eso
	sub c			;644a
	ld b,a			;644b
cuadro_de_caida:
	push bc			;644c
	call balon_de_toques		;644d   ; el balon
	ld hl,(052a9h)		;6450   ; camara y
	ld (0c9d2h),hl		;6453   ; p1
	ld hl,(052abh)		;6456   ; camara x
	ld (0c9d4h),hl		;6459   ; p2
	call monta_campo		;645c   ; el campo
	call pinta_michel		;645f
	call pinta_balon_de_toques		;6462
	call vuelca_campo		;6465
	ld a,(0afa0h)		;6468   ; bota
	cp 078h		;646b
	ld a,000h		;646d
	ld hl,095c8h		;646f
	ld d,001h		;6472
	call z,suena		;6474   ; si: suena
	ld hl,(06500h)		;6477   ; ritmo
	call espera_hl		;647a
	pop bc			;647d
	djnz cuadro_de_caida		;647e
	ld a,004h		;6480   ; y vuelta a empezar
	ld (06671h),a		;6482   ; va a
	ld a,007h		;6485
	ld (06670h),a		;6487   ; viene de
	xor a			;648a
	ld (0674bh),a		;648b   ; pose
	call pinta_michel		;648e
	ld hl,0012ch		;6491
	call espera_hl		;6494
	ld a,(053aeh)		;6497   ; una vida
	dec a			;649a
	ld (053aeh),a		;649b   ; vidas
	jp nz,otra_vez_control		;649e   ; otra vez desde cero
	jp prueba_acabada		;64a1
cuenta_toque:
	ld a,(05529h)		;64a4   ; los que hacen falta
	ld c,a			;64a7
	ld a,(05feeh)		;64a8   ; uno mas
	inc a			;64ab
	ld (05feeh),a		;64ac   ; aciertos
	cp c			;64af
	jp c,toque_siguiente		;64b0   ; aun no
	call escribe_aciertos		;64b3   ; ya los lleva
	ld a,00eh		;64b6   ; la pose de celebrarlo
	ld (0674bh),a		;64b8   ; pose
	ld hl,(052a9h)		;64bb   ; camara y
	ld (0c9d2h),hl		;64be   ; p1
	ld hl,(052abh)		;64c1   ; camara x
	ld (0c9d4h),hl		;64c4   ; p2
	call monta_campo		;64c7
	call pinta_michel		;64ca
	call vuelca_campo		;64cd
	call suena_superada		;64d0   ; el rugido
	jp prueba_acabada		;64d3
elige_lado:		; Al azar: a un lado u otro
	push af			;64d6
sin_ceros:
	call azar		;64d7   ; al azar
	and 003h		;64da   ; de 1 a 3
	jr z,sin_ceros		;64dc
	sub 002h		;64de   ; de -1 a 1
	ld l,a			;64e0
	ld (066a2h),a		;64e1   ; hacia donde
	pop af			;64e4
	push af			;64e5
	add a,l			;64e6   ; el sitio de al lado
	cp 004h		;64e7   ; el 4 es la cabeza
	jp m,fin_elige_lado		;64e9
	cp 005h		;64ec
	jp p,fin_elige_lado		;64ee
otra_vez_al_azar:
	call azar		;64f1   ; al azar otra vez
	and 003h		;64f4
	jr z,otra_vez_al_azar		;64f6
	sub 002h		;64f8
	ld l,a			;64fa
	ld (066a2h),a		;64fb   ; hacia donde
fin_elige_lado:
	pop af			;64fe
	ret			;64ff

; ----------------------------------------------------------------------
; DATOS marcha_de_los_toques
;   0x6500..0x6504  (4 bytes)
DATA_marcha_de_los_toques:
	defb 000h,000h,000h,000h	; 6500

; ======================================================================
; CODIGO 0x6504..0x6597  (147 bytes)
; ======================================================================


mira_la_pose:
	ld a,(0659ch)		;6504   ; acaba de tocar?
	and a			;6507
	jr z,lee_mando_de_toque		;6508   ; si espera toque es 0
	dec a			;650a
	ld (0659ch),a		;650b   ; espera toque
	jp la_aguanta		;650e
lee_mando_de_toque:		; Hay que soltar para cambiar
	ld hl,(0506dh)		;6511   ; lo que habia antes
	ld (0659ah),hl		;6514   ; mandos de antes
	ld hl,(0412eh)		;6517   ; los mandos
	call lee_mandos		;651a
	ld (0506dh),de		;651d   ; mandos
	ld a,(0659ah)		;6521   ; mandos de antes
	ld l,a			;6524
	ld a,e			;6525
	and 01fh		;6526
	ld c,a			;6528
	jp z,ninguna_pose		;6529   ; nada pulsado
	ld a,l			;652c
	and 01fh		;652d
	jr z,pose_del_mando		;652f
	cp c			;6531
	jp z,la_aguanta		;6532   ; lo mismo que antes: no cuenta otra vez
pose_del_mando:
	ld a,(06675h)		;6535   ; en que mano va
	ld e,a			;6538
	ld b,000h		;6539
	ld hl,09730h		;653b   ; la pose de ese mando
	add hl,bc			;653e
	ld a,(hl)			;653f
	ld (06597h),a		;6540   ; pose pedida
	ld c,a			;6543
	cp 001h		;6544   ; abajo: segun donde haga falta
	jr nz,si_es_la_7		;6546
	ld a,(0666fh)		;6548   ; pose necesaria
	ld c,00ch		;654b   ; la 12
	cp c			;654d
	jr z,pose_segun_lado		;654e   ; si pose necesaria es 12
	ld c,00dh		;6550   ; o la 13
	cp c			;6552
	jr nz,ponla		;6553   ; si pose necesaria no es 13
pose_segun_lado:
	ld a,c			;6555
	ld (06597h),a		;6556   ; pose pedida
	jr ponla		;6559
si_es_la_7:
	cp 007h		;655b   ; la 7 solo hacia un lado
	jr nz,si_es_la_3		;655d
	bit 0,e		;655f
	jr nz,pose_segun_lado		;6561
	ld c,005h		;6563
	jr pose_segun_lado		;6565
si_es_la_3:
	cp 003h		;6567   ; la 3, o la 2 del otro
	jr nz,ponla		;6569
	bit 0,e		;656b
	jr nz,pose_segun_lado		;656d
	ld a,002h		;656f
	ld (06597h),a		;6571   ; pose pedida
ponla:
	ld a,(06597h)		;6574   ; pose pedida
	ld (0674bh),a		;6577   ; pose
	ld a,(06599h)		;657a   ; cuadros que dura
	ld (06598h),a		;657d   ; aguanta
la_aguanta:
	ld a,(06598h)		;6580   ; aun la aguanta?
	and a			;6583
	jr nz,L_6592		;6584   ; si aguanta no es 0
ninguna_pose:
	xor a			;6586
	ld (0674bh),a		;6587   ; de pie
	xor a			;658a
	ld (0506dh),a		;658b   ; mandos
	ld (0674bh),a		;658e   ; pose
	inc a			;6591   ; un cuadro menos
L_6592:
	dec a			;6592
fin_pose:
	ld (06598h),a		;6593   ; aguanta
	ret			;6596

; ----------------------------------------------------------------------
; DATOS estado_de_la_pose
;   0x6597..0x659d  (6 bytes)
DATA_estado_de_la_pose:
	defb 000h,000h,007h,000h,000h,000h	; 6597

; ======================================================================
; CODIGO 0x659d..0x666f  (210 bytes)
; ======================================================================


balon_de_toques:		; Su sitio en cada cuadro, de la lista del recorrido
	ld a,(052afh)		;659d   ; gira solo si no va cayendo
	and a			;65a0
	jr nz,busca_recorrido		;65a1   ; si rebote no es 0
	ld a,(052a8h)		;65a3   ; estado balon
	inc a			;65a6
	cp 003h		;65a7   ; tres dibujos
	jr c,gira_el_balon		;65a9   ; si estado balon + 1 < 3
	xor a			;65ab
gira_el_balon:
	ld (052a8h),a		;65ac   ; estado balon
busca_recorrido:
	ld a,(06671h)		;65af   ; adonde va
	ld c,a			;65b2
	ld b,000h		;65b3
	push bc			;65b5
	ld hl,0afaeh		;65b6   ; que pose hara falta
	add hl,bc			;65b9
	ld a,(hl)			;65ba
	ld (0666fh),a		;65bb   ; pose necesaria
	pop bc			;65be
	ld a,(06670h)		;65bf   ; de donde viene
	dec a			;65c2
	ld l,a			;65c3
	ld h,000h		;65c4
	add hl,hl			;65c6   ; ocho sitios por fila
	add hl,hl			;65c7
	add hl,hl			;65c8
	add hl,bc			;65c9
	add hl,hl			;65ca
	ld bc,0afb6h		;65cb   ; la tabla
	add hl,bc			;65ce
	ld c,(hl)			;65cf
	inc hl			;65d0
	ld b,(hl)			;65d1
	push bc			;65d2
	pop ix		;65d3
punto_del_recorrido:
	ld a,(06676h)		;65d5   ; adelante o atras
	ld c,a			;65d8
	ld a,(06673h)		;65d9   ; paso del vuelo
	ld (065eah),a		;65dc   ; a los ld de abajo
	inc a			;65df
	ld (065edh),a		;65e0   ; cambia la instruccion de 0x65EB
	dec a			;65e3
	add a,c			;65e4
	ld (06673h),a		;65e5   ; paso del vuelo
	ld l,(ix+000h)		;65e8   ; la linea y la columna
	ld e,(ix+001h)		;65eb   ; lo escribe 0x65E0
	ld a,l			;65ee
	cp 0ffh		;65ef   ; fin de este trozo
	jr z,fin_del_recorrido		;65f1   ; un 255: se acaba el recorrido
	ld a,e			;65f3
	and a			;65f4
	jr nz,con_lado		;65f5   ; si la columna no es 0
	ld a,(0afa2h)		;65f7   ; un 0: la columna se queda o vuelve al medio
	ld e,a			;65fa
	cp 023h		;65fb
	jr z,con_lado		;65fd   ; si toque x es 35
	inc e			;65ff
	jp nc,con_lado		;6600   ; si toque x >= 35
	dec e			;6603
	dec e			;6604
	ld a,e			;6605
	and a			;6606
	jp p,con_lado		;6607
	ld e,000h		;660a
con_lado:
	xor a			;660c
	bit 7,e		;660d   ; el bit 7: del otro lado
	jr z,L_6615		;660f
	res 7,e		;6611
	ld a,001h		;6613
L_6615:
	ld (06674h),a		;6615   ; en la otra mano
pon_el_punto:
	ld h,000h		;6618
	ld (0afa0h),hl		;661a   ; la linea
	ld a,(06675h)		;661d   ; al reves
	and a			;6620
	jr nz,del_otro_lado		;6621   ; si al reves no es 0
	ld d,000h		;6623
	ld (0afa2h),de		;6625   ; y la columna
L_6629:
	ld a,(06672h)		;6629   ; cuadros vuelo
	inc a			;662c   ; un cuadro mas
	ld (06672h),a		;662d   ; cuadros vuelo
	ret			;6630
del_otro_lado:
	ld a,023h		;6631   ; del otro lado se resta de 70
	sub e			;6633
	ld l,a			;6634
	ld a,023h		;6635
	add a,l			;6637
	ld l,a			;6638
	ld h,000h		;6639
	ld (0afa2h),hl		;663b   ; toque x
	jr L_6629		;663e
fin_del_recorrido:
	ld a,e			;6640
	cp 0ffh		;6641   ; 255: se acabo
	jr z,ahora_baja		;6643
	cp 000h		;6645   ; 0: hacia atras
	jr z,ahora_al_reves		;6647
	cp 0c8h		;6649   ; 200: del otro lado
	jr z,desde_el_principio		;664b
	jr punto_del_recorrido		;664d
ahora_baja:
	ld a,0feh		;664f   ; dos atras cada vez
	ld (06676h),a		;6651   ; de dos en dos
	ld c,a			;6654
	ld a,(06673h)		;6655   ; paso del vuelo
	add a,c			;6658
	ld (06673h),a		;6659   ; paso del vuelo
	jp punto_del_recorrido		;665c
ahora_al_reves:
	ld a,001h		;665f
	ld (06675h),a		;6661   ; al reves
	jp punto_del_recorrido		;6664
desde_el_principio:
	xor a			;6667
	ld (06672h),a		;6668   ; cuadros vuelo
	ld (06673h),a		;666b   ; paso del vuelo
	ret			;666e

; ----------------------------------------------------------------------
; DATOS estado_del_toque
;   0x666f..0x6677  (8 bytes)
DATA_estado_del_toque:
	defb 000h,004h,001h,000h,000h,000h,000h,002h	; 666f  ........

; ======================================================================
; CODIGO 0x6677..0x66a2  (43 bytes)
; ======================================================================


pinta_flechas:		; Izquierda, derecha o las dos apagadas
	ld a,(066a2h)		;6677   ; -1, 0 o 1
	ld bc,00000h		;667a
	and a			;667d
	jr z,L_6689		;667e   ; si hacia donde es 0
	ld bc,00004h		;6680   ; a la derecha
	jp p,L_6689		;6683
	ld bc,00300h		;6686   ; a la izquierda
L_6689:
	push bc			;6689
	ld a,b			;668a
	and a			;668b
	ld hl,00278h		;668c   ; la flecha de la izquierda
	call una_flecha		;668f
	pop bc			;6692
	ld a,c			;6693
	ld hl,00678h		;6694   ; y la de la derecha
una_flecha:
	and a			;6697
	jr z,L_669D		;6698
	jp enciende_dibujo		;669a
L_669D:
	ld a,003h		;669d   ; apagada
	jp apaga_dibujo		;669f

; ----------------------------------------------------------------------
; DATOS lado_encendido
;   0x66a2..0x66a3  (1 bytes)
DATA_lado_encendido:
	defb 000h	; 66a2

; ======================================================================
; CODIGO 0x66a3..0x674b  (168 bytes)
; ======================================================================


pinta_michel:		; El jugador, a trozos, segun la pose
	ld hl,09750h		;66a3
	ld a,(0674bh)		;66a6   ; la pose
	add a,a			;66a9
	ld c,a			;66aa
	ld b,000h		;66ab
	add hl,bc			;66ad
	ld c,(hl)			;66ae
	inc hl			;66af
	ld b,(hl)			;66b0
	ld (0674ch),bc		;66b1   ; dibujo de pose
	push bc			;66b5
	pop ix		;66b6
	ld a,(ix+000h)		;66b8   ; cuantos trozos
	ld de,00006h		;66bb   ; detras van los trozos
	add ix,de		;66be
	ld b,a			;66c0
	call pinta_trozos		;66c1
	ret			;66c4
pinta_balon_de_toques:
	ld hl,(0afa2h)		;66c5   ; la sombra, en la columna del balon
	ld (0afaah),hl		;66c8   ; sombra toque x
	ld a,(0afa0h)		;66cb   ; alto, la sombra en la linea 128
	cp 063h		;66ce
	ld hl,00080h		;66d0
	jr c,L_66D8		;66d3   ; si toque y < 99
	ld hl,00084h		;66d5   ; bajo, en la 132
L_66D8:
	ld (0afa8h),hl		;66d8   ; sombra toque y
	ld ix,0afa6h		;66db   ; la sombra
	ld b,001h		;66df
	call pinta_fichas_ix		;66e1
	ld ix,0af9eh		;66e4   ; el balon
	ld a,(052a8h)		;66e8   ; estado balon
	add a,01ch		;66eb   ; uno de los tres dibujos
	ld (ix+000h),a		;66ed   ; su dibujo
	ld b,001h		;66f0
	jp pinta_fichas_ix		;66f2
pinta_trozos:
	push bc			;66f5
	bit 7,(ix+001h)		;66f6   ; se ve?
	jr z,L_6742		;66fa   ; si el bit 7 de sus marcas es 0
	ld l,(ix+002h)		;66fc   ; su linea
	ld h,(ix+003h)		;66ff   ; su linea, el byte alto
	ld iy,(0674ch)		;6702   ; dibujo de pose
	ld e,(iy+002h)		;6706   ; mas la del jugador
	ld d,(iy+003h)		;6709
	add hl,de			;670c
	ld (0c9d2h),hl		;670d   ; p1
	ld l,(ix+004h)		;6710   ; su columna
	ld h,(ix+005h)		;6713   ; su columna, el byte alto
	ld e,(iy+004h)		;6716
	ld d,(iy+005h)		;6719
	add hl,de			;671c
	ld (0c9d4h),hl		;671d   ; p2
	ld a,(ix+000h)		;6720   ; su dibujo
	ld l,a			;6723
	ld h,000h		;6724
	add hl,hl			;6726
	ld bc,09ea2h		;6727
	add hl,bc			;672a
	ld e,(hl)			;672b
	inc hl			;672c
	ld d,(hl)			;672d
	ld hl,09ee4h		;672e
	add hl,de			;6731
	ld (0c9d6h),hl		;6732   ; p3
	ld hl,00000h		;6735   ; del derecho
	ld (0c9d8h),hl		;6738   ; p4
	push ix		;673b
	call pinta_dibujo		;673d
	pop ix		;6740
L_6742:
	ld bc,00008h		;6742   ; ocho bytes por trozo
	add ix,bc		;6745
	pop bc			;6747
	djnz pinta_trozos		;6748
	ret			;674a

; ----------------------------------------------------------------------
; DATOS pose_actual
;   0x674b..0x674e  (3 bytes)
DATA_pose_actual:
	defb 000h,070h,097h	; 674b

; ======================================================================
; CODIGO 0x674e..0x68bd  (367 bytes)
; ======================================================================


prepara_control:
	ld hl,0b636h		;674e   ; el mapa
	ld (0c9d2h),hl		;6751   ; p1
	ld hl,08ef2h		;6754   ; las fichas
	ld (0c9d4h),hl		;6757   ; p2
	ld a,00ah		;675a   ; diez de ancho
	ld (0c9d6h),a		;675c   ; p3
	ld a,001h		;675f
	ld (0c9dah),a		;6761   ; p5
	call prepara_campo		;6764
	ld hl,09ea2h		;6767   ; los dibujos, en las rutinas que los usan
	ld (050fdh),hl		;676a   ; cambia la instruccion de 0x50FC
	ld hl,09ee4h		;676d
	ld (05104h),hl		;6770   ; cambia la instruccion de 0x5103
	ld hl,09ea2h		;6773
	ld (0518bh),hl		;6776   ; cambia la instruccion de 0x518A
	ld hl,09ee4h		;6779
	ld (05192h),hl		;677c   ; cambia la instruccion de 0x5191
	ld hl,00001h		;677f   ; la camara
	ld (052a9h),hl		;6782   ; camara y
	ld hl,00000h		;6785
	ld (052abh),hl		;6788   ; camara x
	xor a			;678b   ; de pie
	ld (0674bh),a		;678c   ; pose
	ld (05feeh),a		;678f   ; aciertos
	call pinta_pantalla_de_prueba		;6792   ; el marco
	ld hl,(052a9h)		;6795   ; camara y
	ld (0c9d2h),hl		;6798   ; p1
	ld hl,(052abh)		;679b   ; camara x
	ld (0c9d4h),hl		;679e   ; p2
	call monta_campo		;67a1   ; el campo
	call pinta_michel		;67a4   ; el jugador
	call vuelca_campo		;67a7   ; a la pantalla
	ret			;67aa
ajustes_control:		; Toques que hacen falta, ritmo de salida y cuadros que dura cada pose
	ld a,(053adh)		;67ab   ; dificultad
	ld c,004h		;67ae   ; dificultad 3: 35, y mas deprisa
	ld hl,0000fh		;67b0
	ld b,023h		;67b3
	cp 003h		;67b5
	jr z,pone_ajustes_control		;67b7   ; si dificultad es 3
	ld c,005h		;67b9   ; dificultad 2: 30
	ld hl,00019h		;67bb
	ld b,01eh		;67be
	cp 002h		;67c0
	jr z,pone_ajustes_control		;67c2   ; si dificultad es 2
	ld c,007h		;67c4   ; dificultad 1: 25
	ld hl,00023h		;67c6
	ld b,019h		;67c9
pone_ajustes_control:
	ld (0633dh),hl		;67cb   ; al ld de 0x633C
	ld a,c			;67ce
	ld (06599h),a		;67cf   ; los cuadros de cada pose
	ld a,b			;67d2
	ld (05529h),a		;67d3   ; y los toques
	ret			;67d6

; ----------------------------------------------------------------------
; ===== PRUEBA 5: PENALTIS =====
; Visto desde detras del que tira. Se elige uno de cinco sitios de la porteria con izquierda y derecha y la potencia con una aguja que
; va y viene; el portero se balancea.
; ----------------------------------------------------------------------
penaltis:
	call arranque_maquina		;67d7   ; la pila y la interrupcion
	call ajustes_penaltis		;67da   ; los ajustes de esta dificultad
	ld a,(05529h)		;67dd   ; hacen falta
	call arranque_maquina		;67e0
	xor a			;67e3
	ld (06c69h),a		;67e4   ; la aguja, a cero
otra_tanda_de_penaltis:
	xor a			;67e7
	ld (05feeh),a		;67e8   ; ningun gol
	ld a,00ah		;67eb   ; diez penaltis
	ld (053afh),a		;67ed   ; intentos
	call prepara_penalti		;67f0   ; el campo
	ld a,(06c69h)		;67f3   ; potencia
	ld (06c6ah),a		;67f6   ; potencia antes
	ld e,000h		;67f9   ; fuera la marca de la aguja
	call pinta_marca_de_aguja		;67fb
	xor a			;67fe
	ld (06c69h),a		;67ff   ; potencia
	ld a,(06c6bh)		;6802   ; velocidad barra
	and a			;6805
	jp p,L_680E		;6806   ; que empiece hacia arriba
	neg		;6809
	ld (06c6bh),a		;680b   ; velocidad barra
L_680E:
	call ensenia_vidas		;680e   ; las vidas
otro_penalti:
	ld a,004h		;6811   ; el portero, a los cuatro cuadros
	ld (06b6dh),a		;6813   ; cuenta portero
	ld a,(06c3eh)		;6816   ; el tiempo
	ld (06c3dh),a		;6819   ; tiempo
	call prepara_penalti		;681c   ; el campo otra vez
	call ensenia_intentos		;681f   ; los penaltis que quedan
	call suena_silbato		;6822   ; el silbato
bucle_penaltis:
	call apunta_penalti		;6825   ; a que lado
	call mueve_penalti		;6828   ; aguja, balon y portero
	ld hl,(052a9h)		;682b   ; camara y
	ld (0c9d2h),hl		;682e   ; p1
	ld hl,(052abh)		;6831   ; camara x
	ld (0c9d4h),hl		;6834   ; p2
	call monta_campo		;6837   ; el campo
	call pinta_penalti		;683a   ; el portero, el balon y su sombra
	call vuelca_campo		;683d
	call marcador_penalti		;6840   ; el tiempo y la aguja
	call pausa_de_prueba		;6843
	ld hl,(0412eh)		;6846   ; el boton
	call lee_mandos		;6849
	bit 4,e		;684c
	jp nz,tira_el_penalti		;684e
	ld a,(0506dh)		;6851   ; mandos
	bit 4,a		;6854
	jp nz,tira_el_penalti		;6856   ; si el bit 4 de mandos es 1
	ld a,(06c3fh)		;6859   ; el tiempo, de diez en diez cuadros
	inc a			;685c
	ld (06c3fh),a		;685d   ; decimas
	cp 00ah		;6860   ; diez
	jr c,bucle_penaltis		;6862   ; si decimas + 1 < 10
	xor a			;6864
	ld (06c3fh),a		;6865   ; decimas
	ld a,(06c3dh)		;6868   ; uno menos
	dec a			;686b
	ld (06c3dh),a		;686c   ; tiempo
	jp p,bucle_penaltis		;686f
se_acabo_el_tiempo:		; Tira solo
	xor a			;6872
	ld (06c3dh),a		;6873   ; a cero
	ld (066a2h),a		;6876   ; hacia donde
tira_el_penalti:
	call suena_golpe		;6879   ; el golpe
	call adonde_va_el_portero		;687c   ; el vuelo y la estirada
	ld a,(06a75h)		;687f   ; gol?
	and a			;6882
	jr z,penalti_siguiente		;6883   ; si es gol es 0
	ld a,(05feeh)		;6885   ; uno mas
	inc a			;6888
	ld (05feeh),a		;6889   ; aciertos
penalti_siguiente:
	call escribe_aciertos		;688c
	ld hl,007d0h		;688f   ; dos segundos y medio
	call espera_hl		;6892
	ld a,(053afh)		;6895   ; los penaltis
	dec a			;6898
	ld (053afh),a		;6899   ; intentos
	jp nz,otro_penalti		;689c   ; si intentos - 1 no es 0
fin_de_los_penaltis:
	ld a,(05529h)		;689f   ; los que hacen falta
	ld c,a			;68a2
	ld a,(05feeh)		;68a3   ; aciertos
	cp c			;68a6
	jp nc,penaltis_superados		;68a7   ; si aciertos >= hacen falta
	ld a,(053aeh)		;68aa   ; una vida menos
	dec a			;68ad
	ld (053aeh),a		;68ae   ; vidas
	jp nz,otra_tanda_de_penaltis		;68b1   ; otros diez
	jp prueba_acabada		;68b4
penaltis_superados:
	call suena_superada		;68b7   ; el rugido
	jp prueba_acabada		;68ba

; ----------------------------------------------------------------------
; DATOS sin_llamar_68bd: Un salto que no usa nadie
;   0x68bd..0x68c0  (3 bytes)
DATA_sin_llamar_68bd:
	defb 0c3h,08ch,068h	; 68bd

; ======================================================================
; CODIGO 0x68c0..0x6a74  (436 bytes)
; ======================================================================


tira_el_companero:		; El remate de las otras pruebas: la potencia al azar y el sitio segun donde este el portero
	call azar		;68c0   ; la potencia, de 16 a 47
	and 01fh		;68c3
	add a,010h		;68c5
	ld (06c69h),a		;68c7   ; potencia
	xor a			;68ca
	ld (06c27h),a		;68cb   ; cuadro tiro
	ld a,(0b536h)		;68ce   ; la columna del portero
	ld c,000h		;68d1
	ld b,004h		;68d3
	cp 023h		;68d5   ; segun donde este...
	jr c,L_68F3		;68d7   ; si portero x < 35
	ld c,001h		;68d9
	ld b,003h		;68db
	cp 026h		;68dd
	jr c,L_68F3		;68df   ; si portero x < 38
	ld c,001h		;68e1
	ld b,002h		;68e3
	jr z,L_68F3		;68e5   ; si portero x es 38
	ld c,003h		;68e7
	ld b,002h		;68e9
	cp 029h		;68eb
	jr c,L_68F3		;68ed   ; si portero x < 41
	ld c,004h		;68ef
	ld b,000h		;68f1
L_68F3:
	ld a,b			;68f3
	ld (06ad9h),a		;68f4   ; ...el tiro va al otro lado
	ld a,c			;68f7
	ld (06a74h),a		;68f8   ; y el se tira aqui
	jr vuela_el_tiro		;68fb
adonde_va_el_portero:
	ld a,(06ad9h)		;68fd   ; adonde va el tiro
	ld b,a			;6900
	cp 002h		;6901   ; al centro: una de cada dos veces, se queda quieto
	jr nz,segun_se_balancea		;6903   ; si lado del tiro no es 2
	call azar		;6905   ; a cara o cruz
	and 001h		;6908
	jr z,segun_se_balancea		;690a
	xor a			;690c
	ld (066a2h),a		;690d   ; se queda en medio
segun_se_balancea:
	ld a,(066a2h)		;6910   ; se tira hacia donde se estaba moviendo
	add a,a			;6913   ; por dos
	add a,002h		;6914   ; mas 2: el 0, el 2 o el 4
	ld e,a			;6916
	cp 002h		;6917
	jr z,sin_llamar_adivina		;6919   ; si hacia donde + hacia donde + 2 es 2
	jr c,si_iba_a_la_izquierda		;691b   ; si hacia donde + hacia donde + 2 < 2
	ld a,b			;691d
	cp 003h		;691e
	jr c,ya_se_donde		;6920   ; un tiro no muy a la derecha: se queda corto
	ld e,b			;6922
	jr ya_se_donde		;6923
si_iba_a_la_izquierda:
	ld a,b			;6925
	cp 002h		;6926   ; lo mismo al otro lado
	jr nc,ya_se_donde		;6928
	ld e,b			;692a
ya_se_donde:
	ld a,e			;692b
	ld (06a74h),a		;692c   ; ese es su lado
	jr vuela_el_tiro		;692f
sin_llamar_adivina:
	ld a,(06ad9h)		;6931   ; lado del tiro
	ld (06a74h),a		;6934   ; lado portero
vuela_el_tiro:
	ld a,000h		;6937   ; el tiro suena
	ld hl,09613h		;6939
	ld d,00ah		;693c
	call suena		;693e
cuadro_del_tiro:
	ld a,(06c27h)		;6941   ; un cuadro mas
	inc a			;6944
	ld (06c27h),a		;6945   ; cuadro tiro
	call portero_y_tiro		;6948   ; el portero y el balon
	ld hl,(052a9h)		;694b   ; camara y
	ld (0c9d2h),hl		;694e   ; p1
	ld hl,(052abh)		;6951   ; camara x
	ld (0c9d4h),hl		;6954   ; p2
	call monta_campo		;6957   ; el campo
	call pinta_penalti		;695a   ; y ellos encima
	call vuelca_campo		;695d
	ld a,(04130h)		;6960   ; esto no pasa nunca: las pruebas van de 0 a 4
	cp 005h		;6963
	call z,marcador_penalti		;6965   ; si prueba es 5
	ld a,(06c27h)		;6968   ; cuadro tiro
	cp 00bh		;696b   ; once cuadros
	jr nz,cuadro_del_tiro		;696d   ; si cuadro tiro no es 11
	ld a,(06a75h)		;696f   ; gol?
	and a			;6972
	jr z,L_698F		;6973   ; si es gol es 0
	ld hl,(052a9h)		;6975   ; camara y
	ld (0c9d2h),hl		;6978   ; p1
	ld hl,(052abh)		;697b   ; camara x
	ld (0c9d4h),hl		;697e   ; p2
	call monta_campo		;6981
	ld a,03ah		;6984   ; el balon, en la red
	ld (0b5ceh),a		;6986   ; balon penalti y
	call pinta_penalti		;6989
	call vuelca_campo		;698c
L_698F:
	ld a,(06a75h)		;698f   ; y el rugido
	and a			;6992
	call nz,suena_superada		;6993   ; si es gol no es 0
portero_en_pie:
	xor a			;6996
	ld (06c26h),a		;6997   ; el portero, de pie
	ld hl,0002ah		;699a   ; y en su sitio
	ld (0b5c0h),hl		;699d   ; portero penalti y
	ld hl,00020h		;69a0
	ld (0b5c2h),hl		;69a3   ; portero penalti x
	ret			;69a6
portero_y_tiro:
	call estirada_del_portero		;69a7   ; el portero
	ld a,(06c27h)		;69aa   ; hasta el cuadro 8, el balon vuela
	cp 009h		;69ad
	jr nc,L_69B5		;69af   ; si cuadro tiro >= 9
	call balon_del_penalti		;69b1
	ret			;69b4
L_69B5:
	jr nz,L_69CB		;69b5
suena_la_parada:
	ld a,(06a75h)		;69b7   ; si es gol, no suena
	and a			;69ba
	jr nz,L_69CB		;69bb   ; si es gol no es 0
	ld a,(06a77h)		;69bd   ; lo tiene
	and a			;69c0
	ld a,000h		;69c1
	ld hl,09604h		;69c3   ; el balon en las manos
	ld d,005h		;69c6
	call nz,suena		;69c8   ; si sale no es 0
L_69CB:
	ret			;69cb
estirada_del_portero:		; 0x9A25: por potencia, por lado y cuadro a cuadro: linea, columna, dibujo y si para
	ld a,(06c69h)		;69cc   ; potencia
	srl a		;69cf   ; la potencia de cuatro en cuatro, por palabras
	res 0,a		;69d1
	ld l,a			;69d3
	ld h,000h		;69d4
	ld bc,09a25h		;69d6   ; la tabla
	add hl,bc			;69d9
	ld e,(hl)			;69da
	inc hl			;69db
	ld d,(hl)			;69dc
	ld a,(06a74h)		;69dd   ; 48 bytes por cada uno de los cinco lados
	inc a			;69e0
	ld hl,0ffd0h		;69e1
	ld bc,00030h		;69e4   ; 48 bytes mas por lado
busca_su_lado:
	add hl,bc			;69e7
	dec a			;69e8
	jr nz,busca_su_lado		;69e9
	add hl,de			;69eb   ; la lista de esa potencia
	ld a,(06c27h)		;69ec   ; cuatro por cuadro
	add a,a			;69ef
	add a,a			;69f0
	ld c,a			;69f1
	ld b,000h		;69f2
	add hl,bc			;69f4
	push hl			;69f5
	pop iy		;69f6
	ld ix,0b5beh		;69f8   ; el portero
	ld d,(iy+000h)		;69fc   ; su linea
	ld (ix+002h),d		;69ff   ; su linea
	ld e,(iy+001h)		;6a02   ; su columna
	ld (ix+004h),e		;6a05   ; su columna
	ld c,(iy+002h)		;6a08   ; su pose
	ld a,c			;6a0b
	ld (06c26h),a		;6a0c   ; pose portero
	add a,021h		;6a0f
	ld (ix+000h),a		;6a11   ; su dibujo
	ld a,(iy+003h)		;6a14   ; el cuarto byte
	ld (06a77h),a		;6a17   ; 0; 1, el balon pasa; 2, lo toca si va a su lado
	and a			;6a1a   ; nada
	jr z,tiro_sin_parar		;6a1b
	ld b,a			;6a1d
	ld a,001h		;6a1e   ; de momento, gol
	ld (06a75h),a		;6a20   ; es gol
	ld a,b			;6a23
	cp 002h		;6a24   ; un 2: no llega
	jr nz,puede_pararlo		;6a26
	jr sigue_el_tiro		;6a28
tiro_sin_parar:
	ld a,(06c27h)		;6a2a   ; cuadro tiro
	cp 00ah		;6a2d   ; los dos ultimos cuadros
	ret c			;6a2f   ; si cuadro tiro < 10
	ld a,0ffh		;6a30   ; el balon ya no se ve
	ld (0b5ceh),a		;6a32   ; balon penalti y
	ret			;6a35
puede_pararlo:
	ld a,(06a74h)		;6a36   ; adonde se ha tirado
	ld l,a			;6a39   ; si se ha tirado al lado del tiro, lo para
	ld a,(06ad9h)		;6a3a   ; y adonde va el tiro
	cp l			;6a3d
	jr nz,sigue_el_tiro		;6a3e   ; si lado del tiro no es lado portero
	ld ix,0b5cch		;6a40   ; el balon, en sus manos
	sla c		;6a44
	ld b,000h		;6a46
	ld hl,09a0bh		;6a48   ; el sitio de las manos en esa pose
	add hl,bc			;6a4b
	ld a,(hl)			;6a4c
	add a,d			;6a4d
	ld (ix+002h),a		;6a4e   ; su linea
	inc hl			;6a51
	ld a,(hl)			;6a52
	add a,e			;6a53
	ld (ix+004h),a		;6a54   ; su columna
	xor a			;6a57   ; parado
	ld (06a75h),a		;6a58   ; es gol
	ret			;6a5b
sigue_el_tiro:
	xor a			;6a5c   ; sigue
	ld (06a77h),a		;6a5d   ; sale
	ld a,(06c27h)		;6a60   ; cuadro tiro
	cp 00ah		;6a63   ; los dos ultimos cuadros
	ret c			;6a65   ; si cuadro tiro < 10
	jr nz,detras_de_la_red		;6a66   ; si cuadro tiro no es 10
	ld a,03ah		;6a68   ; la linea del fondo
	ld (0b5ceh),a		;6a6a   ; balon penalti y
	ret			;6a6d
detras_de_la_red:
	ld a,032h		;6a6e
	ld (0b5ceh),a		;6a70   ; balon penalti y
	ret			;6a73

; ----------------------------------------------------------------------
; DATOS marcha_del_tiro: Lado del portero, si es gol y si sale
;   0x6a74..0x6a78  (4 bytes)
DATA_marcha_del_tiro:
	defb 000h,000h,000h,000h	; 6a74

; ======================================================================
; CODIGO 0x6a78..0x6ad9  (97 bytes)
; ======================================================================


apunta_penalti:		; La camara y el sitio al que se tira van juntos
	ld hl,(0412eh)		;6a78   ; los mandos
	call lee_mandos		;6a7b
	ld (0506dh),de		;6a7e   ; mandos
	ld a,e			;6a82
	and 00fh		;6a83   ; ninguno
	jr z,al_soltar		;6a85
	and 00ch		;6a87   ; izquierda o derecha
	jr z,al_soltar		;6a89
	bit 2,a		;6a8b
	jr nz,apunta_al_otro		;6a8d
	ld a,(06ad9h)		;6a8f   ; a la izquierda
	cp 004h		;6a92   ; ya esta en el ultimo
	jr nc,L_6AD8		;6a94   ; si lado del tiro >= 4
	ld a,(052abh)		;6a96   ; la camara tambien se mueve
	ld b,002h		;6a99
	jr suma_lado		;6a9b
apunta_al_otro:
	ld a,(06ad9h)		;6a9d   ; lado del tiro
	and a			;6aa0
	jr z,L_6AD8		;6aa1   ; ya esta en el primero
	ld a,(052abh)		;6aa3   ; camara x
	ld b,0feh		;6aa6
	jr suma_lado		;6aa8
al_soltar:		; El mando de lado vuelve solo al centro... arriba o abajo
	ld a,(052abh)		;6aaa   ; camara x
	cp 004h		;6aad   ; en medio?
	jr z,L_6AD8		;6aaf   ; si camara x es 4
	ld b,002h		;6ab1   ; de dos en dos hacia el medio
	jr c,suma_lado		;6ab3   ; si camara x < 4
	ld b,0feh		;6ab5
suma_lado:
	add a,b			;6ab7
	ld c,000h		;6ab8   ; de la camara, de 0 a 8, sale el sitio
	jr z,guarda_lado		;6aba
	ld c,001h		;6abc
	cp 004h		;6abe
	jp c,guarda_lado		;6ac0
	ld c,002h		;6ac3
	jr z,guarda_lado		;6ac5
	ld c,003h		;6ac7
	cp 008h		;6ac9
	jr c,guarda_lado		;6acb
	ld c,004h		;6acd
	ld a,008h		;6acf   ; no pasa de 8
guarda_lado:
	ld (052abh),a		;6ad1   ; camara x
	ld a,c			;6ad4
	ld (06ad9h),a		;6ad5   ; lado del tiro
L_6AD8:
	ret			;6ad8

; ----------------------------------------------------------------------
; DATOS lado_elegido: De 0, izquierda, a 4, derecha
;   0x6ad9..0x6ada  (1 bytes)
DATA_lado_elegido:
	defb 002h	; 6ad9

; ======================================================================
; CODIGO 0x6ada..0x6b6d  (147 bytes)
; ======================================================================


mueve_penalti:
	call mueve_aguja		;6ada   ; la aguja
	call balon_del_penalti		;6add   ; el balon
	call balancea_portero		;6ae0   ; el portero
	ret			;6ae3
balon_del_penalti:		; De 0x998E, la columna; de 0x99BB, la linea segun la potencia
	ld ix,0b5cch		;6ae4   ; el balon
	ld a,(06ad9h)		;6ae8   ; a que lado
	ld hl,0998eh		;6aeb
	ld c,a			;6aee   ; por nueve
	add a,a			;6aef
	add a,a			;6af0
	add a,a			;6af1
	add a,c			;6af2
	ld c,a			;6af3
	ld a,(06c27h)		;6af4   ; mas el cuadro
	add a,c			;6af7
	ld c,a			;6af8
	ld b,000h		;6af9
	add hl,bc			;6afb
	ld a,(hl)			;6afc
	ld (ix+004h),a		;6afd   ; su columna
	ld a,(06c69h)		;6b00   ; la potencia
	srl a		;6b03
	res 0,a		;6b05
	ld l,a			;6b07
	ld h,000h		;6b08
	ld bc,099bbh		;6b0a   ; la lista de lineas
	add hl,bc			;6b0d
	ld c,(hl)			;6b0e
	inc hl			;6b0f
	ld b,(hl)			;6b10
	ld hl,(06c27h)		;6b11   ; el cuadro
	ld h,000h		;6b14
	add hl,bc			;6b16
	ld a,(hl)			;6b17
	ld (ix+002h),a		;6b18   ; su linea
	ret			;6b1b
balancea_portero:		; Cada pocos cuadros elige lado
	ld a,(06b6dh)		;6b1c   ; cada tantos cuadros
	dec a			;6b1f
	ld (06b6dh),a		;6b20   ; cuenta portero
	jr nz,pose_del_portero		;6b23   ; si cuenta portero - 1 no es 0
	ld a,(06b6eh)		;6b25   ; los que tocan
	ld (06b6dh),a		;6b28   ; cuenta portero
	ld a,(066a2h)		;6b2b   ; ya iba a un lado: al medio
	and a			;6b2e
	jr z,elige_balanceo		;6b2f   ; si hacia donde es 0
	xor a			;6b31
	ld (066a2h),a		;6b32   ; hacia donde
	jr pose_del_portero		;6b35
elige_balanceo:
	push af			;6b37
	call azar		;6b38   ; -1, 0 o 1
	and 003h		;6b3b
	jr nz,L_6B41		;6b3d
	ld a,002h		;6b3f
L_6B41:
	sub 002h		;6b41
	ld l,a			;6b43
	pop af			;6b44
	cp l			;6b45   ; el mismo no
	jr z,elige_balanceo		;6b46
	ld a,l			;6b48
pone_balanceo:
	ld (066a2h),a		;6b49   ; hacia donde
	and a			;6b4c
	jr z,pose_del_portero		;6b4d
	ld a,(06b6eh)		;6b4f   ; de lado aguanta la mitad
	inc a			;6b52
	srl a		;6b53
	ld (06b6dh),a		;6b55   ; cuenta portero
pose_del_portero:
	ld a,(066a2h)		;6b58   ; hacia donde
	and a			;6b5b   ; quieto?
	jr z,portero_quieto		;6b5c   ; si hacia donde es 0
	ld a,(06c26h)		;6b5e   ; dos poses, una y otra
	inc a			;6b61
	and 001h		;6b62
	ld (06c26h),a		;6b64   ; pose portero
	ret			;6b67
portero_quieto:
	xor a			;6b68
	ld (06c26h),a		;6b69   ; de pie
	ret			;6b6c

; ----------------------------------------------------------------------
; DATOS ritmo_del_portero
;   0x6b6d..0x6b6f  (2 bytes)
DATA_ritmo_del_portero:
	defb 004h,00ch	; 6b6d

; ======================================================================
; CODIGO 0x6b6f..0x6c02  (147 bytes)
; ======================================================================


mueve_aguja:		; La potencia va y viene
	ld a,(06c6bh)		;6b6f   ; lo que anda
	ld c,a			;6b72
	ld a,(06c69h)		;6b73   ; la potencia
	ld (06c6ah),a		;6b76   ; potencia antes
	add a,c			;6b79
	ld (06c69h),a		;6b7a   ; potencia
	jr z,rebota_la_aguja		;6b7d   ; a 0 da la vuelta
	cp 030h		;6b7f   ; y a 48
	jr c,L_6B89		;6b81   ; si potencia + velocidad barra < 48
rebota_la_aguja:
	ld a,c			;6b83
	neg		;6b84   ; el otro sentido
	ld (06c6bh),a		;6b86   ; velocidad barra
L_6B89:
	ret			;6b89
pinta_penalti:
	ld ix,0b5a2h		;6b8a   ; la porteria
	ld (ix+001h),0c0h		;6b8e   ; sus marcas
	ld a,(0b5c2h)		;6b92   ; sigue al portero
	ld (ix+004h),a		;6b95   ; su columna
	ld b,001h		;6b98   ; la porteria
	call pinta_fichas_ix		;6b9a
	ld a,(0b5ceh)		;6b9d   ; fuera de la vista?
	and a			;6ba0
	jp m,pinta_portero_y_balon		;6ba1
	ld ix,0b5b0h		;6ba4   ; la sombra del balon
	ld (ix+001h),0c0h		;6ba8   ; sus marcas
	ld bc,(06c27h)		;6bac   ; cuadro tiro
	sla c		;6bb0
	ld b,000h		;6bb2
	ld hl,06c0eh		;6bb4   ; su dibujo y su linea
	add hl,bc			;6bb7
	ld a,(hl)			;6bb8
	ld (ix+000h),a		;6bb9   ; su dibujo
	inc hl			;6bbc
	ld a,(06a77h)		;6bbd   ; parado, se queda donde estaba
	and a			;6bc0
	jr nz,L_6BC7		;6bc1   ; si sale no es 0
	ld a,(hl)			;6bc3
	ld (ix+002h),a		;6bc4   ; su linea
L_6BC7:
	ld a,(0b5d0h)		;6bc7   ; la columna del balon
	ld (ix+004h),a		;6bca   ; su columna
	ld b,001h		;6bcd
	call pinta_fichas_ix		;6bcf
pinta_portero_y_balon:
	ld b,001h		;6bd2
	ld ix,0b5beh		;6bd4   ; el portero
	ld (ix+001h),0c0h		;6bd8   ; sus marcas
	ld a,(06c26h)		;6bdc   ; su pose
	add a,021h		;6bdf
	ld (ix+000h),a		;6be1   ; su dibujo
	call pinta_fichas_ix		;6be4
	ld ix,0b5cch		;6be7   ; y el balon
	ld (ix+001h),0c0h		;6beb   ; sus marcas
	ld bc,(06c27h)		;6bef   ; cuadro tiro
	ld b,000h		;6bf3
	ld hl,06c02h		;6bf5   ; mas pequenio cuanto mas lejos
	add hl,bc			;6bf8
	ld a,(hl)			;6bf9
	ld (ix+000h),a		;6bfa   ; su dibujo
	ld b,001h		;6bfd
	jp pinta_fichas_ix		;6bff

; ----------------------------------------------------------------------
; DATOS dibujos_del_balon: Del 32 al 29: cada vez mas pequenio, cuadro a
;   cuadro
;   0x6c02..0x6c0e  (12 bytes)
DATA_dibujos_del_balon:
	defb 020h,020h,020h,01fh,01fh,01fh,01eh,01eh,01eh,01dh,01dh,01dh	; 6c02     .........

; ----------------------------------------------------------------------
; DATOS sombra_del_balon: Dibujo y linea de la sombra en cada cuadro del tiro;
;   y detras, la pose del portero y el cuadro
;   0x6c0e..0x6c28  (26 bytes)
DATA_sombra_del_balon:
	defb 02eh,096h	; 6c0e
	defb 02eh,087h	; 6c10
	defb 02eh,079h	; 6c12
	defb 02fh,06eh	; 6c14
	defb 02fh,064h	; 6c16
	defb 02fh,05bh	; 6c18
	defb 030h,053h	; 6c1a
	defb 030h,04ch	; 6c1c
	defb 030h,046h	; 6c1e
	defb 031h,040h	; 6c20
	defb 031h,040h	; 6c22
	defb 031h,040h	; 6c24
	defb 000h,000h	; 6c26

; ======================================================================
; CODIGO 0x6c28..0x6c3d  (21 bytes)
; ======================================================================


marcador_penalti:
	call escribe_tiempo		;6c28   ; el tiempo
	call pinta_aguja		;6c2b   ; la aguja
	call pinta_flechas		;6c2e   ; las flechas del portero
	ret			;6c31
escribe_tiempo:
	ld a,(06c3dh)		;6c32   ; tiempo
	ld hl,01a02h		;6c35   ; linea 2, columna 26
	ld b,001h		;6c38
	jp escribe_dos_cifras		;6c3a

; ----------------------------------------------------------------------
; DATOS tiempo_del_tiro: Lo que queda, con lo que empieza y los cuadros
;   0x6c3d..0x6c40  (3 bytes)
DATA_tiempo_del_tiro:
	defb 000h,014h,000h	; 6c3d

; ======================================================================
; CODIGO 0x6c40..0x6c69  (41 bytes)
; ======================================================================


pinta_aguja:
	ld e,000h		;6c40   ; quita la de antes
	ld a,(06c6ah)		;6c42   ; potencia antes
	call pinta_marca_de_aguja		;6c45
	ld e,0ffh		;6c48   ; y pone la nueva
	ld a,(06c69h)		;6c4a   ; potencia
pinta_marca_de_aguja:
	ld ix,05a43h		;6c4d   ; desde lo alto de la barra
	add a,a			;6c51
	ld c,a			;6c52
	ld b,000h		;6c53
	add ix,bc		;6c55
	call sitio_en_la_barra		;6c57   ; su sitio
	ld a,e			;6c5a   ; un byte
	call byte_a_vram		;6c5b
	push bc			;6c5e
	ld bc,00008h		;6c5f
	add hl,bc			;6c62   ; y el de al lado
	pop bc			;6c63
	ld a,e			;6c64
	call byte_a_vram		;6c65
	ret			;6c68

; ----------------------------------------------------------------------
; DATOS aguja: La potencia, la de antes y lo que anda
;   0x6c69..0x6c6d  (4 bytes)
DATA_aguja:
	defb 000h,000h,010h,000h	; 6c69

; ======================================================================
; CODIGO 0x6c6d..0x6d1b  (174 bytes)
; ======================================================================


prepara_penalti:
	ld hl,0b636h		;6c6d   ; el mapa
	ld (0c9d2h),hl		;6c70   ; p1
	ld hl,08ef2h		;6c73   ; las fichas
	ld (0c9d4h),hl		;6c76   ; p2
	ld a,00ah		;6c79
	ld (0c9d6h),a		;6c7b   ; p3
	ld a,001h		;6c7e
	ld (0c9dah),a		;6c80   ; p5
	call prepara_campo		;6c83
	ld hl,07c3eh		;6c86   ; los dibujos, en las rutinas que los usan
	ld (050fdh),hl		;6c89   ; cambia la instruccion de 0x50FC
	ld hl,07ca4h		;6c8c   ; dibujos campo grande 1
	ld (05104h),hl		;6c8f   ; cambia la instruccion de 0x5103
	ld hl,07c3eh		;6c92   ; tabla campo grande
	ld (0518bh),hl		;6c95   ; cambia la instruccion de 0x518A
	ld hl,07ca4h		;6c98   ; dibujos campo grande 1
	ld (05192h),hl		;6c9b   ; cambia la instruccion de 0x5191
	ld hl,00000h		;6c9e   ; la camara
	ld (052a9h),hl		;6ca1   ; camara y
	ld hl,00004h		;6ca4
	ld (052abh),hl		;6ca7   ; camara x
	ld a,002h		;6caa   ; al centro
	ld (06ad9h),a		;6cac   ; lado del tiro
	xor a			;6caf
	ld (06c3fh),a		;6cb0   ; decimas
	ld (066a2h),a		;6cb3   ; hacia donde
	ld (06c27h),a		;6cb6   ; cuadro tiro
	ld (06a75h),a		;6cb9   ; es gol
	ld (06a76h),a		;6cbc   ; sin uso 6A76
	ld (06a77h),a		;6cbf   ; sale
	call balon_del_penalti		;6cc2   ; el balon en su sitio
	call pinta_pantalla_de_prueba		;6cc5   ; el marco
	ld hl,(052a9h)		;6cc8   ; camara y
	ld (0c9d2h),hl		;6ccb   ; p1
	ld hl,(052abh)		;6cce   ; camara x
	ld (0c9d4h),hl		;6cd1   ; p2
	call monta_campo		;6cd4
	call pinta_penalti		;6cd7   ; el portero
	call pinta_pantalla_de_prueba		;6cda
	call vuelca_campo		;6cdd
	ld hl,070a3h		;6ce0   ; las letras de abajo
	call escribe		;6ce3
	ret			;6ce6
ajustes_penaltis:		; Goles que hacen falta, tiempo, velocidad de la aguja y ritmo del portero
	ld a,(053adh)		;6ce7   ; dificultad
	ld c,003h		;6cea   ; dificultad 3: 9 de 10
	ld e,010h		;6cec
	ld d,008h		;6cee
	ld b,009h		;6cf0
	cp 003h		;6cf2
	jr z,pone_ajustes_penaltis		;6cf4   ; si dificultad es 3
	ld c,004h		;6cf6   ; dificultad 2: 8
	ld e,010h		;6cf8
	ld d,009h		;6cfa
	ld b,008h		;6cfc
	cp 002h		;6cfe
	jr z,pone_ajustes_penaltis		;6d00   ; si dificultad es 2
	ld c,005h		;6d02   ; dificultad 1: 6
	ld e,00ch		;6d04
	ld d,00ah		;6d06
	ld b,006h		;6d08
pone_ajustes_penaltis:
	ld a,e			;6d0a   ; al ajuste de la aguja
	ld (06c6bh),a		;6d0b   ; velocidad barra
	ld a,c			;6d0e   ; el tiempo
	ld (06c3eh),a		;6d0f   ; tiempo inicial
	ld a,d			;6d12   ; el ritmo del portero
	ld (06b6eh),a		;6d13   ; ritmo portero
	ld a,b			;6d16   ; los goles
	ld (05529h),a		;6d17   ; hacen falta
	ret			;6d1a

; ----------------------------------------------------------------------
; DATOS jugadas_de_pase: Los ocho caminos del pase largo
;   0x6d1b..0x6d2b  (16 bytes)
DATA_jugadas_de_pase:
	defw 06d3bh,06d91h,06de3h,06e39h,06e77h,06ea5h,06ee7h,06f29h	; 6d1b

; ----------------------------------------------------------------------
; DATOS jugadas_de_remate: Y los ocho de los remates
;   0x6d2b..0x6d3b  (16 bytes)
DATA_jugadas_de_remate:
	defw 06f77h,06f95h,06fcbh,06ff9h,07013h,0703dh,0706bh,07081h	; 6d2b

; ----------------------------------------------------------------------
; DATOS caminos_de_pase: Cada uno: cuantos puntos, con cuantos por andar se
;   acaba el tiempo, dos palabras sin uso aqui, y los puntos: linea y columna
;   0x6d3b..0x6f77  (572 bytes)
DATA_caminos_de_pase:
	defb 014h,004h	; 6d3b
	defw 0005ah,0000ah,001a2h,0000eh,0019eh,00017h,0019ch,00020h,00199h,00029h,00196h,00033h,00191h,0003ch	; 6d3d
	defw 00187h,00043h,00180h,00041h,0017ah,0003ch,00170h,00039h,00169h,0003dh,00161h,00042h,00158h,00044h	; 6d59
	defw 00150h,00042h,0014ch,0003bh,00147h,00035h,00143h,0002eh,00141h,00026h,00140h,00021h,00140h,0001fh	; 6d75
	defw 00513h,0005ah,0000ah,0019fh,0000ch,00198h,0000dh,00190h,0000fh,00187h,00012h,00182h,00015h,0017bh	; 6d91
	defw 0001ah,00178h,0001fh,00174h,00023h,00172h,00028h,0016eh,0002dh,00169h,00032h,0015fh,00034h,00158h	; 6dad
	defw 00033h,00151h,00031h,0014ah,0002dh,00146h,0002bh,00143h,00028h,00141h,00025h,0013fh,00022h,00514h	; 6dc9
	defw 00078h,00014h,0019fh,0003dh,00191h,0003bh,00184h,00039h,00176h,00037h,0016bh,00035h,00161h,00033h	; 6de5
	defw 00155h,00030h,0014bh,0002dh,00140h,0002ah,0013ah,00026h,00139h,00022h,0013ch,0001eh,00140h,0001ch	; 6e01
	defw 00146h,0001ch,0014bh,0001fh,0014fh,00023h,0014fh,00029h,00145h,00031h,0013eh,00035h,00136h,00039h	; 6e1d
	defw 0040eh,0005ah,0000ah,001a1h,00009h,0019ah,00011h,00192h,00019h,0018bh,00020h,00184h,00029h,0017ah	; 6e39
	defw 00031h,00170h,00035h,00166h,00032h,00161h,0002bh,0015ah,00024h,00150h,0001fh,00149h,0001dh,00143h	; 6e55
	defw 00020h,0013fh,00024h,0060ah,0005ah,0000ah,001a1h,00008h,0019ch,0000bh,00196h,0000eh,00190h,00011h	; 6e71
	defw 00189h,00014h,00181h,00017h,00179h,0001ah,00171h,0001dh,00168h,0001fh,0015fh,00021h,0040fh,0005ah	; 6e8d
	defw 0000ah,001a6h,00007h,0019ah,0000ch,0018eh,00011h,00182h,00016h,00175h,00019h,0016dh,00015h,00164h	; 6ea9
	defw 00010h,0015dh,0000bh,00151h,0000ah,00144h,0000ch,00137h,0000eh,0012fh,00014h,00132h,00017h,00137h	; 6ec5
	defw 00017h,0013bh,00019h,0040fh,0005ah,0000ah,001a6h,00007h,001a2h,0000fh,001a1h,00016h,001a0h,0001dh	; 6ee1
	defw 0019fh,00026h,0019eh,0002eh,0019dh,00036h,0019ah,0003dh,00190h,00043h,00181h,00042h,00173h,00041h	; 6efd
	defw 00167h,00040h,0015ch,0003fh,00154h,0003dh,0014fh,0003bh,00412h,0005ah,0000ah,001a6h,00007h,001a0h	; 6f19
	defw 0000eh,00199h,00016h,00190h,0001ah,00186h,00017h,00181h,00011h,0017bh,0000bh,00171h,00009h,00168h	; 6f35
	defw 0000dh,00163h,00013h,0015ah,00017h,00151h,00015h,0014ch,00010h,00143h,0000eh,0013ch,00013h,0013bh	; 6f51
	defw 0001ah,0013fh,00020h,00142h,00026h	; 6f6d

; ----------------------------------------------------------------------
; DATOS caminos_de_remate: Puntos, 0, el angulo y la fuerza del pase, y los
;   puntos por donde corre el que lo da
;   0x6f77..0x70a3  (300 bytes)
DATA_caminos_de_remate:
	defb 006h,000h	; 6f77
	defw 00012h,00016h,0017bh,0000ah,00171h,0000dh,00167h,00010h,0015fh,00013h,00155h,00016h,00146h,0002ch	; 6f79
	defw 0000ch,0006ah,0000fh,001a0h,00040h,00197h,0003fh,0018dh,0003eh,00184h,0003ch,0017dh,0003ah,00174h	; 6f95
	defw 00037h,0016fh,00034h,0016ah,00031h,00168h,0002eh,00165h,0002bh,00164h,00027h,00143h,00021h,0000ah	; 6fb1
	defw 000ach,0000fh,001a0h,00012h,00193h,00017h,00185h,0001dh,0017ch,00025h,00172h,0002dh,0016ah,00034h	; 6fcd
	defw 0015fh,0003ah,00152h,0003bh,0014bh,00039h,00147h,00027h,00005h,00091h,00020h,0019eh,00029h,00194h	; 6fe9
	defw 0002dh,00188h,00033h,00178h,0003bh,00151h,0001eh,00009h,000b4h,00017h,001a5h,00042h,00198h,00041h	; 7005
	defw 0018bh,00040h,0017fh,00041h,00171h,00042h,00163h,00043h,00156h,00042h,0014ah,00041h,0014ah,00026h	; 7021
	defw 0000ah,00013h,0001eh,001a0h,00041h,00198h,0003ch,0018dh,00038h,00181h,00033h,00182h,0002bh,00183h	; 703d
	defw 00022h,0017bh,0001ch,00173h,00018h,00168h,00014h,00153h,00031h,00004h,00079h,00015h,001a2h,00042h	; 7059
	defw 00199h,0003fh,00191h,0003dh,00169h,00030h,00007h,0001fh,00020h,001a0h,00031h,00194h,0002ah,0018bh	; 7075
	defw 00024h,00181h,0001eh,00178h,00018h,0016ch,00014h,00149h,00030h	; 7091

; ----------------------------------------------------------------------
; DATOS texto_potencia: Las letras de colores de los penaltis: POTENCIA esta
;   en el dibujo del marco
;   0x70a3..0x70c5  (34 bytes)
DATA_texto_potencia:
	defb 015h,001h,01fh,002h,01ah,010h,007h,002h,020h,020h,010h,002h,01fh,004h,01ah,020h	; 70a3  ........  ..... 
	defb 020h,01fh,006h,01ah,020h,020h,01fh,008h,01ah,020h,020h,001h,01fh,00ah,01ah,020h	; 70b3   ...  ...  .... 
	defb 020h,000h	; 70c3

; ----------------------------------------------------------------------
; DATOS texto_angulo: Lo mismo en los pases
;   0x70c5..0x70e2  (29 bytes)
DATA_texto_angulo:
	defb 015h,001h,01fh,003h,01ah,010h,002h,020h,020h,010h,004h,01fh,004h,01ah,002h,020h	; 70c5  .......  ...... 
	defb 020h,01fh,006h,01ah,020h,020h,015h,01fh,008h,01ah,020h,020h,000h	; 70d5   ...  ....  .

; ----------------------------------------------------------------------
; DATOS tabla_jugador: Donde empieza cada dibujo del jugador de los regates.
;   Solo hay 15 dibujos: los cinco ultimos caen fuera
;   0x70e2..0x710a  (40 bytes)
DATA_tabla_jugador:
	defw 00000h,00092h,00124h,001b6h,00248h,002dah,0036ch,003feh,00490h,00522h	; 70e2
	defw 005b4h,00646h,006d8h,0076ah,007fch,0088eh,00920h,009b2h,00a44h,00ad6h	; 70f6

; ----------------------------------------------------------------------
; DATOS dibujos_jugador: Los quince dibujos: lineas, bytes (dibujo y mascara)
;   y los puntos
;   0x710a..0x7998  (2190 bytes)
DATA_dibujos_jugador:
	defb 018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f2h,07fh,000h,00dh	; 710a  ................
	defb 080h,0ffh,0e0h,03fh,000h,01bh,0c0h,0ffh,0c0h,01fh,000h,019h,0c0h,0ffh,0c0h,01fh	; 711a  ...?............
	defb 000h,003h,000h,0ffh,0c0h,01fh,000h,003h,080h,0feh,000h,03fh,001h,0cfh,080h,0fch	; 712a  ...........?....
	defb 000h,03fh,003h,087h,000h,0f8h,000h,07fh,003h,071h,000h,0f8h,000h,03fh,000h,088h	; 713a  .?.......q...?..
	defb 080h,0f8h,000h,03fh,000h,00dh,000h,0fch,000h,03fh,000h,004h,080h,0feh,000h,03fh	; 714a  ...?.....?.....?
	defb 000h,005h,080h,0feh,000h,01fh,000h,00bh,080h,0feh,000h,00fh,000h,053h,0b0h,0ffh	; 715a  .............S..
	defb 000h,007h,000h,006h,0b0h,0ffh,080h,007h,000h,00fh,060h,0ffh,0e0h,007h,000h,01fh	; 716a  ..........`.....
	defb 000h,0f1h,0c0h,00fh,00eh,01eh,000h,0e0h,000h,01fh,00eh,0eeh,000h,0e0h,000h,07fh	; 717a  ................
	defb 00eh,0fch,000h,0e0h,000h,0ffh,006h,0f0h,000h,0e0h,001h,0ffh,000h,000h,000h,0f1h	; 718a  ................
	defb 007h,0ffh,018h,006h,000h,000h,000h,0ffh,0e4h,0ffh,000h,01bh,000h,0ffh,0c0h,07fh	; 719a  ................
	defb 000h,037h,080h,0ffh,080h,03fh,000h,037h,080h,0ffh,080h,03fh,000h,007h,000h,0ffh	; 71aa  .7...?.7...?....
	defb 080h,03fh,000h,00fh,000h,0ffh,0c0h,03fh,000h,006h,000h,0ffh,0e0h,07fh,000h,01fh	; 71ba  .?.....?........
	defb 000h,0ffh,0c0h,07fh,000h,005h,000h,0ffh,080h,07fh,000h,073h,080h,0ffh,000h,03fh	; 71ca  ...........s...?
	defb 000h,089h,080h,0feh,000h,03fh,000h,00dh,080h,0feh,000h,03fh,000h,005h,080h,0feh	; 71da  .....?.....?....
	defb 000h,03fh,000h,005h,080h,0feh,000h,03fh,000h,00bh,080h,0feh,000h,03fh,000h,057h	; 71ea  .?.....?.....?.W
	defb 000h,0ffh,000h,03fh,000h,00fh,000h,0ffh,080h,03fh,000h,01eh,000h,0ffh,0d0h,07fh	; 71fa  ...?.....?......
	defb 000h,007h,000h,0ffh,0e0h,07fh,000h,00fh,000h,0ffh,0c0h,07fh,000h,037h,080h,0ffh	; 720a  .............7..
	defb 080h,03fh,000h,037h,080h,0ffh,080h,03fh,000h,01bh,000h,0ffh,080h,03fh,000h,000h	; 721a  .?.7...?.....?..
	defb 000h,0ffh,0c4h,07fh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0f9h	; 722a  ................
	defb 00fh,0ffh,006h,0f0h,000h,0f0h,003h,0ffh,00eh,0fch,000h,0e0h,001h,0ffh,00eh,0eeh	; 723a  ................
	defb 000h,0c0h,000h,0ffh,00eh,01eh,000h,0c0h,000h,0ffh,000h,01dh,000h,0c0h,040h,01fh	; 724a  ..............@.
	defb 000h,00fh,060h,0e1h,0e0h,00fh,000h,007h,070h,0ffh,080h,007h,000h,073h,0b0h,0ffh	; 725a  ..`.....p....s..
	defb 000h,007h,000h,089h,080h,0feh,000h,007h,000h,00dh,080h,0feh,000h,00fh,000h,004h	; 726a  ................
	defb 080h,0feh,000h,03fh,000h,005h,000h,0feh,000h,03fh,000h,008h,080h,0fch,000h,03fh	; 727a  ...?.....?.....?
	defb 003h,051h,000h,0f8h,000h,03fh,003h,087h,000h,0f0h,000h,07fh,001h,0cfh,080h,0f0h	; 728a  .Q...?..........
	defb 000h,03fh,000h,003h,080h,0f8h,010h,03fh,000h,003h,000h,0fch,060h,03fh,000h,019h	; 729a  .?.....?....`?..
	defb 0c0h,0ffh,0c0h,01fh,000h,01bh,0c0h,0ffh,0c0h,01fh,000h,00dh,080h,0ffh,0c0h,01fh	; 72aa  ................
	defb 000h,000h,000h,0ffh,0e2h,03fh,018h,006h,000h,000h,000h,0ffh,0f7h,0ffh,000h,008h	; 72ba  .....?..........
	defb 000h,0ffh,0e2h,0ffh,000h,01dh,000h,0ffh,0c0h,07fh,000h,01bh,080h,0ffh,0c0h,01fh	; 72ca  ................
	defb 000h,00bh,0e0h,0ffh,0c0h,00fh,000h,001h,0f0h,0ffh,0e0h,007h,000h,000h,0b0h,0ffh	; 72da  ................
	defb 0f8h,007h,000h,000h,070h,0ffh,0e6h,007h,000h,009h,0f0h,0ffh,080h,007h,000h,004h	; 72ea  ....p...........
	defb 0e0h,0ffh,000h,00fh,000h,080h,060h,0fch,000h,00fh,002h,002h,0e0h,0f8h,000h,00fh	; 72fa  ......`.........
	defb 006h,082h,0d0h,0f0h,000h,007h,003h,045h,0b8h,0f0h,000h,003h,001h,0bbh,0b8h,0f8h	; 730a  .......E........
	defb 000h,003h,000h,007h,010h,0fch,000h,003h,000h,03eh,000h,0feh,000h,007h,001h,0b4h	; 731a  .........>......
	defb 000h,0f8h,000h,0cfh,003h,0b8h,000h,0f0h,001h,0ffh,003h,078h,000h,0f0h,003h,0ffh	; 732a  ...........x....
	defb 000h,0f0h,000h,0f8h,003h,0ffh,000h,070h,000h,0f8h,007h,0ffh,000h,000h,000h,0feh	; 733a  .......p........
	defb 007h,0ffh,000h,000h,000h,0ffh,08fh,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh	; 734a  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0cfh,000h,000h,030h,0ffh	; 735a  ..............0.
	defb 0ffh,087h,000h,000h,070h,0ffh,0ffh,003h,000h,000h,02ch,0ffh,0feh,001h,000h,000h	; 736a  ....p.....,.....
	defb 01ch,0ffh,0ffh,001h,000h,000h,07ch,0ffh,0e6h,001h,000h,009h,0f8h,0ffh,080h,003h	; 737a  ......|.........
	defb 000h,005h,0e0h,0ffh,000h,003h,000h,080h,0a0h,0feh,000h,007h,000h,002h,040h,0fch	; 738a  ..............@.
	defb 000h,00fh,000h,082h,040h,0fch,000h,00fh,000h,04ch,080h,0feh,000h,01fh,000h,0b9h	; 739a  ....@....L......
	defb 000h,0feh,000h,03fh,000h,0c6h,000h,0feh,000h,07fh,001h,0fch,000h,0f0h,000h,0ffh	; 73aa  ...?............
	defb 00dh,0d8h,000h,0c0h,001h,0ffh,01dh,0e0h,000h,080h,003h,0ffh,003h,080h,000h,0c0h	; 73ba  ................
	defb 007h,0ffh,007h,080h,000h,0c0h,01fh,0ffh,003h,000h,000h,0e0h,07fh,0ffh,000h,000h	; 73ca  ................
	defb 000h,0f0h,07fh,0ffh,000h,000h,000h,0fch,0ffh,0ffh,018h,006h,000h,000h,000h,0ffh	; 73da  ................
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 73ea  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0fbh,0e7h,000h,004h,018h,0ffh,0f1h,0c3h	; 73fa  ................
	defb 000h,00eh,038h,0ffh,0e0h,083h,000h,006h,030h,0efh,0e0h,083h,010h,003h,00ch,0c7h	; 740a  ..8.....0.......
	defb 080h,001h,038h,004h,01ch,083h,000h,001h,070h,082h,0ech,006h,000h,001h,008h,002h	; 741a  ..8.....p.......
	defb 0fch,002h,000h,001h,038h,086h,0f0h,002h,000h,003h,01ch,045h,080h,080h,000h,007h	; 742a  ....8......E....
	defb 01dh,03bh,080h,080h,000h,00fh,00bh,0c7h,000h,0c0h,000h,03fh,00fh,0fch,000h,0c0h	; 743a  .;.........?....
	defb 000h,07fh,007h,0c0h,000h,0e0h,000h,0ffh,000h,00eh,000h,0e0h,000h,0ffh,000h,00eh	; 744a  ................
	defb 000h,0f0h,040h,0ffh,000h,006h,000h,0ffh,0c0h,0ffh,000h,000h,000h,0ffh,0e0h,0ffh	; 745a  ..@.............
	defb 000h,000h,000h,0ffh,0f1h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h,000h,000h	; 746a  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; 747a  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0e3h,0ffh,0ffh,01ch,000h,000h,0c1h	; 748a  ................
	defb 0ffh,0ffh,03ch,000h,000h,080h,0feh,03fh,03ch,001h,080h,080h,0fch,01fh,000h,001h	; 749a  ..<....?<.......
	defb 0c0h,0c1h,0c0h,01fh,038h,020h,0c0h,081h,080h,00fh,038h,041h,040h,083h,000h,00fh	; 74aa  ....8 ....8A@...
	defb 038h,040h,000h,081h,000h,003h,036h,041h,01ch,080h,000h,001h,01fh,032h,05eh,080h	; 74ba  8@....6A.....2^.
	defb 000h,000h,01fh,09ch,0c2h,0c0h,000h,000h,00fh,0e0h,0f4h,0c0h,000h,001h,003h,075h	; 74ca  ...............u
	defb 0feh,0e0h,000h,000h,000h,0fah,06eh,0f0h,000h,000h,001h,000h,00ch,0fch,000h,000h	; 74da  ......n.........
	defb 001h,0c0h,000h,0fch,005h,081h,000h,0c0h,000h,0feh,00fh,0f3h,000h,000h,000h,0feh	; 74ea  ................
	defb 00fh,0ffh,000h,000h,000h,0ffh,01fh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h	; 74fa  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; 750a  ................
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 751a  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c1h,0ffh	; 752a  ................
	defb 000h,020h,000h,0ffh,080h,0ffh,000h,041h,000h,0c7h,000h,073h,030h,040h,00ch,082h	; 753a  . .....A...s0@..
	defb 000h,021h,071h,041h,04eh,000h,000h,000h,045h,032h,0d2h,000h,000h,000h,03fh,09dh	; 754a  .!qAN...E2....?.
	defb 0fch,080h,000h,001h,07fh,043h,0feh,000h,000h,000h,07dh,0ffh,0beh,000h,000h,000h	; 755a  .....C....}.....
	defb 030h,07eh,00ch,080h,000h,000h,000h,000h,000h,0c2h,000h,041h,000h,000h,000h,0efh	; 756a  0~.........A....
	defb 0c0h,0f3h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 757a  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; 758a  ................
	defb 018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 759a  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0c7h	; 75aa  ................
	defb 000h,000h,038h,0ffh,0ffh,083h,000h,000h,03ch,0feh,03fh,081h,001h,080h,03ch,0fch	; 75ba  ..8.....<.?...<.
	defb 01fh,080h,003h,080h,000h,0f8h,007h,0c1h,003h,040h,01ch,0f8h,001h,0c1h,002h,082h	; 75ca  .........@......
	defb 01ch,0f8h,000h,0c0h,000h,080h,01ch,0c0h,000h,080h,038h,082h,06ch,080h,000h,000h	; 75da  ..........8.l...
	defb 07ah,064h,0f8h,000h,000h,001h,043h,039h,0f8h,000h,000h,001h,02fh,007h,0f0h,080h	; 75ea  zd....C9..../...
	defb 000h,003h,07fh,0aeh,0c0h,000h,000h,007h,076h,05fh,000h,000h,000h,00fh,030h,000h	; 75fa  ........v_....0.
	defb 080h,080h,000h,01fh,000h,003h,080h,0c1h,0c0h,01fh,000h,003h,000h,0e7h,0f8h,03fh	; 760a  ...............?
	defb 000h,000h,000h,0ffh,0fch,07fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; 761a  ................
	defb 0ffh,0ffh,018h,006h,000h,000h,000h,0ffh,0efh,0ffh,000h,010h,000h,0ffh,047h,0ffh	; 762a  ..............G.
	defb 000h,0b8h,000h,0feh,003h,0ffh,001h,0d8h,000h,0f8h,003h,0ffh,007h,0d0h,000h,0f0h	; 763a  ................
	defb 003h,0ffh,00fh,080h,000h,0e0h,007h,0ffh,00dh,000h,000h,0e0h,01fh,0ffh,00eh,000h	; 764a  ................
	defb 000h,0e0h,067h,0ffh,00fh,090h,000h,0e0h,001h,0ffh,007h,020h,000h,0f0h,000h,0ffh	; 765a  ..g........ ....
	defb 006h,001h,000h,0f0h,000h,03fh,007h,040h,040h,0f0h,000h,01fh,00bh,041h,060h,0e0h	; 766a  .....?.@@....A`.
	defb 000h,00fh,01dh,0a2h,0c0h,0c0h,000h,00fh,01dh,0ddh,080h,0c0h,000h,01fh,008h,0e0h	; 767a  ................
	defb 000h,0c0h,000h,03fh,000h,07ch,000h,0e0h,000h,07fh,000h,02dh,080h,0f3h,000h,01fh	; 768a  ...?.|.....-....
	defb 000h,01dh,0c0h,0ffh,080h,00fh,000h,01eh,0c0h,0ffh,0c0h,00fh,000h,00fh,000h,0ffh	; 769a  ................
	defb 0c0h,01fh,000h,00eh,000h,0ffh,0e0h,01fh,000h,000h,000h,0ffh,0e0h,07fh,000h,000h	; 76aa  ................
	defb 000h,0ffh,0f1h,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; 76ba  ................
	defb 0ffh,0ffh,000h,000h,000h,0f3h,0ffh,0ffh,00ch,000h,000h,0e1h,0ffh,0ffh,00eh,000h	; 76ca  ................
	defb 000h,0c0h,0ffh,0ffh,034h,000h,000h,080h,07fh,0ffh,038h,000h,000h,080h,0ffh,0ffh	; 76da  ....4.....8.....
	defb 03eh,000h,000h,080h,067h,0ffh,01fh,090h,000h,0c0h,001h,0ffh,007h,0a0h,000h,0c0h	; 76ea  >...g...........
	defb 000h,0ffh,005h,001h,000h,0e0h,000h,07fh,002h,040h,000h,0f0h,000h,03fh,002h,041h	; 76fa  .........@...?.A
	defb 000h,0f0h,000h,03fh,001h,032h,000h,0f8h,000h,07fh,000h,09dh,000h,0fch,000h,07fh	; 770a  ...?.2..........
	defb 000h,063h,000h,0feh,000h,07fh,000h,03fh,080h,0ffh,000h,00fh,000h,01bh,0b0h,0ffh	; 771a  .c.....?........
	defb 080h,003h,000h,007h,0b8h,0ffh,0c0h,001h,000h,001h,0c0h,0ffh,0e0h,003h,000h,001h	; 772a  ................
	defb 0e0h,0ffh,0f8h,003h,000h,000h,0c0h,0ffh,0feh,007h,000h,000h,000h,0ffh,0feh,00fh	; 773a  ................
	defb 000h,000h,000h,0ffh,0ffh,03fh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 774a  .....?..........
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; 775a  ................
	defb 000h,000h,000h,0e7h,0dfh,0ffh,018h,020h,000h,0c3h,08fh,0ffh,01ch,070h,000h,0c1h	; 776a  ....... .....p..
	defb 007h,0ffh,00ch,060h,000h,0c1h,007h,0f7h,030h,0c0h,008h,080h,001h,0e3h,038h,020h	; 777a  ...`....0.....8 
	defb 01ch,080h,000h,0c1h,037h,041h,00eh,080h,000h,060h,03fh,040h,010h,080h,000h,040h	; 778a  ....7A...`?@...@
	defb 00fh,061h,01ch,0c0h,000h,040h,001h,0a2h,038h,0e0h,000h,001h,001h,0dch,0b8h,0f0h	; 779a  .a...@..8.......
	defb 000h,001h,000h,0e3h,0d0h,0fch,000h,003h,000h,03fh,0f0h,0feh,000h,003h,000h,003h	; 77aa  .........?......
	defb 0e0h,0ffh,000h,007h,000h,070h,000h,0ffh,000h,007h,000h,070h,000h,0ffh,002h,00fh	; 77ba  .....p.....p....
	defb 000h,060h,000h,0ffh,003h,0ffh,000h,000h,000h,0ffh,007h,0ffh,000h,000h,000h,0ffh	; 77ca  .`..............
	defb 08fh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh	; 77da  ................
	defb 000h,000h,000h,0feh,04fh,0ffh,001h,0b0h,000h,0fch,007h,0ffh,003h,0d8h,000h,0f8h	; 77ea  ....O...........
	defb 003h,0ffh,003h,098h,000h,0f8h,003h,0ffh,000h,0c0h,000h,0f8h,003h,0ffh,001h,0c0h	; 77fa  ................
	defb 000h,0fch,000h,07fh,001h,0f3h,080h,0fch,000h,03fh,000h,0e1h,0c0h,0feh,000h,01fh	; 780a  .........?......
	defb 000h,08eh,0c0h,0fch,000h,01fh,001h,011h,000h,0fch,000h,01fh,000h,0b0h,000h,0fch	; 781a  ................
	defb 000h,03fh,001h,020h,000h,0fch,000h,07fh,001h,0a0h,000h,0f8h,000h,07fh,001h,0d0h	; 782a  .?. ............
	defb 000h,0f0h,000h,07fh,00dh,0cah,000h,0e0h,000h,0ffh,00dh,060h,000h,0e0h,001h,0ffh	; 783a  ...........`....
	defb 006h,0f0h,000h,0e0h,007h,0ffh,000h,0f8h,000h,0f0h,003h,08fh,000h,078h,070h,0f8h	; 784a  .............xp.
	defb 000h,007h,000h,077h,070h,0feh,000h,007h,000h,03fh,070h,0ffh,000h,007h,000h,00fh	; 785a  ...wp....?p.....
	defb 060h,0ffh,080h,007h,000h,000h,000h,0ffh,0e0h,08fh,018h,006h,000h,000h,000h,0ffh	; 786a  `...............
	defb 027h,0ffh,000h,0d8h,000h,0feh,003h,0ffh,001h,0ech,000h,0fch,001h,0ffh,001h,0ech	; 787a  '...............
	defb 000h,0fch,001h,0ffh,000h,0e0h,000h,0fch,001h,0ffh,000h,0f0h,000h,0fch,003h,0ffh	; 788a  ................
	defb 000h,060h,000h,0feh,007h,0ffh,000h,0f8h,000h,0feh,003h,0ffh,000h,0a0h,000h,0feh	; 789a  .`..............
	defb 001h,0ffh,001h,0ceh,000h,0fch,000h,0ffh,001h,091h,000h,0fch,000h,07fh,001h,0b0h	; 78aa  ................
	defb 000h,0fch,000h,07fh,001h,0a0h,000h,0fch,000h,07fh,001h,0a0h,000h,0fch,000h,07fh	; 78ba  ................
	defb 001h,0d0h,000h,0fch,000h,07fh,000h,0eah,000h,0fch,000h,0ffh,000h,0f0h,000h,0fch	; 78ca  ................
	defb 001h,0ffh,000h,078h,000h,0feh,00bh,0ffh,000h,0e0h,000h,0feh,007h,0ffh,000h,0f0h	; 78da  ...x............
	defb 000h,0feh,003h,0ffh,001h,0ech,000h,0fch,001h,0ffh,001h,0ech,000h,0fch,001h,0ffh	; 78ea  ................
	defb 000h,0d8h,000h,0fch,001h,0ffh,000h,000h,000h,0feh,023h,0ffh,018h,006h,000h,000h	; 78fa  ..........#.....
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f0h,09fh,000h,00fh,060h,0ffh,0c0h,00fh	; 790a  ............`...
	defb 000h,03fh,070h,0ffh,080h,007h,000h,077h,070h,0ffh,000h,003h,000h,078h,070h,0ffh	; 791a  .?p....wp....xp.
	defb 000h,003h,000h,0b8h,000h,0f8h,002h,003h,006h,0f0h,000h,0f0h,007h,087h,00eh,0e0h	; 792a  ................
	defb 000h,0e0h,001h,0ffh,00dh,0ceh,000h,0e0h,000h,0ffh,001h,091h,000h,0e0h,000h,07fh	; 793a  ................
	defb 001h,0b0h,000h,0f0h,000h,07fh,001h,020h,000h,0fch,000h,07fh,000h,0a0h,000h,0fch	; 794a  ....... ........
	defb 000h,07fh,001h,010h,000h,0fch,000h,03fh,000h,08ah,0c0h,0fch,000h,01fh,000h,0e1h	; 795a  .......?........
	defb 0c0h,0feh,000h,00fh,001h,0f3h,080h,0fch,000h,00fh,001h,0c0h,000h,0fch,008h,01fh	; 796a  ................
	defb 000h,0c0h,000h,0fch,006h,03fh,003h,098h,000h,0f8h,003h,0ffh,003h,0d8h,000h,0f8h	; 797a  .....?..........
	defb 003h,0ffh,001h,0b0h,000h,0f8h,003h,0ffh,000h,000h,000h,0fch,047h,0ffh	; 798a  ............G.

; ----------------------------------------------------------------------
; DATOS tabla_regates: Los del balon, los conos, sus sombras y las marcas del
;   suelo. Son nueve; el decimo numero sobra
;   0x7998..0x79ac  (20 bytes)
DATA_tabla_regates:
	defw 00000h,00032h,00064h,00096h,000c8h,0011ah,0015ch,001deh,00260h,0601ch	; 7998

; ----------------------------------------------------------------------
; DATOS dibujos_regates: 0 a 3, el balon; 4, el cono; 5, el cono tirado; 6 y
;   7, las sombras; 8, la marca
;   0x79ac..0x7c3e  (658 bytes)
DATA_dibujos_regates:
	defb 00ch,004h,000h,000h,0fch,0ffh,001h,000h,0f0h,03fh,009h,080h,0e0h,01fh,006h,040h	; 79ac  .........?.....@
	defb 0e0h,00fh,006h,060h,0c0h,00fh,019h,080h,0c0h,007h,009h,080h,0c0h,007h,006h,040h	; 79bc  ...`...........@
	defb 0e0h,007h,002h,000h,0e0h,007h,000h,000h,0f0h,00fh,000h,000h,0fch,03fh,000h,000h	; 79cc  .............?..
	defb 0ffh,0ffh,00ch,004h,000h,000h,0fch,0ffh,001h,000h,0f0h,03fh,006h,040h,0e0h,01fh	; 79dc  ...........?.@..
	defb 006h,040h,0e0h,00fh,019h,080h,0c0h,00fh,019h,080h,0c0h,007h,006h,040h,0c0h,007h	; 79ec  .@...........@..
	defb 006h,040h,0e0h,007h,001h,000h,0e0h,007h,000h,000h,0f0h,00fh,000h,000h,0fch,03fh	; 79fc  .@.............?
	defb 000h,000h,0ffh,0ffh,00ch,004h,000h,000h,0fch,0ffh,002h,000h,0f0h,03fh,006h,040h	; 7a0c  .............?.@
	defb 0e0h,01fh,009h,080h,0e0h,00fh,019h,080h,0c0h,00fh,006h,060h,0c0h,007h,006h,040h	; 7a1c  ...........`...@
	defb 0c0h,007h,009h,080h,0e0h,007h,001h,000h,0e0h,007h,000h,000h,0f0h,00fh,000h,000h	; 7a2c  ................
	defb 0fch,03fh,000h,000h,0ffh,0ffh,00ch,004h,000h,000h,0fch,0ffh,002h,000h,0f0h,03fh	; 7a3c  .?.............?
	defb 009h,080h,0e0h,01fh,009h,080h,0e0h,00fh,006h,060h,0c0h,00fh,006h,060h,0c0h,007h	; 7a4c  .........`...`..
	defb 009h,080h,0c0h,007h,009h,080h,0e0h,007h,002h,000h,0e0h,007h,000h,000h,0f0h,00fh	; 7a5c  ................
	defb 000h,000h,0fch,03fh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0c0h,00fh,03fh,0f0h	; 7a6c  ...?..........?.
	defb 080h,007h,070h,038h,000h,003h,067h,0d8h,000h,003h,047h,0e8h,000h,003h,05bh,0a8h	; 7a7c  ..p8..g...G...[.
	defb 000h,003h,05eh,040h,000h,003h,05eh,000h,000h,003h,05dh,008h,000h,001h,06ah,000h	; 7a8c  ..^@..^...]...j.
	defb 000h,001h,070h,000h,000h,001h,03eh,0a0h,080h,000h,000h,000h,0c0h,000h,000h,000h	; 7a9c  ..p...>.........
	defb 0fch,000h,000h,000h,0ffh,080h,000h,000h,0ffh,0f1h,000h,000h,000h,000h,000h,000h	; 7aac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,004h,000h,000h,0ffh,0f9h	; 7abc  ................
	defb 000h,006h,0ffh,0c0h,000h,03eh,0c4h,000h,039h,0cch,080h,000h,05eh,06ch,000h,000h	; 7acc  .....>..9...^l..
	defb 067h,0b0h,000h,001h,060h,050h,000h,001h,060h,0d0h,000h,003h,060h,0c0h,000h,003h	; 7adc  g...`P..`...`...
	defb 050h,0c0h,000h,007h,03dh,0c0h,080h,007h,00eh,040h,080h,01fh,003h,080h,0c0h,00fh	; 7aec  P...=....@......
	defb 000h,000h,0e0h,01fh,000h,000h,0fch,01fh,000h,000h,0ffh,03fh,020h,004h,000h,000h	; 7afc  ...........? ...
	defb 0ffh,0ffh,000h,000h,0ffh,0e7h,000h,018h,0ffh,003h,000h,0f8h,0f8h,003h,007h,0f8h	; 7b0c  ................
	defb 0f0h,003h,001h,0f8h,0f8h,003h,000h,0f8h,0feh,003h,000h,0f8h,0feh,003h,001h,098h	; 7b1c  ................
	defb 0fch,003h,003h,000h,0f8h,067h,006h,000h,0f0h,0ffh,00eh,000h,0e0h,0ffh,00ch,000h	; 7b2c  .....g..........
	defb 0e1h,0ffh,01ch,000h,0c1h,0ffh,018h,000h,0c3h,0ffh,018h,000h,0c3h,0ffh,038h,000h	; 7b3c  ..............8.
	defb 083h,0ffh,038h,000h,083h,0ffh,038h,000h,083h,0ffh,038h,000h,083h,0ffh,038h,000h	; 7b4c  ..8...8...8...8.
	defb 083h,0ffh,03ch,000h,081h,0ffh,01ch,000h,0c1h,0ffh,01ch,000h,0c1h,0ffh,01eh,000h	; 7b5c  ..<.............
	defb 0c0h,0ffh,01fh,000h,0c0h,07fh,00fh,080h,0e0h,03fh,00fh,000h,0e0h,07fh,006h,000h	; 7b6c  .........?......
	defb 0f0h,0ffh,004h,000h,0f1h,0ffh,000h,000h,0fbh,0ffh,000h,000h,0ffh,0ffh,020h,004h	; 7b7c  .............. .
	defb 000h,000h,0ffh,0ffh,000h,000h,0e7h,0ffh,018h,000h,0c0h,0ffh,01fh,000h,0c0h,01fh	; 7b8c  ................
	defb 01fh,0e0h,0c0h,00fh,01fh,080h,0c0h,01fh,01fh,000h,0c0h,07fh,01fh,000h,0c0h,07fh	; 7b9c  ................
	defb 019h,080h,0c0h,03fh,000h,0c0h,0e6h,01fh,000h,060h,0ffh,00fh,000h,070h,0ffh,007h	; 7bac  ...?.....`...p..
	defb 000h,030h,0ffh,087h,000h,038h,0ffh,083h,000h,018h,0ffh,0c3h,000h,018h,0ffh,0c3h	; 7bbc  .0...8..........
	defb 000h,01ch,0ffh,0c1h,000h,01ch,0ffh,0c1h,000h,01ch,0ffh,0c1h,000h,01ch,0ffh,0c1h	; 7bcc  ................
	defb 000h,01ch,0ffh,0c1h,000h,03ch,0ffh,081h,000h,038h,0ffh,083h,000h,038h,0ffh,083h	; 7bdc  .....<...8...8..
	defb 000h,078h,0ffh,003h,000h,0f8h,0feh,003h,001h,0f0h,0fch,007h,000h,0f0h,0feh,007h	; 7bec  .x..............
	defb 000h,060h,0ffh,00fh,000h,020h,0ffh,08fh,000h,000h,0ffh,0dfh,000h,000h,0ffh,0ffh	; 7bfc  .`... ..........
	defb 004h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 7c0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c2c  ................
	defb 000h,000h	; 7c3c

; ----------------------------------------------------------------------
; DATOS tabla_campo_grande: Los 51 dibujos de los pases, los remates y los
;   penaltis
;   0x7c3e..0x7ca4  (102 bytes)
DATA_tabla_campo_grande:
	defw 00000h,00012h,00024h,00036h,00048h,0005ah,0006ch,0007eh	; 7c3e
	defw 00090h,000a2h,000b4h,000c6h,000d8h,000eah,000fch,0010eh	; 7c4e
	defw 00120h,00132h,00144h,00156h,00168h,001aah,001ech,001feh	; 7c5e
	defw 00210h,00222h,00234h,00246h,00258h,0026ah,0027ch,002beh	; 7c6e
	defw 00320h,003e2h,004e4h,005e6h,00728h,007eah,0092ch,00a4eh	; 7c7e
	defw 00b30h,00c72h,00d94h,00e76h,00ed0h,01012h,01154h,01196h	; 7c8e
	defw 011c8h,011eah,011fch	; 7c9e

; ----------------------------------------------------------------------
; DATOS dibujos_campo_grande_1: 0 a 14, los jugadores; 15, el portero visto
;   desde arriba; 16, la cruz de apuntar; 17 a 19, balon y sombra; 20, la
;   porteria; 21, la marca; 29 a 32, el balon de los penaltis; 33 a 45, el
;   portero de los penaltis; 46 a 49, su sombra; 50, la porteria grande. El 39
;   se corta aqui: los 48 bytes que siguen (el final del 39 y el principio del
;   40) no estan en la cinta
;   0x7ca4..0x87d0  (2860 bytes)
DATA_dibujos_campo_grande_1:
	defb 008h,002h,000h,09fh,060h,003h,014h,081h,008h,0c1h,008h,0c1h,008h,0e3h,010h,0c7h	; 7ca4  ....`...........
	defb 000h,0efh,008h,002h,000h,0cfh,010h,0c3h,008h,0e1h,008h,0c1h,008h,0c1h,008h,0e3h	; 7cb4  ................
	defb 010h,0c3h,000h,0cfh,008h,002h,000h,0efh,010h,0c7h,008h,0e3h,008h,0c1h,008h,0c1h	; 7cc4  ................
	defb 014h,081h,060h,003h,000h,09fh,008h,002h,000h,0e7h,008h,0e3h,008h,0e3h,004h,0c1h	; 7cd4  ..`.............
	defb 008h,080h,072h,000h,000h,00dh,000h,0ffh,008h,002h,000h,0fbh,004h,0f1h,004h,0e1h	; 7ce4  ..r.............
	defb 000h,0c1h,008h,081h,060h,003h,000h,087h,000h,0ffh,008h,002h,000h,0fbh,004h,0f1h	; 7cf4  ....`...........
	defb 004h,0e1h,004h,001h,068h,003h,010h,083h,004h,0e1h,000h,0f3h,008h,002h,000h,0fdh	; 7d04  ....h...........
	defb 002h,0f8h,002h,0a0h,044h,001h,038h,083h,000h,0c3h,004h,0e1h,000h,0f3h,008h,002h	; 7d14  ....D.8.........
	defb 000h,0ffh,000h,0ffh,000h,024h,042h,000h,03ch,000h,000h,081h,000h,0e3h,000h,0ffh	; 7d24  .....$B.<.......
	defb 008h,002h,000h,0bfh,040h,01fh,040h,005h,022h,080h,01ch,0c1h,000h,0c3h,020h,087h	; 7d34  ....@.@."..... .
	defb 000h,0cfh,008h,002h,000h,0e7h,010h,0c7h,010h,0c7h,020h,083h,010h,001h,04eh,000h	; 7d44  .......... ...N.
	defb 000h,0b0h,000h,0ffh,008h,002h,000h,0dfh,020h,08fh,020h,087h,000h,083h,010h,081h	; 7d54  ........ . .....
	defb 006h,0c0h,000h,0e1h,000h,0ffh,008h,002h,000h,0dfh,020h,08fh,020h,087h,020h,080h	; 7d64  .......... . . .
	defb 016h,0c0h,008h,0c1h,020h,087h,000h,0cfh,008h,002h,000h,0f7h,008h,0e3h,010h,0c7h	; 7d74  .... ...........
	defb 010h,083h,010h,083h,028h,081h,006h,0c0h,000h,0f9h,008h,002h,000h,0f3h,008h,0c3h	; 7d84  ....(...........
	defb 010h,087h,010h,083h,010h,083h,010h,0c7h,008h,0c3h,000h,0f3h,008h,002h,000h,0f9h	; 7d94  ................
	defb 006h,0c0h,028h,081h,010h,083h,010h,083h,010h,0c7h,008h,0e3h,000h,0f7h,008h,002h	; 7da4  ..(.............
	defb 000h,0ffh,000h,0e3h,000h,081h,03ch,000h,042h,000h,000h,024h,000h,0ffh,000h,0ffh	; 7db4  ......<.B..$....
	defb 008h,002h,000h,0e3h,008h,0e3h,008h,080h,03eh,080h,008h,080h,008h,0e3h,000h,0e3h	; 7dc4  ........>.......
	defb 000h,0ffh,008h,002h,000h,0ffh,000h,0ffh,000h,0e7h,018h,0c3h,018h,0c3h,000h,0e7h	; 7dd4  ................
	defb 000h,0ffh,000h,0ffh,008h,002h,000h,0ffh,000h,0ffh,000h,0e7h,018h,0c3h,018h,0c3h	; 7de4  ................
	defb 000h,0e7h,000h,0ffh,000h,0ffh,008h,002h,000h,0ffh,000h,0ffh,000h,0e7h,000h,0c3h	; 7df4  ................
	defb 000h,0c3h,000h,0e7h,000h,0ffh,000h,0ffh,008h,008h,075h,099h,02ah,058h,000h,000h	; 7e04  ..........u.*X..
	defb 000h,000h,056h,063h,085h,0cah,000h,000h,000h,000h,04ch,063h,04ch,0bah,000h,000h	; 7e14  ..Vc......LcL...
	defb 000h,000h,053h,09ch,08bh,032h,000h,000h,000h,000h,055h,02ah,0b3h,04ah,000h,000h	; 7e24  ..S..2....U*.J..
	defb 000h,000h,04eh,0f7h,06ch,0dah,000h,000h,000h,000h,080h,000h,000h,001h,000h,000h	; 7e34  ..N.l...........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,010h,004h,000h,000h,0f7h,0efh	; 7e44  ................
	defb 008h,010h,0e3h,0c7h,010h,008h,0c3h,0c3h,020h,004h,087h,0e1h,000h,000h,08fh,0f1h	; 7e54  ........ .......
	defb 000h,000h,0dfh,0fbh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 7e64  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0dfh,0fbh,020h,004h,08fh,0f1h,010h,008h,087h,0e1h	; 7e74  ........ .......
	defb 008h,010h,0c3h,0c3h,000h,000h,0e3h,0c7h,000h,000h,0f7h,0efh,008h,002h,000h,0ffh	; 7e84  ................
	defb 000h,0e7h,010h,0c3h,02ch,081h,034h,081h,008h,0c3h,000h,0e7h,000h,0ffh,008h,002h	; 7e94  ....,.4.........
	defb 000h,0ffh,000h,0e7h,008h,0c3h,034h,081h,02ch,081h,010h,0c3h,000h,0e7h,000h,0ffh	; 7ea4  ......4.,.......
	defb 008h,002h,000h,0ffh,000h,0e7h,010h,0c3h,02ch,081h,034h,081h,008h,0c3h,000h,0e7h	; 7eb4  ........,.4.....
	defb 000h,0ffh,008h,002h,000h,0ffh,000h,0e7h,008h,0c3h,034h,081h,02ch,081h,010h,0c3h	; 7ec4  ..........4.,...
	defb 000h,0e7h,000h,0ffh,008h,002h,000h,0c3h,034h,081h,04eh,000h,04eh,000h,072h,000h	; 7ed4  ........4.N.N.r.
	defb 034h,081h,000h,0c3h,000h,0ffh,008h,002h,000h,0c3h,02ch,081h,04eh,000h,072h,000h	; 7ee4  4.........,.N.r.
	defb 072h,000h,02ch,081h,000h,0c3h,000h,0ffh,008h,002h,000h,0c3h,02ch,081h,072h,000h	; 7ef4  r.,.........,.r.
	defb 072h,000h,04eh,000h,02ch,081h,000h,0c3h,000h,0ffh,008h,002h,000h,0c3h,034h,081h	; 7f04  r.N.,.........4.
	defb 072h,000h,04eh,000h,04eh,000h,034h,081h,000h,0c3h,000h,0ffh,010h,004h,000h,000h	; 7f14  r.N.N.4.........
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0fch,03fh,003h,0c0h,0f0h,00fh,008h,0f0h	; 7f24  .........?......
	defb 0e0h,007h,011h,0c8h,0c0h,003h,012h,028h,0c0h,003h,02eh,03ch,080h,001h,022h,07ch	; 7f34  .......(...<.."|
	defb 080h,001h,005h,008h,080h,003h,011h,048h,0c0h,003h,000h,0b0h,0c0h,007h,002h,0c0h	; 7f44  .......H........
	defb 0e0h,00fh,000h,000h,0f8h,03fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,006h	; 7f54  .....?..........
	defb 000h,000h,000h,0ffh,00fh,0ffh,000h,0f0h,000h,0fch,003h,0ffh,003h,03ch,000h,0f8h	; 7f64  .............<..
	defb 001h,0ffh,004h,0f2h,000h,0f0h,000h,0ffh,008h,0f1h,000h,0e0h,000h,07fh,008h,0e1h	; 7f74  ................
	defb 000h,0e0h,000h,07fh,01fh,00fh,080h,0c0h,000h,03fh,00bh,00fh,080h,0c0h,000h,03fh	; 7f84  .........?.....?
	defb 015h,00fh,080h,0c0h,000h,03fh,008h,0c3h,080h,0c0h,000h,03fh,000h,070h,080h,0c0h	; 7f94  .....?.....?.p..
	defb 000h,03fh,008h,0a1h,000h,0e0h,000h,07fh,000h,053h,000h,0e0h,000h,07fh,000h,006h	; 7fa4  .?.......S......
	defb 000h,0f0h,000h,0ffh,000h,090h,000h,0f8h,001h,0ffh,000h,000h,000h,0feh,007h,0ffh	; 7fb4  ................
	defb 018h,008h,000h,000h,000h,000h,0ffh,0f0h,007h,0ffh,000h,00fh,078h,000h,0ffh,0c0h	; 7fc4  ............x...
	defb 001h,0ffh,000h,033h,0c6h,000h,0ffh,000h,000h,0ffh,000h,0e7h,0e1h,000h,0feh,000h	; 7fd4  ...3............
	defb 000h,07fh,001h,03fh,0c0h,080h,0fch,000h,000h,03fh,002h,01fh,0c7h,040h,0f8h,000h	; 7fe4  ...?.....?...@..
	defb 000h,01fh,000h,00fh,01fh,0a0h,0f8h,000h,000h,00fh,004h,00ch,01fh,0a0h,0f0h,000h	; 7ff4  ................
	defb 000h,00fh,004h,030h,00fh,0d0h,0f0h,000h,000h,007h,009h,038h,007h,0d0h,0e0h,000h	; 8004  ...0.......8....
	defb 000h,007h,00ah,0f8h,007h,030h,0e0h,000h,000h,007h,000h,0fch,00ch,008h,0e0h,000h	; 8014  .....0..........
	defb 000h,003h,008h,0feh,01eh,000h,0e0h,000h,000h,003h,001h,07fh,07eh,008h,0e0h,000h	; 8024  ............~...
	defb 000h,003h,002h,0ffh,03fh,008h,0e0h,000h,000h,003h,009h,056h,03fh,090h,0e0h,000h	; 8034  ....?......V?...
	defb 000h,007h,004h,028h,01fh,0d0h,0f0h,000h,000h,007h,004h,050h,01fh,090h,0f0h,000h	; 8044  ...(.......P....
	defb 000h,007h,000h,008h,00bh,020h,0f8h,000h,000h,00fh,000h,000h,004h,020h,0f8h,000h	; 8054  ..... ....... ..
	defb 000h,00fh,001h,008h,00bh,040h,0fch,000h,000h,01fh,000h,004h,015h,080h,0feh,000h	; 8064  .....@..........
	defb 000h,03fh,000h,020h,0a7h,000h,0ffh,000h,000h,07fh,000h,00dh,078h,000h,0ffh,0c0h	; 8074  .?. ........x...
	defb 000h,0ffh,020h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8084  .. .............
	defb 0ffh,0fch,03fh,0ffh,000h,000h,000h,000h,0ffh,0f0h,01fh,0ffh,000h,001h,080h,000h	; 8094  ..?.............
	defb 0ffh,0f8h,01fh,0ffh,000h,003h,0c0h,000h,0ffh,0f0h,00fh,0ffh,000h,003h,0c0h,000h	; 80a4  ................
	defb 0ffh,0f8h,01fh,0ffh,000h,001h,0c0h,000h,0ffh,0e0h,007h,0ffh,000h,019h,0b8h,000h	; 80b4  ................
	defb 0ffh,080h,001h,0ffh,000h,07ch,03eh,000h,0ffh,000h,000h,0ffh,000h,077h,0f7h,000h	; 80c4  .....|>......w..
	defb 0ffh,000h,000h,07fh,000h,0cfh,0d3h,000h,0feh,000h,000h,07fh,000h,087h,051h,080h	; 80d4  ..............Q.
	defb 0feh,000h,000h,03fh,001h,08fh,0a1h,080h,0fch,000h,004h,03fh,001h,007h,0f0h,080h	; 80e4  ...?.......?....
	defb 0fch,030h,004h,03fh,003h,003h,0e0h,080h,0f8h,070h,00eh,03fh,000h,000h,000h,0c0h	; 80f4  .0.?.....p.?....
	defb 0f8h,060h,006h,01fh,006h,018h,018h,000h,0f0h,0c0h,003h,01fh,005h,030h,00ch,0c0h	; 8104  .`...........0..
	defb 0f0h,000h,000h,01fh,004h,061h,086h,0a0h,0f0h,000h,000h,00fh,000h,012h,058h,020h	; 8114  .....a........X 
	defb 0fah,000h,000h,00fh,000h,0cch,023h,000h,0feh,000h,080h,04fh,001h,0e0h,007h,080h	; 8124  ......#....O....
	defb 0fch,003h,0c0h,03fh,000h,0e0h,007h,000h,0fch,00fh,0f0h,03fh,000h,0c0h,003h,000h	; 8134  ...?.......?....
	defb 0fch,00fh,0f0h,03fh,000h,0e0h,007h,000h,0feh,00fh,0f0h,07fh,000h,0e0h,007h,000h	; 8144  ...?............
	defb 0feh,00fh,0f0h,07fh,000h,0c0h,003h,000h,0feh,01fh,0f8h,07fh,000h,0c0h,003h,000h	; 8154  ................
	defb 0feh,01fh,0f8h,07fh,000h,000h,000h,000h,0feh,01fh,0f8h,07fh,000h,040h,002h,000h	; 8164  .............@..
	defb 0fch,01fh,0f8h,03fh,003h,080h,001h,0c0h,0f8h,01fh,0f8h,01fh,000h,000h,000h,000h	; 8174  ...?............
	defb 0f8h,01fh,0f8h,01fh,020h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8184  .... ...........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8194  ................
	defb 000h,000h,0ffh,0fch,03fh,0ffh,000h,000h,000h,000h,0ffh,0f0h,01fh,0ffh,000h,001h	; 81a4  ....?...........
	defb 080h,000h,0ffh,0f8h,01fh,0ffh,000h,003h,0c0h,000h,0ffh,0f0h,00fh,0ffh,000h,003h	; 81b4  ................
	defb 0c0h,000h,0ffh,0f8h,01fh,0ffh,000h,001h,0c0h,000h,0ffh,0e0h,007h,0ffh,000h,019h	; 81c4  ................
	defb 0b8h,000h,0ffh,080h,001h,0ffh,000h,07ch,03eh,000h,0ffh,000h,000h,0ffh,000h,0f7h	; 81d4  .......|>.......
	defb 0f7h,000h,0feh,000h,000h,07fh,001h,0cfh,0d3h,080h,0fch,000h,000h,03fh,001h,087h	; 81e4  .............?..
	defb 051h,080h,0fch,000h,000h,03fh,003h,00fh,0a0h,0c0h,0f8h,020h,004h,01fh,003h,007h	; 81f4  Q....?..... ....
	defb 0f0h,0c0h,0f8h,060h,006h,01fh,006h,003h,0e0h,040h,0f0h,070h,00fh,01fh,000h,000h	; 8204  ...`.....@.p....
	defb 000h,060h,0f0h,0e0h,007h,00fh,00ch,018h,018h,000h,0e1h,0c0h,003h,08fh,00ah,030h	; 8214  .`.............0
	defb 00ch,060h,0e0h,080h,001h,007h,008h,061h,086h,050h,0e1h,000h,000h,007h,000h,01ah	; 8224  .`.....a.P......
	defb 058h,010h,0f6h,000h,000h,007h,000h,0c4h,023h,000h,0feh,000h,080h,04fh,001h,0e0h	; 8234  X.......#....O..
	defb 007h,080h,0fch,003h,0c0h,03fh,000h,0c0h,003h,000h,0fch,00fh,0f0h,03fh,000h,080h	; 8244  .....?.......?..
	defb 001h,000h,0feh,00fh,0f0h,07fh,000h,0e0h,007h,000h,0feh,00fh,0f0h,07fh,000h,0c0h	; 8254  ................
	defb 003h,000h,0feh,01fh,0f8h,07fh,000h,000h,000h,000h,0feh,01fh,0f8h,07fh,000h,040h	; 8264  ...............@
	defb 002h,000h,0fch,01fh,0f8h,03fh,003h,080h,001h,0c0h,0f8h,01fh,0f8h,01fh,000h,000h	; 8274  .....?..........
	defb 000h,000h,0f8h,01fh,0f8h,01fh,028h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 8284  ......(.........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,01fh,0f8h,0ffh	; 8294  ................
	defb 000h,0a0h,005h,000h,0feh,00fh,0f0h,07fh,000h,0c0h,003h,000h,0feh,01fh,0f8h,07fh	; 82a4  ................
	defb 000h,060h,006h,000h,0ffh,00fh,0f0h,0ffh,000h,000h,000h,000h,0feh,01fh,0f8h,07fh	; 82b4  .`..............
	defb 000h,0c0h,003h,000h,0feh,01ch,038h,07fh,000h,0c0h,003h,000h,0feh,018h,018h,07fh	; 82c4  ......8.........
	defb 000h,041h,081h,000h,0feh,018h,018h,07fh,000h,0c3h,0c3h,000h,0feh,010h,018h,07fh	; 82d4  .A..............
	defb 000h,063h,0c7h,000h,0feh,008h,000h,07fh,000h,0f1h,0cfh,000h,0feh,000h,000h,07fh	; 82e4  .c..............
	defb 000h,079h,09eh,000h,0ffh,000h,000h,0ffh,000h,02ch,03ch,000h,0ffh,080h,001h,0ffh	; 82f4  .y.......,<.....
	defb 000h,017h,0fch,000h,0ffh,080h,001h,0ffh,000h,00fh,0d8h,000h,0ffh,0c0h,003h,0ffh	; 8304  ................
	defb 000h,007h,050h,000h,0ffh,0e0h,007h,0ffh,000h,00fh,0b0h,000h,0ffh,0e0h,007h,0ffh	; 8314  ..P.............
	defb 000h,007h,0f0h,000h,0ffh,0e0h,007h,0ffh,000h,00fh,0e0h,000h,0ffh,0e0h,00fh,0ffh	; 8324  ................
	defb 000h,007h,0c0h,000h,0ffh,0e0h,00fh,0ffh,000h,000h,000h,000h,0ffh,0e0h,00fh,0ffh	; 8334  ................
	defb 000h,008h,010h,000h,0ffh,0e0h,007h,0ffh,000h,010h,010h,000h,0ffh,0c0h,007h,0ffh	; 8344  ................
	defb 000h,010h,008h,000h,0ffh,0c0h,003h,0ffh,000h,021h,088h,000h,0ffh,080h,003h,0ffh	; 8354  .........!......
	defb 000h,002h,040h,000h,0ffh,080h,001h,0ffh,000h,030h,00ch,000h,0ffh,080h,081h,0ffh	; 8364  ..@......0......
	defb 000h,078h,01eh,000h,0ffh,001h,080h,0ffh,000h,030h,00ch,000h,0ffh,003h,0c0h,0ffh	; 8374  .x.......0......
	defb 000h,038h,01ch,000h,0ffh,003h,0c0h,0ffh,000h,038h,01ch,000h,0ffh,083h,0c1h,0ffh	; 8384  .8.......8......
	defb 000h,038h,01ch,000h,0ffh,083h,0c1h,0ffh,000h,030h,00ch,000h,0ffh,087h,0e1h,0ffh	; 8394  .8.......0......
	defb 000h,030h,00ch,000h,0ffh,087h,0e1h,0ffh,000h,000h,000h,000h,0ffh,087h,0e1h,0ffh	; 83a4  .0..............
	defb 000h,010h,008h,000h,0ffh,007h,0e0h,0ffh,000h,0e0h,007h,000h,0feh,007h,0e0h,07fh	; 83b4  ................
	defb 000h,000h,000h,000h,0feh,007h,0e0h,07fh,018h,008h,000h,000h,000h,000h,0ffh,0f8h	; 83c4  ................
	defb 01fh,0ffh,000h,000h,000h,000h,0ffh,0fch,01fh,0ffh,000h,001h,080h,000h,0ffh,0f0h	; 83d4  ................
	defb 00fh,0ffh,000h,009h,0d0h,000h,0ffh,0e0h,007h,0ffh,000h,01bh,0d8h,000h,0ffh,0c0h	; 83e4  ................
	defb 003h,0ffh,000h,03dh,0bch,000h,0ffh,080h,001h,0ffh,000h,03eh,07ch,000h,0ffh,080h	; 83f4  ...=.......>|...
	defb 001h,0ffh,000h,037h,0ach,000h,0ffh,080h,001h,0ffh,000h,033h,02ch,000h,0ffh,080h	; 8404  ...7.......3,...
	defb 001h,0ffh,000h,032h,0cch,000h,0ffh,080h,001h,0ffh,000h,018h,018h,000h,0ffh,080h	; 8414  ...2............
	defb 000h,0ffh,000h,010h,008h,000h,0ffh,000h,000h,0ffh,000h,058h,01ah,000h,0ffh,000h	; 8424  ...........X....
	defb 000h,0ffh,000h,00ah,010h,000h,0ffh,000h,000h,0ffh,000h,0c9h,093h,000h,0feh,000h	; 8434  ................
	defb 000h,07fh,000h,0dch,03bh,000h,0feh,000h,000h,07fh,000h,0d0h,04bh,000h,0feh,001h	; 8444  ....;.......K...
	defb 000h,07fh,000h,048h,012h,000h,0ffh,003h,080h,0ffh,000h,048h,012h,000h,0ffh,001h	; 8454  ...H.......H....
	defb 0c0h,0ffh,000h,064h,026h,000h,0ffh,001h,080h,0ffh,000h,040h,002h,000h,0ffh,01bh	; 8464  ...d&......@....
	defb 0d8h,0ffh,000h,020h,004h,000h,0feh,00fh,0f0h,07fh,001h,0c0h,003h,080h,0fch,00fh	; 8474  ... ............
	defb 0f0h,03fh,000h,000h,000h,000h,0feh,01fh,0f8h,07fh,020h,00ah,000h,000h,000h,000h	; 8484  .?........ .....
	defb 000h,0ffh,0fch,07fh,0ffh,0ffh,000h,002h,080h,000h,000h,0ffh,0f8h,03fh,0ffh,0ffh	; 8494  .............?..
	defb 000h,001h,080h,000h,000h,0ffh,0fch,03fh,0ffh,0ffh,000h,003h,000h,000h,000h,0ffh	; 84a4  .......?........
	defb 0f8h,03fh,0ffh,0ffh,000h,000h,040h,000h,000h,0ffh,0fch,01fh,0ffh,0ffh,000h,000h	; 84b4  .?....@.........
	defb 0c0h,000h,000h,0ffh,0feh,01fh,0ffh,0ffh,000h,000h,0c0h,000h,000h,0ffh,0feh,01fh	; 84c4  ................
	defb 0ffh,0ffh,000h,000h,0e0h,000h,000h,0ffh,0c2h,00fh,0ffh,0ffh,000h,000h,0e0h,000h	; 84d4  ................
	defb 000h,0ffh,080h,00fh,0ffh,0ffh,000h,01ch,070h,000h,000h,0ffh,080h,007h,0ffh,0ffh	; 84e4  ........p.......
	defb 000h,03eh,070h,000h,000h,0ffh,080h,007h,0ffh,0ffh,000h,00eh,058h,000h,000h,0ffh	; 84f4  .>p.........X...
	defb 080h,003h,0ffh,0ffh,000h,000h,0ech,000h,000h,0ffh,0e0h,001h,0ffh,0ffh,000h,000h	; 8504  ................
	defb 0ceh,000h,000h,0ffh,0f8h,000h,0ffh,0ffh,000h,007h,0fch,000h,000h,0efh,0e0h,000h	; 8514  ................
	defb 0ffh,0ffh,010h,01bh,0feh,000h,000h,0c3h,0c0h,000h,07fh,0ffh,034h,035h,0fch,080h	; 8524  ............45..
	defb 000h,080h,000h,000h,01fh,0ffh,01dh,0e8h,0b8h,060h,000h,0c0h,000h,000h,007h,0ffh	; 8534  .........`......
	defb 002h,0a0h,010h,018h,000h,0e0h,007h,000h,003h,0ffh,000h,000h,000h,004h,000h,0fch	; 8544  ................
	defb 01fh,0e0h,001h,0ffh,000h,000h,009h,0c8h,000h,0ffh,0ffh,0e0h,000h,0ffh,000h,000h	; 8554  ................
	defb 008h,0b3h,000h,0ffh,0ffh,0e0h,000h,07fh,000h,000h,00ch,08fh,080h,0ffh,0ffh,0e0h	; 8564  ................
	defb 000h,00fh,000h,000h,003h,002h,0f0h,0ffh,0ffh,0e0h,070h,003h,000h,000h,00ch,000h	; 8574  ..........p.....
	defb 070h,0ffh,0ffh,0e0h,03ch,001h,000h,000h,00eh,0c0h,00ch,0ffh,0ffh,0e0h,01fh,000h	; 8584  p...<...........
	defb 000h,000h,003h,0e0h,006h,0ffh,0ffh,0f0h,003h,0e0h,000h,000h,000h,068h,006h,0ffh	; 8594  .............h..
	defb 0ffh,0fch,001h,0f0h,000h,000h,000h,004h,004h,0ffh,0ffh,0ffh,081h,0f0h,000h,000h	; 85a4  ................
	defb 000h,004h,000h,0ffh,0ffh,0ffh,0e1h,0f9h,000h,000h,000h,004h,000h,0ffh,0ffh,0ffh	; 85b4  ................
	defb 0f1h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0f9h,0ffh,018h,00ch,000h,000h	; 85c4  ................
	defb 000h,000h,000h,000h,0ffh,01fh,0ffh,0ffh,0ffh,0ffh,000h,0e0h,000h,000h,000h,000h	; 85d4  ................
	defb 0feh,00fh,0ffh,0ffh,0ffh,0ffh,000h,020h,000h,000h,000h,000h,0ffh,00fh,0ffh,0ffh	; 85e4  ....... ........
	defb 0ffh,0ffh,000h,070h,000h,000h,000h,000h,0ffh,007h,0ffh,0ffh,0ffh,0ffh,000h,028h	; 85f4  ...p...........(
	defb 000h,000h,000h,000h,0dfh,080h,0ffh,0ffh,0ffh,0ffh,020h,00fh,000h,000h,000h,000h	; 8604  .......... .....
	defb 087h,0c0h,03fh,0ffh,0ffh,0ffh,028h,003h,0c0h,000h,000h,000h,083h,0f0h,01fh,0ffh	; 8614  ..?...(.........
	defb 0ffh,0ffh,038h,001h,0e0h,000h,000h,000h,083h,0c0h,00fh,0ffh,0ffh,0ffh,010h,00ch	; 8624  ..8.............
	defb 050h,000h,000h,000h,0c1h,080h,003h,0ffh,0ffh,0ffh,00ch,01eh,02ch,000h,000h,000h	; 8634  P...........,...
	defb 0e0h,0c0h,001h,0ffh,0ffh,0ffh,007h,007h,034h,000h,000h,000h,0f0h,000h,000h,07fh	; 8644  ........4.......
	defb 0ffh,0ffh,003h,0c0h,066h,000h,000h,000h,0f8h,000h,000h,007h,0ffh,0ffh,001h,0eah	; 8654  ....f...........
	defb 0feh,078h,000h,000h,0fch,000h,000h,000h,0ffh,0ffh,000h,075h,0feh,007h,000h,000h	; 8664  .x.........u....
	defb 0feh,000h,000h,000h,01fh,083h,000h,00ah,0ach,000h,0c0h,074h,0ffh,080h,000h,000h	; 8674  ...........t....
	defb 000h,001h,000h,000h,054h,002h,0e7h,0f4h,0ffh,0f0h,000h,000h,000h,000h,000h,000h	; 8684  ....T...........
	defb 008h,035h,0ffh,0c2h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,002h,008h,07ch,005h	; 8694  .5............|.
	defb 0ffh,0ffh,0f0h,000h,000h,030h,000h,000h,001h,002h,000h,003h,0ffh,0ffh,0f8h,000h	; 86a4  .....0..........
	defb 000h,0f8h,000h,000h,000h,097h,01bh,000h,0ffh,0ffh,0fch,000h,000h,03ch,000h,000h	; 86b4  .............<..
	defb 000h,02fh,0f2h,0c0h,0ffh,0ffh,0ffh,000h,000h,01fh,000h,000h,000h,001h,0e1h,0c0h	; 86c4  ./..............
	defb 0ffh,0ffh,0ffh,0c0h,00ch,01fh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh	; 86d4  ................
	defb 01eh,01fh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,00eh	; 86e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 86f4  ................
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8704  ................
	defb 000h,000h,000h,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,03eh,000h,000h,000h,000h	; 8714  ...........>....
	defb 000h,0f0h,000h,03fh,0ffh,0ffh,0ffh,0ffh,00eh,0ffh,0c0h,000h,000h,000h,000h,0e0h	; 8724  ...?............
	defb 000h,00ch,0ffh,0ffh,0ffh,0ffh,00ah,083h,0f3h,000h,000h,000h,000h,0e0h,000h,000h	; 8734  ................
	defb 01fh,0ffh,0ffh,0ffh,008h,001h,0cfh,0e0h,000h,000h,000h,0e0h,070h,000h,000h,03fh	; 8744  ............p..?
	defb 0ffh,0ffh,000h,000h,0f7h,0efh,0c0h,000h,000h,0f7h,0c0h,000h,000h,00fh,0ffh,0ffh	; 8754  ................
	defb 000h,00eh,06fh,0dch,020h,000h,000h,0f3h,080h,000h,000h,003h,0ffh,0ffh,00ch,01eh	; 8764  ..o. ...........
	defb 07fh,0c0h,02ch,000h,000h,0e1h,080h,000h,000h,000h,0feh,007h,008h,007h,07fh,080h	; 8774  ..,.............
	defb 02fh,000h,070h,0e0h,000h,000h,000h,000h,000h,003h,00eh,0c0h,075h,006h,00fh,0bfh	; 8784  /.p.........u...
	defb 0b8h,0e0h,000h,000h,000h,000h,000h,001h,002h,0b3h,0aah,081h,0e7h,0ffh,000h,0f0h	; 8794  ................
	defb 000h,000h,000h,000h,000h,001h,000h,055h,053h,03ch,049h,0f8h,000h,0fch,000h,000h	; 87a4  .......US<I.....
	defb 000h,000h,000h,07fh,000h,00ah,000h,003h,0cfh,000h,000h,0ffh,080h,000h,040h,000h	; 87b4  ..............@.
	defb 007h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,0f0h,0ffh	; 87c4  ............
