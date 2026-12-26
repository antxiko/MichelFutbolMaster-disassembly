; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - el partido: datos, menus, campeonato y juego (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lc874h:	equ 0x0c874

; ----------------------------------------------------------------------
; DATOS formaciones: Donde se pone cada uno en los 28 saques, 32 bytes por
;   saque: cinco jugadores del equipo 1 y cinco del 2 (linea, dos bytes, y
;   columna) y a quien se maneja en cada equipo. Los 14 primeros los saca el
;   equipo 2: centro, puerta (2), corner (2), banda (4), penalti y falta (4).
;   Los otros 14, los del equipo 1: lo mismo, con los corners antes que los de
;   puerta
;   0x4000..0x4380  (896 bytes)

; ----------------------------------------------------------------------
; ===== LOS DATOS: SAQUES, CAMPO, SONIDOS, PANTALLAS Y DIBUJOS =====
; Estos 16 KB (0x4000-0x7FFF) se cargan en 0x83E8 y se mudan aqui antes de cargar el resto (src/arranque.asm).
; ----------------------------------------------------------------------
DATA_formaciones:
	defb 04ah,001h,06eh,090h,001h,046h,022h,001h,058h,004h,001h,041h,004h,001h,06eh	; 4000  J.n..F".X..A..n
	defb 0e8h,000h,058h,050h,000h,06eh,0beh,000h,058h,0dch,000h,06eh,0dch,000h,041h	; 400f  ..XP.n..X..n..A
	defb 001h,001h	; 401e
	defb 05eh,001h	; 4020
	defb 058h,090h	; 4022
	defb 001h,046h	; 4024
	defb 022h,001h	; 4026
	defb 058h,004h	; 4028
	defb 001h,041h	; 402a
	defb 004h,001h	; 402c
	defb 06eh,0c8h	; 402e
	defb 000h,046h	; 4030
	defb 038h,000h	; 4032
	defb 038h,090h	; 4034
	defb 001h,058h	; 4036
	defb 02ch,001h	; 4038
	defb 06eh,02ch	; 403a
	defb 001h,041h	; 403c
	defb 002h,002h	; 403e
	defb 04ah,001h	; 4040
	defb 06eh,090h	; 4042
	defb 001h,046h	; 4044
	defb 022h,001h	; 4046
	defb 058h,004h	; 4048
	defb 001h,041h	; 404a
	defb 004h,001h	; 404c
	defb 06eh,0beh	; 404e
	defb 000h,058h	; 4050
	defb 050h,000h	; 4052
	defb 06eh,038h	; 4054
	defb 000h,078h	; 4056
	defb 0dch,000h	; 4058
	defb 06eh,0dch	; 405a
	defb 000h,041h	; 405c
	defb 003h,003h	; 405e
	defb 05eh,001h	; 4060
	defb 05ah,095h	; 4062
	defb 001h,082h	; 4064
	defb 095h,001h	; 4066
	defb 02dh,0b3h	; 4068
	defb 001h,058h	; 406a
	defb 022h,001h	; 406c
	defb 058h,072h	; 406e
	defb 001h,032h	; 4070
	defb 0beh,000h	; 4072
	defb 058h,0a4h	; 4074
	defb 001h,058h	; 4076
	defb 0c0h,001h	; 4078
	defb 00ch,081h	; 407a
	defb 001h,082h	; 407c
	defb 004h,004h	; 407e
	defb 05eh,001h	; 4080
	defb 05ah,095h	; 4082
	defb 001h,082h	; 4084
	defb 095h,001h	; 4086
	defb 02dh,0b3h	; 4088
	defb 001h,058h	; 408a
	defb 022h,001h	; 408c
	defb 058h,072h	; 408e
	defb 001h,032h	; 4090
	defb 0beh,000h	; 4092
	defb 058h,0a4h	; 4094
	defb 001h,058h	; 4096
	defb 072h,001h	; 4098
	defb 082h,0c0h	; 409a
	defb 001h,0a4h	; 409c
	defb 005h,005h	; 409e
	defb 0f8h,000h	; 40a0
	defb 058h,090h	; 40a2
	defb 001h,046h	; 40a4
	defb 022h,001h	; 40a6
	defb 058h,004h	; 40a8
	defb 001h,041h	; 40aa
	defb 05ah,000h	; 40ac
	defb 06eh,0a0h	; 40ae
	defb 000h,03ch	; 40b0
	defb 050h,000h	; 40b2
	defb 06eh,0a0h	; 40b4
	defb 000h,00ah	; 40b6
	defb 0dch,000h	; 40b8
	defb 06eh,0dch	; 40ba
	defb 000h,041h	; 40bc
	defb 003h,003h	; 40be
	defb 04ah,001h	; 40c0
	defb 06eh,090h	; 40c2
	defb 001h,046h	; 40c4
	defb 022h,001h	; 40c6
	defb 058h,004h	; 40c8
	defb 001h,041h	; 40ca
	defb 05ah,000h	; 40cc
	defb 050h,0a0h	; 40ce
	defb 000h,0a8h	; 40d0
	defb 050h,000h	; 40d2
	defb 06eh,0beh	; 40d4
	defb 000h,058h	; 40d6
	defb 0dch,000h	; 40d8
	defb 078h,0dch	; 40da
	defb 000h,041h	; 40dc
	defb 001h,001h	; 40de
	defb 0f8h,000h	; 40e0
	defb 058h,090h	; 40e2
	defb 001h,046h	; 40e4
	defb 090h,001h	; 40e6
	defb 058h,004h	; 40e8
	defb 001h,041h	; 40ea
	defb 004h,001h	; 40ec
	defb 06eh,050h	; 40ee
	defb 001h,032h	; 40f0
	defb 050h,000h	; 40f2
	defb 06eh,0beh	; 40f4
	defb 000h,058h	; 40f6
	defb 02ch,001h	; 40f8
	defb 00ah,02ch	; 40fa
	defb 001h,05ah	; 40fc
	defb 004h,004h	; 40fe
	defb 04ah,001h	; 4100
	defb 06eh,090h	; 4102
	defb 001h,046h	; 4104
	defb 086h,001h	; 4106
	defb 058h,004h	; 4108
	defb 001h,041h	; 410a
	defb 004h,001h	; 410c
	defb 06eh,02ch	; 410e
	defb 001h,088h	; 4110
	defb 050h,000h	; 4112
	defb 06eh,0beh	; 4114
	defb 000h,058h	; 4116
	defb 080h,001h	; 4118
	defb 088h,0dch	; 411a
	defb 000h,0a8h	; 411c
	defb 005h,005h	; 411e
	defb 05eh,001h	; 4120
	defb 046h,095h	; 4122
	defb 001h,082h	; 4124
	defb 095h,001h	; 4126
	defb 02dh,040h	; 4128
	defb 001h,058h	; 412a
	defb 022h,001h	; 412c
	defb 058h,08bh	; 412e
	defb 001h,058h	; 4130
	defb 0beh,000h	; 4132
	defb 058h,05eh	; 4134
	defb 001h,058h	; 4136
	defb 081h,001h	; 4138
	defb 02dh,081h	; 413a
	defb 001h,082h	; 413c
	defb 006h,001h	; 413e
	defb 0c2h,001h	; 4140
	defb 046h,095h	; 4142
	defb 001h,082h	; 4144
	defb 095h,001h	; 4146
	defb 02dh,0b3h	; 4148
	defb 001h,058h	; 414a
	defb 022h,001h	; 414c
	defb 058h,090h	; 414e
	defb 001h,032h	; 4150
	defb 0beh,000h	; 4152
	defb 058h,0a0h	; 4154
	defb 000h,032h	; 4156
	defb 081h,001h	; 4158
	defb 02dh,081h	; 415a
	defb 001h,082h	; 415c
	defb 003h,003h	; 415e
	defb 0c2h,001h	; 4160
	defb 046h,095h	; 4162
	defb 001h,082h	; 4164
	defb 095h,001h	; 4166
	defb 02dh,0b3h	; 4168
	defb 001h,058h	; 416a
	defb 022h,001h	; 416c
	defb 058h,0a0h	; 416e
	defb 000h,046h	; 4170
	defb 0a0h,000h	; 4172
	defb 06eh,0a4h	; 4174
	defb 001h,058h	; 4176
	defb 081h,001h	; 4178
	defb 02dh,081h	; 417a
	defb 001h,082h	; 417c
	defb 002h,002h	; 417e
	defb 0c2h,001h	; 4180
	defb 046h,095h	; 4182
	defb 001h,082h	; 4184
	defb 095h,001h	; 4186
	defb 02dh,0b3h	; 4188
	defb 001h,058h	; 418a
	defb 022h,001h	; 418c
	defb 058h,0a0h	; 418e
	defb 000h,046h	; 4190
	defb 0beh,000h	; 4192
	defb 058h,0a4h	; 4194
	defb 001h,058h	; 4196
	defb 02ch,001h	; 4198
	defb 032h,081h	; 419a
	defb 001h,082h	; 419c
	defb 004h,004h	; 419e
	defb 0c2h,001h	; 41a0
	defb 046h,095h	; 41a2
	defb 001h,082h	; 41a4
	defb 095h,001h	; 41a6
	defb 02dh,0b3h	; 41a8
	defb 001h,058h	; 41aa
	defb 022h,001h	; 41ac
	defb 058h,0a0h	; 41ae
	defb 000h,046h	; 41b0
	defb 0beh,000h	; 41b2
	defb 058h,0a4h	; 41b4
	defb 001h,058h	; 41b6
	defb 02ch,001h	; 41b8
	defb 032h,04ah	; 41ba
	defb 001h,078h	; 41bc
	defb 005h,005h	; 41be
	defb 0f8h,000h	; 41c0
	defb 058h,090h	; 41c2
	defb 001h,046h	; 41c4
	defb 022h,001h	; 41c6
	defb 058h,004h	; 41c8
	defb 001h,041h	; 41ca
	defb 004h,001h	; 41cc
	defb 06eh,08ch	; 41ce
	defb 000h,046h	; 41d0
	defb 050h,000h	; 41d2
	defb 06eh,0beh	; 41d4
	defb 000h,058h	; 41d6
	defb 0dch,000h	; 41d8
	defb 06eh,0dch	; 41da
	defb 000h,041h	; 41dc
	defb 001h,001h	; 41de
	defb 022h,001h	; 41e0
	defb 058h,070h	; 41e2
	defb 000h,055h	; 41e4
	defb 05fh,000h	; 41e6
	defb 02dh,05fh	; 41e8
	defb 000h,082h	; 41ea
	defb 01eh,000h	; 41ec
	defb 010h,01eh	; 41ee
	defb 000h,046h	; 41f0
	defb 04bh,000h	; 41f2
	defb 082h,04bh	; 41f4
	defb 000h,02dh	; 41f6
	defb 028h,000h	; 41f8
	defb 058h,0beh	; 41fa
	defb 000h,058h	; 41fc
	defb 005h,005h	; 41fe
	defb 022h,001h	; 4200
	defb 058h,070h	; 4202
	defb 000h,055h	; 4204
	defb 05fh,000h	; 4206
	defb 02dh,01eh	; 4208
	defb 000h,0a0h	; 420a
	defb 05fh,000h	; 420c
	defb 082h,01eh	; 420e
	defb 000h,046h	; 4210
	defb 04bh,000h	; 4212
	defb 082h,04bh	; 4214
	defb 000h,02dh	; 4216
	defb 028h,000h	; 4218
	defb 058h,0beh	; 421a
	defb 000h,058h	; 421c
	defb 004h,004h	; 421e
	defb 040h,001h	; 4220
	defb 038h,090h	; 4222
	defb 001h,046h	; 4224
	defb 0a4h,001h	; 4226
	defb 038h,004h	; 4228
	defb 001h,041h	; 422a
	defb 004h,001h	; 422c
	defb 06eh,064h	; 422e
	defb 000h,046h	; 4230
	defb 050h,000h	; 4232
	defb 06eh,08ch	; 4234
	defb 000h,046h	; 4236
	defb 0dch,000h	; 4238
	defb 06eh,0dch	; 423a
	defb 000h,041h	; 423c
	defb 003h,003h	; 423e
	defb 090h,001h	; 4240
	defb 046h,0a4h	; 4242
	defb 001h,078h	; 4244
	defb 022h,001h	; 4246
	defb 058h,004h	; 4248
	defb 001h,041h	; 424a
	defb 004h,001h	; 424c
	defb 06eh,0e8h	; 424e
	defb 000h,058h	; 4250
	defb 050h,000h	; 4252
	defb 06eh,0beh	; 4254
	defb 000h,058h	; 4256
	defb 0dch,000h	; 4258
	defb 06eh,0dch	; 425a
	defb 000h,041h	; 425c
	defb 002h,002h	; 425e
	defb 0a8h,000h	; 4260
	defb 01eh,090h	; 4262
	defb 001h,046h	; 4264
	defb 022h,001h	; 4266
	defb 058h,004h	; 4268
	defb 001h,041h	; 426a
	defb 004h,001h	; 426c
	defb 00ah,08ch	; 426e
	defb 000h,046h	; 4270
	defb 050h,000h	; 4272
	defb 06eh,0beh	; 4274
	defb 000h,058h	; 4276
	defb 0dch,000h	; 4278
	defb 06eh,0dch	; 427a
	defb 000h,041h	; 427c
	defb 005h,005h	; 427e
	defb 0a0h,000h	; 4280
	defb 08ah,090h	; 4282
	defb 001h,046h	; 4284
	defb 022h,001h	; 4286
	defb 058h,004h	; 4288
	defb 001h,0a8h	; 428a
	defb 004h,001h	; 428c
	defb 06eh,0e8h	; 428e
	defb 000h,058h	; 4290
	defb 050h,000h	; 4292
	defb 06eh,0beh	; 4294
	defb 000h,058h	; 4296
	defb 0dch,000h	; 4298
	defb 06eh,0dch	; 429a
	defb 000h,041h	; 429c
	defb 004h,004h	; 429e
	defb 02ch,001h	; 42a0
	defb 028h,090h	; 42a2
	defb 001h,046h	; 42a4
	defb 022h,001h	; 42a6
	defb 00ah,004h	; 42a8
	defb 001h,041h	; 42aa
	defb 004h,001h	; 42ac
	defb 06eh,08ch	; 42ae
	defb 000h,046h	; 42b0
	defb 050h,000h	; 42b2
	defb 06eh,0beh	; 42b4
	defb 000h,058h	; 42b6
	defb 0dch,000h	; 42b8
	defb 06eh,0dch	; 42ba
	defb 000h,041h	; 42bc
	defb 003h,003h	; 42be
	defb 02ch,001h	; 42c0
	defb 0a8h,090h	; 42c2
	defb 001h,046h	; 42c4
	defb 022h,001h	; 42c6
	defb 058h,004h	; 42c8
	defb 001h,041h	; 42ca
	defb 02ch,001h	; 42cc
	defb 07dh,0e8h	; 42ce
	defb 000h,058h	; 42d0
	defb 050h,000h	; 42d2
	defb 06eh,0beh	; 42d4
	defb 000h,058h	; 42d6
	defb 0dch,000h	; 42d8
	defb 06eh,0dch	; 42da
	defb 000h,041h	; 42dc
	defb 001h,001h	; 42de
	defb 055h,000h	; 42e0
	defb 058h,022h	; 42e2
	defb 001h,058h	; 42e4
	defb 0a0h,000h	; 42e6
	defb 058h,05fh	; 42e8
	defb 000h,023h	; 42ea
	defb 05fh,000h	; 42ec
	defb 088h,069h	; 42ee
	defb 000h,046h	; 42f0
	defb 06eh,000h	; 42f2
	defb 082h,073h	; 42f4
	defb 000h,02dh	; 42f6
	defb 078h,000h	; 42f8
	defb 058h,0beh	; 42fa
	defb 000h,058h	; 42fc
	defb 001h,006h	; 42fe
	defb 05fh,000h	; 4300
	defb 082h,022h	; 4302
	defb 001h,058h	; 4304
	defb 03ch,000h	; 4306
	defb 058h,05fh	; 4308
	defb 000h,02dh	; 430a
	defb 0a0h,000h	; 430c
	defb 046h,01eh	; 430e
	defb 000h,046h	; 4310
	defb 04bh,000h	; 4312
	defb 082h,04bh	; 4314
	defb 000h,02dh	; 4316
	defb 028h,000h	; 4318
	defb 058h,0beh	; 431a
	defb 000h,058h	; 431c
	defb 005h,005h	; 431e
	defb 05fh,000h	; 4320
	defb 02dh,022h	; 4322
	defb 001h,058h	; 4324
	defb 03ch,000h	; 4326
	defb 058h,0a0h	; 4328
	defb 000h,06eh	; 432a
	defb 05fh,000h	; 432c
	defb 082h,01eh	; 432e
	defb 000h,046h	; 4330
	defb 04bh,000h	; 4332
	defb 082h,04bh	; 4334
	defb 000h,02dh	; 4336
	defb 028h,000h	; 4338
	defb 058h,0beh	; 433a
	defb 000h,058h	; 433c
	defb 004h,004h	; 433e
	defb 0a0h,000h	; 4340
	defb 06eh,022h	; 4342
	defb 001h,058h	; 4344
	defb 02ch,001h	; 4346
	defb 032h,03ch	; 4348
	defb 000h,058h	; 434a
	defb 05fh,000h	; 434c
	defb 02dh,01eh	; 434e
	defb 000h,046h	; 4350
	defb 04bh,000h	; 4352
	defb 082h,04bh	; 4354
	defb 000h,02dh	; 4356
	defb 028h,000h	; 4358
	defb 058h,0beh	; 435a
	defb 000h,058h	; 435c
	defb 003h,003h	; 435e
	defb 0a0h,000h	; 4360
	defb 06eh,05eh	; 4362
	defb 001h,082h	; 4364
	defb 022h,001h	; 4366
	defb 058h,03ch	; 4368
	defb 000h,058h	; 436a
	defb 05fh,000h	; 436c
	defb 02dh,01eh	; 436e
	defb 000h,046h	; 4370
	defb 04bh,000h	; 4372
	defb 082h,04bh	; 4374
	defb 000h,02dh	; 4376
	defb 028h,000h	; 4378
	defb 058h,0beh	; 437a
	defb 000h,058h	; 437c
	defb 002h,002h	; 437e

; ----------------------------------------------------------------------
; DATOS mapa_campo: El campo: 31 filas de 23 fichas de 16 x 16. Con el bit 7,
;   la ficha se pinta de abajo arriba
;   0x4380..0x4649  (713 bytes)
DATA_mapa_campo:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 4380  .......................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 4397  .......................
	defb 007h,007h,000h,001h,001h,018h,001h,018h,001h,001h,001h,001h,001h,001h,001h,019h,001h,019h,001h,001h,002h,007h,007h	; 43ae  .......................
	defb 004h,004h,003h,004h,004h,003h,004h,003h,004h,004h,004h,004h,004h,004h,004h,005h,004h,005h,004h,004h,005h,004h,004h	; 43c5  .......................
	defb 007h,007h,006h,007h,007h,006h,007h,096h,081h,081h,081h,081h,081h,081h,081h,097h,007h,008h,007h,007h,008h,007h,007h	; 43dc  .......................
	defb 004h,004h,003h,004h,004h,003h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,005h,004h,004h,005h,004h,004h	; 43f3  .......................
	defb 007h,007h,006h,007h,007h,096h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,097h,007h,007h,008h,007h,007h	; 440a  .......................
	defb 004h,004h,003h,004h,004h,004h,004h,004h,004h,089h,08ah,08bh,08ch,08dh,004h,004h,004h,004h,004h,004h,005h,004h,004h	; 4421  .......................
	defb 007h,007h,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,007h,007h	; 4438  .......................
	defb 004h,004h,003h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,005h,004h,004h	; 444f  .......................
	defb 007h,007h,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,007h,007h	; 4466  .......................
	defb 004h,004h,003h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,005h,004h,004h	; 447d  .......................
	defb 007h,007h,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,007h,007h	; 4494  .......................
	defb 004h,004h,003h,004h,004h,004h,004h,004h,004h,009h,00ah,00bh,00ch,00dh,004h,004h,004h,004h,004h,004h,005h,004h,004h	; 44ab  .......................
	defb 007h,007h,006h,007h,007h,007h,007h,007h,007h,00eh,007h,007h,007h,00fh,007h,007h,007h,007h,007h,007h,008h,007h,007h	; 44c2  .......................
	defb 004h,004h,013h,014h,014h,014h,014h,014h,014h,010h,014h,011h,014h,012h,014h,014h,014h,014h,014h,014h,015h,004h,004h	; 44d9  .......................
	defb 087h,087h,086h,087h,087h,087h,087h,087h,087h,08eh,087h,087h,087h,08fh,087h,087h,087h,087h,087h,087h,088h,087h,087h	; 44f0  .......................
	defb 084h,084h,083h,084h,084h,084h,084h,084h,084h,089h,08ah,08bh,08ch,08dh,084h,084h,084h,084h,084h,084h,085h,084h,084h	; 4507  .......................
	defb 087h,087h,086h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,088h,087h,087h	; 451e  .......................
	defb 084h,084h,083h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,085h,084h,084h	; 4535  .......................
	defb 087h,087h,086h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,088h,087h,087h	; 454c  .......................
	defb 084h,084h,083h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,085h,084h,084h	; 4563  .......................
	defb 087h,087h,086h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,088h,087h,087h	; 457a  .......................
	defb 084h,084h,083h,084h,084h,084h,084h,084h,084h,009h,00ah,00bh,00ch,00dh,084h,084h,084h,084h,084h,084h,085h,084h,084h	; 4591  .......................
	defb 087h,087h,086h,087h,087h,016h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,017h,087h,087h,088h,087h,087h	; 45a8  .......................
	defb 084h,084h,083h,084h,084h,083h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,085h,084h,084h,085h,084h,084h	; 45bf  .......................
	defb 087h,087h,086h,087h,087h,086h,087h,016h,001h,001h,001h,001h,001h,001h,001h,017h,087h,088h,087h,087h,088h,087h,087h	; 45d6  .......................
	defb 084h,084h,083h,084h,084h,083h,084h,083h,084h,084h,084h,084h,084h,084h,084h,085h,084h,085h,084h,084h,085h,084h,084h	; 45ed  .......................
	defb 087h,087h,080h,081h,081h,098h,081h,098h,081h,081h,081h,081h,081h,081h,081h,099h,081h,099h,081h,081h,082h,087h,087h	; 4604  .......................
	defb 084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h	; 461b  .......................
	defb 087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h,087h	; 4632  .......................

; ----------------------------------------------------------------------
; DATOS sonido_toque: El golpeo flojo, el control y el poste. Dos bytes por
;   paso: volumen, tono o ruido y tono; acaba en 0xFF
;   0x4649..0x4658  (15 bytes)
DATA_sonido_toque:
	defb 0f4h,0c8h	; 4649
	defb 0e5h,05eh	; 464b
	defb 0d5h,0f4h	; 464d
	defb 0c6h,08ah	; 464f
	defb 0b7h,020h	; 4651
	defb 0a7h,0b6h	; 4653
	defb 094h,04ch	; 4655
	defb 0ffh	; 4657

; ----------------------------------------------------------------------
; DATOS sonido_gol: El rugido del gol
;   0x4658..0x46b5  (93 bytes)
DATA_sonido_gol:
	defb 0a6h,008h,0b6h,012h,0c6h,01ch,0d6h,026h,0e6h,030h,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 4658  .......&.0.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 4668  .:.:.:.:.:.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 4678  .:.:.:.:.:.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0e6h,044h	; 4688  .:.:.:.:.:.:.:.D
	defb 0d6h,04eh,0c6h,058h,0b6h,062h,0a6h,06ch,096h,076h,086h,080h,076h,08ah,066h,094h	; 4698  .N.X.b.l.v..v.f.
	defb 056h,09eh,046h,0a8h,036h,0b2h,026h,0bch,016h,0c6h,006h,0d0h,0ffh	; 46a8  V.F.6.&......

; ----------------------------------------------------------------------
; DATOS sonido_entrada: La entrada al suelo
;   0x46b5..0x46cc  (23 bytes)
DATA_sonido_entrada:
	defb 044h,0c8h	; 46b5
	defb 055h,090h	; 46b7
	defb 066h,058h	; 46b9
	defb 077h,020h	; 46bb
	defb 087h,0e8h	; 46bd
	defb 094h,0b0h	; 46bf
	defb 0a5h,078h	; 46c1
	defb 0b6h,040h	; 46c3
	defb 0c7h,008h	; 46c5
	defb 0d7h,0d0h	; 46c7
	defb 0ech,098h	; 46c9
	defb 0ffh	; 46cb

; ----------------------------------------------------------------------
; DATOS sonido_saque: Los saques de banda y del portero
;   0x46cc..0x46db  (15 bytes)
DATA_sonido_saque:
	defb 0a1h,02ch	; 46cc
	defb 0b1h,090h	; 46ce
	defb 0c1h,0f4h	; 46d0
	defb 0d2h,058h	; 46d2
	defb 0e2h,0bch	; 46d4
	defb 0f3h,020h	; 46d6
	defb 0f3h,084h	; 46d8
	defb 0ffh	; 46da

; ----------------------------------------------------------------------
; DATOS sonido_silbato: El silbato: once veces la misma pareja
;   0x46db..0x4708  (45 bytes)
DATA_sonido_silbato:
	defb 0f0h,026h,050h,03ch	; 46db
	defb 0f0h,026h,050h,03ch	; 46df
	defb 0f0h,026h,050h,03ch	; 46e3
	defb 0f0h,026h,050h,03ch	; 46e7
	defb 0f0h,026h,050h,03ch	; 46eb
	defb 0f0h,026h,050h,03ch	; 46ef
	defb 0f0h,026h,050h,03ch	; 46f3
	defb 0f0h,026h,050h,03ch	; 46f7
	defb 0f0h,026h,050h,03ch	; 46fb
	defb 0f0h,026h,050h,03ch	; 46ff
	defb 0f0h,026h,050h,03ch	; 4703
	defb 0ffh	; 4707

; ----------------------------------------------------------------------
; DATOS sonido_pitido: El de los menus
;   0x4708..0x4719  (17 bytes)
DATA_sonido_pitido:
	defb 0f0h,032h	; 4708
	defb 0f0h,04bh	; 470a
	defb 0f0h,064h	; 470c
	defb 0f0h,07dh	; 470e
	defb 0f0h,096h	; 4710
	defb 0f0h,0afh	; 4712
	defb 0f0h,0c8h	; 4714
	defb 0f0h,0e1h	; 4716
	defb 0ffh	; 4718

; ----------------------------------------------------------------------
; DATOS pantalla_portada: Las piezas de la portada: pieza, linea, columna (de
;   cuatro en cuatro puntos) y cuantas veces (bit 7: hacia abajo). Acaba en
;   255
;   0x4719..0x477e  (101 bytes)
DATA_pantalla_portada:
	defb 01dh,038h,008h,000h	; 4719
	defb 001h,038h,00ah,016h	; 471d
	defb 01eh,038h,036h,000h	; 4721
	defb 008h,040h,036h,089h	; 4725
	defb 006h,040h,008h,08bh	; 4729
	defb 01fh,098h,008h,000h	; 472d
	defb 00dh,098h,00ah,012h	; 4731
	defb 01dh,088h,02eh,000h	; 4735
	defb 001h,088h,030h,007h	; 4739
	defb 01eh,088h,03eh,000h	; 473d
	defb 008h,090h,03eh,085h	; 4741
	defb 020h,0b8h,03eh,000h	; 4745
	defb 006h,090h,02eh,085h	; 4749
	defb 01fh,0b8h,02eh,000h	; 474d
	defb 00dh,0b8h,030h,007h	; 4751
	defb 02fh,090h,030h,000h	; 4755
	defb 012h,0b0h,036h,004h	; 4759
	defb 016h,0b0h,000h,000h	; 475d
	defb 016h,0a8h,002h,000h	; 4761
	defb 012h,040h,00ch,015h	; 4765
	defb 012h,050h,00ch,015h	; 4769
	defb 012h,060h,00ch,015h	; 476d
	defb 012h,070h,00ch,015h	; 4771
	defb 012h,080h,00ch,015h	; 4775
	defb 012h,090h,00ch,011h	; 4779
	defb 0ffh	; 477d

; ----------------------------------------------------------------------
; DATOS pantalla_recuadro: El recuadro de los menus con las ocho banderas
;   (piezas 39 a 46, desde 0x47B6)
;   0x477e..0x480b  (141 bytes)
DATA_pantalla_recuadro:
	defb 01dh,020h,00ah,000h	; 477e
	defb 001h,020h,00ch,013h	; 4782
	defb 01eh,020h,032h,000h	; 4786
	defb 006h,028h,00ah,000h	; 478a
	defb 008h,028h,032h,000h	; 478e
	defb 01fh,030h,00ah,000h	; 4792
	defb 00dh,030h,00ch,013h	; 4796
	defb 020h,030h,032h,000h	; 479a
	defb 012h,028h,00ch,013h	; 479e
	defb 01dh,040h,00ah,000h	; 47a2
	defb 001h,040h,00ch,013h	; 47a6
	defb 01eh,040h,032h,000h	; 47aa
	defb 006h,048h,00ah,087h	; 47ae
	defb 008h,048h,032h,087h	; 47b2
	defb 027h,050h,010h,000h	; 47b6
	defb 028h,050h,018h,000h	; 47ba
	defb 029h,050h,020h,000h	; 47be
	defb 02ah,050h,028h,000h	; 47c2
	defb 02bh,068h,010h,000h	; 47c6
	defb 02ch,068h,018h,000h	; 47ca
	defb 02dh,068h,020h,000h	; 47ce
	defb 02eh,068h,028h,000h	; 47d2
	defb 01fh,080h,00ah,000h	; 47d6
	defb 00dh,080h,00ch,013h	; 47da
	defb 020h,080h,032h,000h	; 47de
	defb 01dh,090h,00ah,000h	; 47e2
	defb 001h,090h,00ch,013h	; 47e6
	defb 01eh,090h,032h,000h	; 47ea
	defb 006h,098h,00ah,082h	; 47ee
	defb 008h,098h,032h,082h	; 47f2
	defb 01fh,0a8h,00ah,000h	; 47f6
	defb 00dh,0a8h,00ch,013h	; 47fa
	defb 020h,0a8h,032h,000h	; 47fe
	defb 012h,098h,00ch,013h	; 4802
	defb 012h,0a0h,00ch,013h	; 4806
	defb 0ffh	; 480a

; ----------------------------------------------------------------------
; DATOS pantalla_partido: El marco del partido, con las barras de fuerza y el
;   marcador. Los colores y las banderas (0x488B-0x489A) los cambia 0x83DC
;   0x480b..0x48a0  (149 bytes)
DATA_pantalla_partido:
	defb 000h,000h,004h,000h	; 480b
	defb 001h,000h,00ah,012h	; 480f
	defb 002h,000h,02eh,000h	; 4813
	defb 004h,008h,004h,092h	; 4817
	defb 003h,008h,000h,000h	; 481b
	defb 005h,008h,02eh,000h	; 481f
	defb 006h,010h,000h,08fh	; 4823
	defb 007h,010h,02eh,090h	; 4827
	defb 008h,010h,03eh,083h	; 482b
	defb 009h,028h,02eh,000h	; 482f
	defb 00ah,030h,02eh,083h	; 4833
	defb 005h,040h,02eh,000h	; 4837
	defb 008h,048h,03eh,087h	; 483b
	defb 009h,080h,02eh,000h	; 483f
	defb 00ah,088h,02eh,082h	; 4843
	defb 00bh,088h,000h,000h	; 4847
	defb 00ch,098h,004h,000h	; 484b
	defb 00dh,098h,00ah,012h	; 484f
	defb 00eh,098h,02eh,000h	; 4853
	defb 00fh,0a0h,004h,000h	; 4857
	defb 010h,0b0h,008h,015h	; 485b
	defb 011h,0a0h,032h,000h	; 485f
	defb 021h,050h,036h,082h	; 4863
	defb 012h,070h,030h,007h	; 4867
	defb 012h,010h,030h,007h	; 486b
	defb 012h,018h,030h,007h	; 486f
	defb 021h,020h,030h,007h	; 4873
	defb 021h,078h,030h,007h	; 4877
	defb 012h,068h,030h,007h	; 487b
	defb 013h,010h,002h,08fh	; 487f
	defb 012h,0a0h,008h,015h	; 4883
	defb 012h,0a8h,008h,015h	; 4887
	defb 022h,048h,030h,000h	; 488b
	defb 023h,048h,038h,000h	; 488f
	defb 02ah,050h,030h,000h	; 4893
	defb 027h,050h,038h,000h	; 4897
	defb 013h,010h,002h,08fh	; 489b
	defb 0ffh	; 489f

; ----------------------------------------------------------------------
; DATOS pantalla_resultados: Los cuatro partidos de la jornada
;   0x48a0..0x49f5  (341 bytes)
DATA_pantalla_resultados:
	defb 01dh,010h,00ah,000h	; 48a0
	defb 001h,010h,00ch,014h	; 48a4
	defb 01eh,010h,034h,000h	; 48a8
	defb 006h,018h,00ah,000h	; 48ac
	defb 008h,018h,034h,000h	; 48b0
	defb 01fh,020h,00ah,000h	; 48b4
	defb 020h,020h,034h,000h	; 48b8
	defb 00dh,020h,00ch,014h	; 48bc
	defb 012h,018h,00ch,014h	; 48c0
	defb 01dh,030h,008h,000h	; 48c4
	defb 001h,030h,00ah,00ah	; 48c8
	defb 01eh,030h,01ch,000h	; 48cc
	defb 01dh,030h,022h,000h	; 48d0
	defb 001h,030h,024h,009h	; 48d4
	defb 01eh,030h,036h,000h	; 48d8
	defb 006h,038h,008h,000h	; 48dc
	defb 006h,038h,022h,000h	; 48e0
	defb 008h,038h,01ch,000h	; 48e4
	defb 008h,038h,036h,000h	; 48e8
	defb 01fh,040h,008h,000h	; 48ec
	defb 00dh,040h,00ah,009h	; 48f0
	defb 020h,040h,01ch,000h	; 48f4
	defb 01fh,040h,022h,000h	; 48f8
	defb 00dh,040h,024h,009h	; 48fc
	defb 020h,040h,036h,000h	; 4900
	defb 012h,038h,00ah,009h	; 4904
	defb 012h,038h,024h,009h	; 4908
	defb 01dh,048h,008h,000h	; 490c
	defb 001h,048h,00ah,009h	; 4910
	defb 01eh,048h,01ch,000h	; 4914
	defb 01dh,048h,022h,000h	; 4918
	defb 001h,048h,024h,009h	; 491c
	defb 01eh,048h,036h,000h	; 4920
	defb 006h,050h,008h,08bh	; 4924
	defb 006h,050h,022h,08bh	; 4928
	defb 008h,050h,01ch,08bh	; 492c
	defb 008h,050h,036h,08bh	; 4930
	defb 01fh,0a8h,008h,000h	; 4934
	defb 00dh,0a8h,00ah,009h	; 4938
	defb 020h,0a8h,01ch,000h	; 493c
	defb 01fh,0a8h,022h,000h	; 4940
	defb 00dh,0a8h,024h,009h	; 4944
	defb 020h,0a8h,036h,000h	; 4948
	defb 021h,050h,00ah,009h	; 494c
	defb 021h,050h,024h,009h	; 4950
	defb 021h,058h,00ah,009h	; 4954
	defb 021h,058h,024h,009h	; 4958
	defb 021h,060h,00ah,009h	; 495c
	defb 021h,060h,024h,009h	; 4960
	defb 021h,068h,00ah,009h	; 4964
	defb 021h,068h,024h,009h	; 4968
	defb 021h,070h,00ah,009h	; 496c
	defb 021h,070h,024h,009h	; 4970
	defb 021h,078h,00ah,009h	; 4974
	defb 021h,078h,024h,009h	; 4978
	defb 021h,080h,00ah,009h	; 497c
	defb 021h,080h,024h,009h	; 4980
	defb 021h,088h,00ah,009h	; 4984
	defb 021h,088h,024h,009h	; 4988
	defb 021h,090h,00ah,009h	; 498c
	defb 021h,090h,024h,009h	; 4990
	defb 021h,098h,00ah,009h	; 4994
	defb 021h,098h,024h,009h	; 4998
	defb 021h,0a0h,00ah,009h	; 499c
	defb 021h,0a0h,024h,009h	; 49a0
	defb 018h,070h,00ch,000h	; 49a4
	defb 017h,070h,018h,000h	; 49a8
	defb 018h,098h,00ch,000h	; 49ac
	defb 017h,098h,018h,000h	; 49b0
	defb 012h,098h,00eh,005h	; 49b4
	defb 012h,070h,00eh,005h	; 49b8
	defb 012h,070h,028h,005h	; 49bc
	defb 012h,098h,028h,005h	; 49c0
	defb 017h,070h,032h,000h	; 49c4
	defb 017h,098h,032h,000h	; 49c8
	defb 018h,070h,026h,000h	; 49cc
	defb 018h,098h,026h,000h	; 49d0
	defb 028h,058h,00ch,000h	; 49d4
	defb 028h,058h,014h,000h	; 49d8
	defb 028h,080h,00ch,000h	; 49dc
	defb 028h,080h,014h,000h	; 49e0
	defb 028h,058h,026h,000h	; 49e4
	defb 028h,058h,02eh,000h	; 49e8
	defb 028h,080h,026h,000h	; 49ec
	defb 028h,080h,02eh,000h	; 49f0
	defb 0ffh	; 49f4

; ----------------------------------------------------------------------
; DATOS pantalla_clasificacion: Los dos grupos
;   0x49f5..0x4ad6  (225 bytes)
DATA_pantalla_clasificacion:
	defb 01dh,008h,004h,000h	; 49f5
	defb 001h,008h,006h,01ah	; 49f9
	defb 01eh,008h,03ah,000h	; 49fd
	defb 006h,010h,004h,083h	; 4a01
	defb 01fh,028h,004h,000h	; 4a05
	defb 00dh,028h,006h,01ah	; 4a09
	defb 020h,028h,03ah,000h	; 4a0d
	defb 008h,010h,03ah,083h	; 4a11
	defb 012h,010h,006h,01ah	; 4a15
	defb 012h,018h,006h,01ah	; 4a19
	defb 012h,020h,006h,01ah	; 4a1d
	defb 01dh,038h,00eh,000h	; 4a21
	defb 001h,038h,010h,010h	; 4a25
	defb 01eh,038h,030h,000h	; 4a29
	defb 006h,040h,00eh,08dh	; 4a2d
	defb 008h,040h,030h,08dh	; 4a31
	defb 01fh,0a8h,00eh,000h	; 4a35
	defb 00dh,0a8h,010h,010h	; 4a39
	defb 020h,0a8h,030h,000h	; 4a3d
	defb 021h,040h,010h,010h	; 4a41
	defb 021h,048h,010h,010h	; 4a45
	defb 021h,050h,010h,010h	; 4a49
	defb 021h,058h,010h,010h	; 4a4d
	defb 021h,060h,010h,010h	; 4a51
	defb 021h,068h,010h,010h	; 4a55
	defb 021h,070h,010h,010h	; 4a59
	defb 021h,078h,010h,010h	; 4a5d
	defb 021h,080h,010h,010h	; 4a61
	defb 021h,088h,010h,010h	; 4a65
	defb 021h,090h,010h,010h	; 4a69
	defb 021h,098h,010h,010h	; 4a6d
	defb 021h,0a0h,010h,010h	; 4a71
	defb 017h,050h,018h,000h	; 4a75
	defb 017h,068h,018h,000h	; 4a79
	defb 017h,080h,018h,000h	; 4a7d
	defb 017h,098h,018h,000h	; 4a81
	defb 012h,050h,01ah,002h	; 4a85
	defb 012h,068h,01ah,002h	; 4a89
	defb 012h,080h,01ah,002h	; 4a8d
	defb 012h,098h,01ah,002h	; 4a91
	defb 012h,050h,022h,002h	; 4a95
	defb 012h,068h,022h,002h	; 4a99
	defb 012h,080h,022h,002h	; 4a9d
	defb 012h,098h,022h,002h	; 4aa1
	defb 018h,050h,026h,000h	; 4aa5
	defb 018h,068h,026h,000h	; 4aa9
	defb 018h,080h,026h,000h	; 4aad
	defb 018h,098h,026h,000h	; 4ab1
	defb 028h,048h,012h,000h	; 4ab5
	defb 028h,060h,012h,000h	; 4ab9
	defb 028h,078h,012h,000h	; 4abd
	defb 028h,090h,012h,000h	; 4ac1
	defb 028h,048h,028h,000h	; 4ac5
	defb 028h,060h,028h,000h	; 4ac9
	defb 028h,078h,028h,000h	; 4acd
	defb 028h,090h,028h,000h	; 4ad1
	defb 0ffh	; 4ad5

; ----------------------------------------------------------------------
; DATOS pantalla_finales: Las semifinales y la final
;   0x4ad6..0x4bd7  (257 bytes)
DATA_pantalla_finales:
	defb 01dh,010h,006h,000h	; 4ad6
	defb 001h,010h,008h,018h	; 4ada
	defb 01eh,010h,038h,000h	; 4ade
	defb 01dh,010h,020h,000h	; 4ae2
	defb 01eh,010h,01eh,000h	; 4ae6
	defb 006h,018h,006h,087h	; 4aea
	defb 012h,018h,008h,018h	; 4aee
	defb 021h,020h,008h,018h	; 4af2
	defb 021h,028h,008h,018h	; 4af6
	defb 021h,030h,008h,018h	; 4afa
	defb 021h,038h,008h,018h	; 4afe
	defb 021h,040h,008h,018h	; 4b02
	defb 021h,048h,008h,018h	; 4b06
	defb 008h,018h,01eh,087h	; 4b0a
	defb 006h,018h,020h,087h	; 4b0e
	defb 008h,018h,038h,087h	; 4b12
	defb 01fh,050h,006h,000h	; 4b16
	defb 00dh,050h,008h,018h	; 4b1a
	defb 020h,050h,038h,000h	; 4b1e
	defb 020h,050h,01eh,000h	; 4b22
	defb 01fh,050h,020h,000h	; 4b26
	defb 018h,040h,00ch,000h	; 4b2a
	defb 018h,040h,026h,000h	; 4b2e
	defb 017h,040h,018h,000h	; 4b32
	defb 017h,040h,032h,000h	; 4b36
	defb 012h,040h,00eh,005h	; 4b3a
	defb 012h,040h,028h,005h	; 4b3e
	defb 01dh,060h,002h,000h	; 4b42
	defb 001h,060h,004h,01ch	; 4b46
	defb 01eh,060h,03ch,000h	; 4b4a
	defb 006h,068h,002h,087h	; 4b4e
	defb 021h,068h,004h,01ch	; 4b52
	defb 021h,070h,004h,01ch	; 4b56
	defb 021h,078h,004h,01ch	; 4b5a
	defb 021h,080h,004h,01ch	; 4b5e
	defb 021h,088h,004h,01ch	; 4b62
	defb 021h,090h,004h,01ch	; 4b66
	defb 021h,098h,004h,01ch	; 4b6a
	defb 012h,068h,004h,009h	; 4b6e
	defb 01eh,060h,016h,000h	; 4b72
	defb 01dh,060h,018h,000h	; 4b76
	defb 008h,068h,016h,087h	; 4b7a
	defb 006h,068h,018h,087h	; 4b7e
	defb 008h,068h,03ch,087h	; 4b82
	defb 00dh,0a0h,004h,01ch	; 4b86
	defb 01fh,0a0h,002h,000h	; 4b8a
	defb 01fh,0a0h,018h,000h	; 4b8e
	defb 020h,0a0h,016h,000h	; 4b92
	defb 020h,0a0h,03ch,000h	; 4b96
	defb 018h,090h,006h,000h	; 4b9a
	defb 017h,090h,012h,000h	; 4b9e
	defb 012h,090h,008h,005h	; 4ba2
	defb 012h,070h,024h,00bh	; 4ba6
	defb 012h,078h,024h,00bh	; 4baa
	defb 012h,088h,024h,00bh	; 4bae
	defb 012h,090h,024h,00bh	; 4bb2
	defb 028h,028h,00ch,000h	; 4bb6
	defb 028h,028h,014h,000h	; 4bba
	defb 028h,028h,026h,000h	; 4bbe
	defb 028h,028h,02eh,000h	; 4bc2
	defb 028h,078h,006h,000h	; 4bc6
	defb 028h,078h,00eh,000h	; 4bca
	defb 028h,070h,01ch,000h	; 4bce
	defb 028h,088h,01ch,000h	; 4bd2
	defb 0ffh	; 4bd6

; ----------------------------------------------------------------------
; DATOS tabla_pantallas: Donde empieza cada una, contado desde 0x4719
;   0x4bd7..0x4be3  (12 bytes)
DATA_tabla_pantallas:
	defw 00000h,00065h,000f2h,00187h,002dch,003bdh	; 4bd7

; ----------------------------------------------------------------------
; DATOS fichas_campo: 26 fichas de 16 x 16 puntos, dos bytes por linea
;   0x4be3..0x4f23  (832 bytes)
DATA_fichas_campo:
	defb 000h,000h,07fh,0ffh,07fh,0ffh,060h,060h,06fh,06fh,06eh,0dbh,06dh,0dfh,06bh,0bdh	; 4be3  ......``oon.m.k.
	defb 067h,077h,07eh,0ffh,079h,0bfh,067h,0f5h,06fh,0ffh,06dh,0cfh,06fh,07bh,06fh,0ffh	; 4bf3  gw~.y.g.o.m.o{o.
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0dfh,0fbh,0ffh,0bfh,0fch	; 4c03  ................
	defb 0ffh,0bfh,0f5h,0ffh,0dfh,0f7h,0ffh,0bfh,0ffh,0fdh,0dbh,0fbh,0efh,0efh,0ffh,0ffh	; 4c13  ................
	defb 000h,000h,0ffh,0feh,0ffh,0feh,006h,006h,0f6h,0f6h,0dbh,076h,0fbh,0b6h,0bdh,0d6h	; 4c23  ...........v....
	defb 0eeh,0e6h,0bfh,07eh,0fdh,09eh,0afh,0e6h,0feh,0f6h,0f3h,0b6h,0deh,0f6h,0ffh,0f6h	; 4c33  ...~............
	defb 06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh	; 4c43  o.o.o.o.o.o.o.o.
	defb 06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh	; 4c53  o.o.o.o.o.o.o.o.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c73  ................
	defb 0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h	; 4c83  ................
	defb 0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h	; 4c93  ................
	defb 06fh,0ffh,06bh,0edh,06fh,0ffh,06fh,07fh,06dh,0fbh,06fh,0bfh,06bh,0f7h,06fh,0ffh	; 4ca3  o.k.o.o.m.o.k.o.
	defb 06fh,07eh,06fh,0ffh,06fh,0cfh,06fh,0ffh,06ch,0ddh,06fh,0feh,06eh,0efh,06fh,0ffh	; 4cb3  o~o.o.o.l.o.n.o.
	defb 0ffh,0ffh,0feh,0f7h,0efh,0efh,0fbh,0ffh,0ffh,07bh,0b7h,0ffh,0ffh,0feh,0fdh,0f7h	; 4cc3  .........{......
	defb 0afh,0ffh,0fbh,03fh,0ffh,0fdh,06fh,0bfh,0feh,0f7h,0ffh,0ffh,0f3h,0fdh,07eh,0bfh	; 4cd3  ...?..o.......~.
	defb 0ffh,0f6h,0beh,0d6h,0fbh,0f6h,0beh,0f6h,0efh,0b6h,0fdh,0f6h,0efh,0d6h,0ffh,0f6h	; 4ce3  ................
	defb 076h,0f6h,0ffh,0d6h,0bbh,0f6h,0ffh,0b6h,0bbh,076h,0ffh,0f6h,0f7h,076h,0ffh,0f6h	; 4cf3  v........v...v..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0fdh,0ffh,0fbh,0ffh,0f7h,0ffh,0eeh	; 4d13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0e3h,0ffh,01fh,0fch,0feh	; 4d23  ................
	defb 0f3h,0f1h,0cfh,08fh,0beh,07fh,079h,0ffh,0e7h,0ffh,0dfh,0ffh,03fh,0ffh,0ffh,0ffh	; 4d33  ......y.....?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,003h,03fh,0fch,0ffh,0ffh,0e0h,007h,01fh,0f8h	; 4d43  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0c7h,0ffh,0f8h,0ffh,07fh,03fh	; 4d63  ........?......?
	defb 08fh,0cfh,0f1h,0f3h,0feh,07dh,0ffh,09eh,0ffh,0e7h,0ffh,0fbh,0ffh,0fch,0ffh,0ffh	; 4d73  .....}..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0bfh,0ffh,0dfh,0ffh,0efh,0ffh,077h,0ffh	; 4d93  ..............w.
	defb 0ffh,0ddh,0b6h,0bah,0ffh,077h,0eeh,0efh,0fdh,0deh,0ddh,0bfh,0fbh,05dh,0b7h,07fh	; 4da3  .....w.......]..
	defb 0f6h,0ffh,0eeh,0efh,0edh,0bfh,0ddh,0ffh,0dbh,0fdh,0bbh,0dfh,0b7h,07fh,0b7h,0efh	; 4db3  ................
	defb 0bbh,0ffh,05dh,06fh,0eeh,0fdh,0f7h,077h,07bh,0bbh,0fdh,0bfh,0bah,0dfh,0feh,0edh	; 4dc3  ..]o...w{.......
	defb 0ffh,06fh,0f7h,077h,0fdh,0b7h,0ffh,0bbh,0bfh,0dbh,0fbh,0ddh,0feh,0edh,0f7h,0edh	; 4dd3  .o.w............
	defb 0b7h,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,060h,000h,07fh,0ffh	; 4de3  ..o.o.o.o.o.`...
	defb 07fh,0ffh,060h,000h,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,0b7h,0ffh	; 4df3  ..`.o.o.o.o.o...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,001h,0c0h,0ffh,0ffh	; 4e03  ...........?....
	defb 0ffh,0ffh,001h,0c0h,0feh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e13  .....?..........
	defb 0ffh,0edh,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,000h,006h,0ffh,0feh	; 4e23  ................
	defb 0ffh,0feh,000h,006h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0edh	; 4e33  ................
	defb 06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,060h,000h,07fh,0ffh	; 4e43  o.o.o.o.o.o.`...
	defb 07fh,0ffh,060h,000h,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh,06fh,0ffh	; 4e53  ..`.o.o.o.o.o.o.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh	; 4e63  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e73  ................
	defb 0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,000h,006h,0ffh,0feh	; 4e83  ................
	defb 0ffh,0feh,000h,006h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h,0ffh,0f6h	; 4e93  ................
	defb 000h,000h,07fh,0ffh,07fh,0ffh,060h,000h,06fh,0ffh,06eh,0eeh,06fh,0ffh,06bh,0bdh	; 4ea3  ......`.o.n.o.k.
	defb 06fh,0f7h,06fh,0ffh,06bh,0bfh,06fh,0f5h,06fh,0ffh,06dh,0efh,06fh,07bh,06fh,0ffh	; 4eb3  o.o.k.o.o.m.o{o.
	defb 000h,000h,0ffh,0feh,0ffh,0feh,000h,006h,0ffh,0f6h,06dh,0f6h,0ffh,0f6h,0bdh,0b6h	; 4ec3  ..........m.....
	defb 0efh,0f6h,0ffh,0f6h,0fdh,0d6h,0afh,0f6h,07fh,0f6h,0f7h,0b6h,0feh,0f6h,0bfh,0f6h	; 4ed3  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,060h,000h,06fh,0ffh,06eh,0eeh,06fh,0ffh,06bh,0bdh	; 4ee3  ......`.o.n.o.k.
	defb 06fh,0f7h,06fh,0ffh,06bh,0bfh,06fh,0f5h,06fh,0ffh,06dh,0efh,06fh,07bh,06fh,0ffh	; 4ef3  o.o.k.o.o.m.o{o.
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,006h,0ffh,0f6h,06dh,0f6h,0ffh,0f6h,0bdh,0b6h	; 4f03  ..........m.....
	defb 0efh,0f6h,0ffh,0f6h,0fdh,0d6h,0afh,0f6h,07fh,0f6h,0f7h,0b6h,0feh,0f6h,0bfh,0f6h	; 4f13  ................

; ----------------------------------------------------------------------
; DATOS tabla_piezas: Donde empieza cada una de las 53 piezas, contado desde
;   0x4F8D
;   0x4f23..0x4f8d  (106 bytes)
DATA_tabla_piezas:
	defw 00000h,0001dh,00028h,0004eh,0006bh,00088h,000dbh,000e6h	; 4f23
	defw 000f1h,000fch,0014fh,00175h,00192h,001afh,001bah,001e0h	; 4f33
	defw 00218h,00223h,0025bh,00266h,00271h,0027ch,00287h,00292h	; 4f43
	defw 0029dh,002a8h,002b3h,002beh,002c9h,002d4h,002dfh,002eah	; 4f53
	defw 002f5h,00300h,0030bh,00328h,00345h,00350h,0035bh,00366h	; 4f63
	defw 0039eh,003d6h,0040eh,00446h,0047eh,004b6h,004eeh,00526h	; 4f73
	defw 00624h,0062fh,0063ah,00645h,00650h	; 4f83

; ----------------------------------------------------------------------
; DATOS piezas: Las piezas de las pantallas: lineas, bytes de ancho (bit 7:
;   lleva colores), el dibujo y un atributo del Spectrum por caracter. De la
;   39 a la 46, las banderas; la 47, el rotulo de Dinamic de la portada
;   0x4f8d..0x55e8  (1627 bytes)
DATA_piezas:
	defb 008h,083h,000h,07fh,0ffh,001h,080h,000h,002h,07fh,0ffh,004h,0ffh,0ffh,005h,078h	; 4f8d  ...............x
	defb 0fdh,00ah,0f5h,0fah,009h,0ebh,0f4h,00ah,0ebh,0e8h,041h,041h,041h,008h,081h,0ffh	; 4f9d  ..........AAA...
	defb 000h,0ffh,0ffh,055h,0aah,000h,000h,041h,008h,084h,0ffh,0ffh,0feh,000h,000h,000h	; 4fad  ...U...A........
	defb 001h,080h,0ffh,0ffh,0feh,040h,0f7h,0ffh,0ffh,0a0h,05bh,0ffh,0ffh,0a0h,0abh,0ffh	; 4fbd  .....@....[.....
	defb 0ffh,0d0h,01dh,0ffh,0ffh,0d0h,02dh,0ffh,0ffh,0d0h,041h,041h,041h,041h,008h,083h	; 4fcd  ......-...AAAA..
	defb 00fh,0ffh,0f9h,030h,000h,01ah,04bh,0ffh,0f9h,057h,0ffh,0fah,0aeh,0aah,0a9h,097h	; 4fdd  ...0..K..W......
	defb 000h,00ah,0aeh,000h,009h,09fh,000h,00ah,041h,041h,041h,008h,083h,009h,0d3h,0f4h	; 4fed  ........AAA.....
	defb 00ah,0d5h,0e8h,009h,0d3h,0f4h,00ah,0d5h,0e8h,009h,0d3h,0f4h,00ah,0d5h,0e8h,009h	; 4ffd  ................
	defb 0d3h,0f4h,00ah,0d5h,0e8h,041h,041h,041h,008h,089h,01dh,0ffh,0ffh,0efh,0ffh,0ffh	; 500d  .....AAA........
	defb 0ffh,0ffh,0f0h,02dh,0ffh,0ffh,0e0h,000h,000h,000h,000h,00ch,01dh,0ffh,0ffh,0ffh	; 501d  ...-............
	defb 0ffh,0ffh,0ffh,0ffh,0d2h,02dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,01dh,055h	; 502d  .....-.........U
	defb 055h,055h,055h,055h,055h,055h,075h,02dh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0e9h	; 503d  UUUUUUu-........
	defb 01dh,000h,000h,000h,000h,000h,000h,000h,075h,02dh,000h,000h,000h,000h,000h,000h	; 504d  ........u-......
	defb 000h,0f9h,041h,041h,041h,041h,041h,041h,041h,041h,041h,008h,081h,0aeh,09fh,0aeh	; 505d  ..AAAAAAAAA.....
	defb 09fh,0aeh,09fh,0aeh,09fh,041h,008h,081h,01dh,02dh,01dh,02dh,01dh,02dh,01dh,02dh	; 506d  .....A...-.-.-.-
	defb 041h,008h,081h,075h,0f9h,075h,0f9h,075h,0f9h,075h,0f9h,041h,008h,089h,01dh,000h	; 507d  A..u.u.u.u.A....
	defb 000h,000h,000h,000h,000h,000h,079h,02dh,000h,000h,000h,000h,000h,000h,000h,0f5h	; 508d  ......y-........
	defb 01dh,000h,000h,000h,000h,000h,000h,000h,069h,02dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 509d  ........i-......
	defb 0ffh,0f5h,01dh,0c3h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,02dh,0abh,0abh,0d5h,055h	; 50ad  ...........-...U
	defb 055h,055h,055h,052h,01dh,0cbh,0cbh,080h,000h,000h,000h,000h,00ch,02dh,0abh,0abh	; 50bd  UUUR.........-..
	defb 05fh,0ffh,0ffh,0ffh,0ffh,0f0h,041h,041h,041h,041h,041h,041h,041h,041h,041h,008h	; 50cd  _.....AAAAAAAAA.
	defb 084h,01dh,0cbh,0cbh,090h,02dh,0abh,0abh,050h,01dh,0cbh,0cbh,090h,02dh,0abh,0abh	; 50dd  .....-..P....-..
	defb 050h,01dh,0cbh,0cbh,090h,02dh,0abh,0abh,050h,01dh,0cbh,0cbh,090h,02dh,0abh,0abh	; 50ed  P....-..P....-..
	defb 050h,041h,041h,041h,041h,008h,083h,09fh,000h,009h,0aeh,000h,00ah,097h,000h,009h	; 50fd  PAAAA...........
	defb 0aeh,0aah,0aah,057h,0ffh,0f9h,04bh,0ffh,0fah,030h,000h,019h,00fh,0ffh,0fah,041h	; 510d  ...W..K..0.....A
	defb 041h,041h,008h,083h,009h,0d3h,0f4h,00ah,0d5h,0e8h,009h,0d3h,0f5h,00ah,0d5h,0fah	; 511d  AA..............
	defb 009h,0d3h,0ffh,00ah,0d5h,0ffh,009h,0d3h,0ffh,00ah,0d5h,055h,041h,041h,041h,008h	; 512d  ...........UAAA.
	defb 081h,000h,000h,055h,0aah,0ffh,0ffh,0ffh,055h,041h,008h,084h,01dh,0cbh,0cbh,090h	; 513d  ...U....UA......
	defb 02dh,0abh,0abh,050h,05dh,0cbh,0cbh,090h,0bdh,0abh,0abh,050h,0fdh,0cbh,0cbh,090h	; 514d  -..P]......P....
	defb 0fdh,0abh,0abh,050h,0fdh,0c3h,0cbh,090h,054h,0aah,0abh,050h,041h,041h,041h,041h	; 515d  ...P....T..PAAAA
	defb 018h,082h,009h,0d4h,00ah,0d4h,009h,0d4h,00ah,0d4h,009h,0d4h,00ah,0d4h,009h,0d4h	; 516d  ................
	defb 00ah,0d4h,009h,0d4h,00ah,0d4h,009h,0d4h,00ah,0d4h,009h,0d4h,00ah,0d4h,009h,0d4h	; 517d  ................
	defb 00ah,0d4h,009h,0c5h,00ah,0ffh,005h,07fh,004h,095h,003h,000h,000h,0ffh,000h,000h	; 518d  ................
	defb 000h,000h,041h,041h,041h,041h,041h,041h,008h,081h,055h,0ffh,0ffh,055h,000h,0ffh	; 519d  ..AAAAAA..U..U..
	defb 000h,000h,041h,018h,082h,00bh,090h,02bh,050h,00bh,090h,02bh,050h,00bh,090h,02bh	; 51ad  ..A....+P..+P..+
	defb 050h,00bh,090h,02bh,050h,00bh,090h,02bh,050h,00bh,090h,02bh,050h,00bh,090h,02bh	; 51bd  P..+P..+P..+P..+
	defb 050h,00bh,090h,02bh,050h,043h,090h,0ffh,050h,0feh,0a0h,055h,020h,000h,0c0h,0ffh	; 51cd  P..+PC..P..U ...
	defb 000h,000h,000h,000h,000h,041h,041h,041h,041h,041h,041h,008h,081h,000h,000h,000h	; 51dd  .....AAAAAA.....
	defb 000h,000h,000h,000h,000h,041h,008h,081h,000h,000h,000h,000h,000h,000h,000h,000h	; 51ed  .....A..........
	defb 007h,008h,081h,000h,008h,022h,008h,000h,02ah,000h,008h,042h,008h,081h,000h,000h	; 51fd  ....."..*..B....
	defb 000h,000h,000h,000h,000h,000h,007h,008h,081h,000h,000h,060h,078h,07eh,078h,060h	; 520d  ...........`x~x`
	defb 000h,042h,008h,081h,000h,000h,006h,01eh,07eh,01eh,006h,000h,041h,008h,081h,000h	; 521d  .B......~...A...
	defb 000h,060h,078h,07eh,078h,060h,000h,041h,008h,081h,000h,000h,03eh,03eh,030h,030h	; 522d  .`x~x`.A....>>00
	defb 030h,000h,007h,008h,081h,000h,000h,07ch,07ch,00ch,00ch,00ch,000h,007h,008h,081h	; 523d  0......||.......
	defb 000h,030h,030h,030h,03eh,03eh,000h,000h,007h,008h,081h,000h,00ch,00ch,00ch,07ch	; 524d  .000>>.........|
	defb 07ch,000h,000h,007h,008h,081h,01fh,030h,06bh,0d7h,0afh,09eh,0aeh,09fh,041h,008h	; 525d  |......0k.....A.
	defb 081h,0f8h,00ch,0d6h,0ebh,0f5h,079h,075h,0f9h,041h,008h,081h,0aeh,09fh,0aeh,09fh	; 526d  ......yu.A......
	defb 0cfh,067h,03fh,015h,041h,008h,081h,075h,0f9h,075h,0f9h,0f3h,0e6h,0fch,050h,041h	; 527d  .g?.A..u.u....PA
	defb 008h,081h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,001h,008h,083h,007h,0ffh,0c0h	; 528d  ................
	defb 003h,0ffh,080h,001h,0ffh,000h,000h,0feh,000h,000h,07ch,000h,000h,038h,000h,000h	; 529d  ..........|..8..
	defb 010h,000h,000h,000h,000h,004h,004h,004h,008h,083h,007h,0ffh,0c0h,003h,001h,080h	; 52ad  ................
	defb 001h,083h,000h,000h,0c6h,000h,000h,06ch,000h,000h,038h,000h,000h,010h,000h,000h	; 52bd  .......l..8.....
	defb 000h,000h,044h,044h,044h,008h,081h,000h,07fh,030h,018h,00ch,006h,003h,001h,004h	; 52cd  ..DDD....0......
	defb 008h,081h,000h,055h,020h,010h,008h,004h,002h,001h,007h,008h,081h,000h,054h,008h	; 52dd  ...U .........T.
	defb 010h,020h,040h,080h,000h,007h,010h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52ed  . @.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 530d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,004h,047h,042h,004h,047h,042h,010h,083h	; 531d  .........GB.GB..
	defb 003h,000h,000h,003h,000h,000h,003h,000h,000h,003h,000h,000h,003h,000h,000h,003h	; 532d  ................
	defb 000h,000h,003h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,003h,000h,000h,003h,000h	; 533d  ................
	defb 000h,003h,000h,000h,003h,000h,000h,003h,000h,000h,003h,000h,000h,003h,000h,000h	; 534d  ................
	defb 057h,057h,057h,057h,057h,057h,010h,083h,000h,000h,000h,000h,000h,000h,000h,000h	; 535d  WWWWWW..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 536d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 537d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,042h,042h,042h,072h,072h,072h,010h,083h	; 538d  ........BBBrrr..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 539d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 53ad  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 53bd  ................
	defb 056h,056h,056h,056h,056h,056h,010h,083h,000h,000h,000h,014h,000h,000h,032h,000h	; 53cd  VVVVVV........2.
	defb 000h,02ah,000h,000h,004h,000h,000h,03ah,000h,000h,021h,000h,000h,000h,000h,000h	; 53dd  .*.....:..!.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 53ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,056h,056h,057h,057h,057h,057h,010h,083h	; 53fd  ........VVWWWW..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 540d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 541d  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 542d  ................
	defb 057h,057h,057h,06fh,06fh,06fh,010h,083h,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh,07fh	; 543d  WWWooo..........
	defb 0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,000h,000h,000h	; 544d  ................
	defb 000h,000h,000h,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,0feh	; 545d  ................
	defb 07fh,0ffh,0feh,07fh,0ffh,0feh,07fh,0ffh,057h,057h,057h,057h,057h,057h,010h,083h	; 546d  ........WWWWWW..
	defb 0ffh,0ffh,055h,0ffh,0ffh,0aah,0ffh,0ffh,055h,0ffh,0ffh,0aah,0ffh,0ffh,055h,0ffh	; 547d  ..U.....U.....U.
	defb 0ffh,0aah,0ffh,0ffh,055h,0ffh,0ffh,0aah,0ffh,0ffh,055h,0ffh,0ffh,0aah,0ffh,0ffh	; 548d  ....U.....U.....
	defb 055h,0ffh,0ffh,0aah,0ffh,0ffh,055h,0ffh,0ffh,0aah,0ffh,0ffh,055h,0ffh,0ffh,0aah	; 549d  U.....U.....U...
	defb 004h,047h,072h,004h,047h,072h,020h,087h,000h,000h,000h,000h,000h,000h,000h,000h	; 54ad  .Gr.Gr .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 54bd  ................
	defb 000h,000h,000h,000h,000h,007h,0f1h,0ffh,0ffh,0fch,000h,000h,00fh,0e3h,0ffh,0ffh	; 54cd  ................
	defb 0f8h,000h,000h,005h,041h,055h,055h,050h,000h,000h,000h,000h,000h,000h,000h,000h	; 54dd  ....AUUP........
	defb 000h,000h,07ch,07fh,0ffh,0ffh,0c0h,000h,000h,0f8h,0ffh,0ffh,0ffh,080h,000h,000h	; 54ed  ..|.............
	defb 054h,055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh	; 54fd  TUUU............
	defb 0ffh,0ffh,0fch,000h,000h,03fh,0ffh,0ffh,0ffh,0f8h,000h,000h,015h,055h,055h,055h	; 550d  .....?.......UUU
	defb 050h,000h,000h,000h,000h,000h,000h,000h,001h,0f1h,0ffh,0ffh,0ffh,0ffh,0f0h,003h	; 551d  P...............
	defb 0e3h,0ffh,0ffh,0ffh,0ffh,0e0h,001h,041h,055h,055h,055h,055h,040h,000h,000h,000h	; 552d  .......AUUUU@...
	defb 000h,000h,000h,000h,000h,001h,0f1h,0ffh,0ffh,0ffh,000h,000h,003h,0e3h,0ffh,0ffh	; 553d  ................
	defb 0feh,000h,000h,001h,041h,055h,055h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 554d  ....AUUT........
	defb 00fh,0c7h,0ffh,0ffh,0ffh,000h,000h,01fh,08fh,0ffh,0ffh,0feh,000h,000h,005h,005h	; 555d  ................
	defb 055h,055h,054h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 556d  UUT.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 557d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,041h,041h,041h,041h,041h,041h,041h,041h	; 558d  ........AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 559d  AAAAAAAAAAAAAAAA
	defb 041h,041h,041h,041h,008h,081h,018h,03ch,07eh,000h,018h,03ch,07eh,000h,044h,008h	; 55ad  AAAA...<~..<~.D.
	defb 081h,018h,024h,042h,0ffh,018h,024h,042h,0ffh,044h,008h,081h,000h,054h,008h,010h	; 55bd  ..$B..$B.D...T..
	defb 020h,040h,080h,000h,007h,008h,081h,000h,054h,008h,010h,020h,040h,080h,000h,007h	; 55cd   @......T.. @...
	defb 008h,081h,000h,054h,008h,010h,020h,040h,080h,000h,007h	; 55dd  ...T.. @...

; ----------------------------------------------------------------------
; DATOS tabla_dibujos: Donde empieza cada uno de los 68 dibujos del partido,
;   contado desde 0x5670
;   0x55e8..0x5670  (136 bytes)
DATA_tabla_dibujos:
	defw 00000h,00042h,00084h,000c6h,00108h,0014ah,0018ch,001ceh	; 55e8
	defw 00210h,00252h,00294h,002d6h,00318h,0035ah,0039ch,003deh	; 55f8
	defw 00420h,00462h,004a4h,004e6h,00528h,005bah,0064ch,006deh	; 5608
	defw 00770h,00802h,00844h,00886h,008c8h,0090ah,0094ch,0098eh	; 5618
	defw 009d0h,00a12h,00a54h,00ae6h,00b28h,00bbah,00bfch,00c3eh	; 5628
	defw 00cd0h,00d62h,00da4h,00de6h,00e78h,00f0ah,00f14h,00f1eh	; 5638
	defw 00f28h,00f32h,00f3ch,00f4eh,00f60h,00fa2h,00fe4h,01026h	; 5648
	defw 01068h,010aah,010ech,0112eh,01170h,013b2h,01414h,01476h	; 5658
	defw 014d8h,0153ah,0159ch,015aeh	; 5668

; ----------------------------------------------------------------------
; DATOS dibujos: Los jugadores, el balon, los porteros y las porterias: lineas
;   y bytes por linea, y en cada linea la mitad es dibujo y la otra mitad
;   mascara
;   0x5670..0x6c30  (5568 bytes)
DATA_dibujos:
	defb 010h,004h,000h,000h,0e0h,0ffh,013h,000h,0d1h,03fh,021h,080h,0a0h,0bfh,002h,0c0h	; 5670  .........?!.....
	defb 09ah,05fh,000h,0c0h,0f8h,05fh,006h,0c0h,0f6h,04fh,009h,060h,0e9h,025h,009h,060h	; 5680  ._..._...O.`.%.`
	defb 0e9h,020h,00dh,06ah,0edh,02ah,009h,068h,0e9h,029h,006h,060h,0f6h,023h,000h,040h	; 5690  . .j.*.h.).`.#.@
	defb 0f8h,047h,001h,060h,0fdh,02fh,000h,0c0h,0f8h,04fh,002h,080h,0fah,09fh,000h,000h	; 56a0  .G.`./...O......
	defb 0fch,03fh,010h,004h,000h,000h,0f8h,07fh,005h,080h,0f5h,0bfh,000h,080h,0f0h,0bfh	; 56b0  .?..............
	defb 001h,040h,0f8h,05fh,000h,0c0h,0f8h,04fh,006h,0e0h,0f6h,027h,009h,060h,0e9h,027h	; 56c0  .@._...O...'.`.'
	defb 009h,060h,0e9h,02fh,00dh,060h,0edh,02fh,009h,060h,0e9h,027h,006h,060h,0f6h,027h	; 56d0  .`./.`./.`.'.`.'
	defb 000h,0c0h,0f8h,04fh,001h,040h,0f8h,05fh,000h,080h,0f0h,0bfh,005h,080h,0f5h,0bfh	; 56e0  ...O.@._........
	defb 000h,000h,0f8h,07fh,010h,004h,000h,000h,0fch,03fh,002h,080h,0fah,09fh,000h,040h	; 56f0  .........?.....@
	defb 0f8h,04fh,001h,060h,0fdh,02fh,000h,040h,0f8h,047h,006h,0e0h,0f6h,023h,009h,068h	; 5700  .O.`./.@.G...#.h
	defb 0e9h,029h,009h,06ah,0e9h,02ah,00dh,060h,0edh,020h,009h,060h,0e9h,025h,006h,0c0h	; 5710  .).j.*.`. .`.%..
	defb 0f6h,04fh,000h,0c0h,0f8h,05fh,002h,0c0h,09ah,05fh,021h,080h,0a0h,0bfh,013h,000h	; 5720  .O..._..._!.....
	defb 0d1h,03fh,000h,000h,0e0h,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,01fh	; 5730  .?..............
	defb 000h,0a0h,0feh,0a7h,000h,030h,0ffh,003h,000h,018h,0fch,00bh,001h,0d8h,0f9h,0cbh	; 5740  .....0..........
	defb 002h,028h,0f2h,02bh,006h,020h,0f6h,027h,004h,050h,0f4h,057h,003h,0b0h,0fbh,097h	; 5750  .(.+. .'.P.W....
	defb 000h,060h,0f0h,02fh,001h,0c0h,0c0h,04fh,013h,080h,0d1h,08fh,004h,010h,0c4h,017h	; 5760  .`./...O........
	defb 000h,000h,0e1h,0efh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h	; 5770  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0e3h,000h,010h,0ffh,0d1h,000h,004h,0fch,005h,001h,0cch	; 5780  ................
	defb 0f9h,0c5h,002h,02ch,0f2h,025h,006h,028h,0f6h,02bh,004h,048h,0f4h,04bh,003h,0b0h	; 5790  ...,.%.(.+.H.K..
	defb 0e3h,097h,000h,060h,080h,027h,02ch,0c0h,0a0h,0dfh,00fh,000h,08fh,01fh,000h,000h	; 57a0  ...`.',.........
	defb 0c0h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh	; 57b0  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0f1h,000h,008h,0ffh,0e8h,000h,006h,0feh,022h	; 57c0  ..............."
	defb 001h,0c6h,0fdh,0c2h,002h,02ch,0fah,025h,006h,02ch,0b6h,025h,004h,058h,034h,049h	; 57d0  .....,.%.,.%.X4I
	defb 043h,090h,043h,093h,000h,060h,000h,023h,037h,084h,0a3h,085h,00ch,000h,08ch,07bh	; 57e0  C.C..`.#7......{
	defb 000h,000h,0c3h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h	; 57f0  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0f3h,000h,004h,0ffh,0f5h,000h,002h,0fch,03ah,003h,0c0h	; 5800  .............:..
	defb 0fbh,0d8h,005h,022h,095h,020h,044h,02ah,044h,028h,013h,0c6h,013h,0c2h,048h,01ch	; 5810  ...". D*D(....H.
	defb 040h,005h,02fh,0f8h,028h,039h,017h,0c0h,097h,0c7h,000h,000h,0c0h,01fh,003h,000h	; 5820  @./.(9..........
	defb 0f3h,03fh,000h,000h,0f8h,07fh,001h,000h,0fdh,03fh,000h,000h,0feh,07fh,010h,004h	; 5830  .?.......?......
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0fch,03fh	; 5840  ...............?
	defb 003h,0c0h,09bh,0d9h,045h,022h,045h,022h,004h,020h,004h,020h,073h,0c6h,043h,0c2h	; 5850  ....E"E". . s.C.
	defb 078h,01eh,060h,006h,01fh,0f8h,098h,019h,007h,0e0h,0e7h,0e7h,000h,000h,0f0h,00fh	; 5860  x.`.............
	defb 000h,000h,0f9h,09fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 5870  ................
	defb 010h,004h,000h,000h,0ffh,0ffh,000h,000h,0cfh,0ffh,020h,000h,0afh,0ffh,040h,000h	; 5880  .......... ...@.
	defb 05ch,03fh,003h,0c0h,01bh,0dfh,005h,020h,005h,029h,054h,022h,014h,022h,04bh,0c8h	; 5890  \?..... .)T"."K.
	defb 043h,0c8h,03ch,012h,0a0h,002h,01fh,0fch,09ch,014h,003h,0e8h,0e3h,0e9h,000h,000h	; 58a0  C.<.............
	defb 0f8h,003h,000h,0c0h,0fch,0cfh,000h,000h,0feh,01fh,000h,080h,0fch,0bfh,000h,000h	; 58b0  ................
	defb 0feh,07fh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,08fh,0ffh	; 58c0  ................
	defb 010h,000h,017h,0ffh,060h,000h,044h,07fh,063h,080h,043h,0bfh,034h,040h,0a4h,05fh	; 58d0  ....`.D.c.C.4@._
	defb 034h,060h,0a4h,06dh,01ah,020h,092h,02ch,009h,0c2h,0c9h,0c2h,006h,000h,0c4h,000h	; 58e0  4`.m. .,........
	defb 021h,0ech,0a1h,0c5h,000h,030h,0deh,031h,000h,000h,0ffh,0c3h,000h,000h,0ffh,0ffh	; 58f0  !....0.1........
	defb 000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 5900  ................
	defb 0c7h,0ffh,008h,000h,08bh,0ffh,020h,000h,0a0h,03fh,033h,080h,0a3h,09fh,034h,040h	; 5910  ...... ..?3...4@
	defb 0a4h,04fh,014h,060h,0d4h,06fh,012h,020h,0d2h,02fh,00dh,0c0h,0e9h,0c7h,006h,000h	; 5920  .O.`.o. ./......
	defb 0e4h,001h,003h,034h,0fbh,005h,000h,0f0h,0f8h,0f1h,000h,000h,0ffh,003h,000h,000h	; 5930  ...4............
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0f8h,0ffh	; 5940  ................
	defb 005h,000h,0e5h,07fh,00ch,000h,0c0h,0ffh,018h,000h,0d0h,03fh,01bh,080h,0d3h,09fh	; 5950  ...........?....
	defb 014h,040h,0d4h,04fh,004h,060h,0e4h,06fh,00ah,020h,0eah,02fh,00dh,0c0h,0e9h,0dfh	; 5960  .@.O.`.o. ./....
	defb 006h,000h,0f4h,00fh,003h,080h,0f2h,003h,001h,0c8h,0f1h,08bh,008h,020h,0e8h,023h	; 5970  ............. .#
	defb 000h,000h,0f7h,087h,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0fch,03fh,001h,040h	; 5980  .............?.@
	defb 0f9h,05fh,002h,000h,0f2h,01fh,006h,080h,0f4h,0bfh,002h,000h,0e2h,01fh,007h,060h	; 5990  ._.............`
	defb 0c4h,06fh,016h,090h,094h,097h,056h,090h,054h,097h,006h,0b0h,004h,0b7h,006h,090h	; 59a0  .o....V.T.......
	defb 0a4h,097h,003h,060h,0f2h,06fh,003h,000h,0fah,01fh,003h,040h,0fah,059h,001h,084h	; 59b0  ...`.o.....@.Y..
	defb 0fdh,005h,000h,0c8h,0fch,08bh,000h,000h,0ffh,007h,010h,004h,000h,000h,0feh,01fh	; 59c0  ................
	defb 001h,0a0h,0fdh,0afh,001h,000h,0fdh,00fh,002h,080h,0fah,01fh,003h,000h,0f2h,01fh	; 59d0  ................
	defb 007h,060h,0e4h,06fh,006h,090h,0e4h,097h,006h,090h,0f4h,097h,006h,0b0h,0f4h,0b7h	; 59e0  .`.o............
	defb 006h,090h,0e4h,097h,006h,060h,0e4h,06fh,003h,000h,0f2h,01fh,002h,080h,0fah,01fh	; 59f0  .....`.o........
	defb 001h,000h,0fdh,00fh,001h,0a0h,0fdh,0afh,000h,000h,0feh,01fh,010h,004h,000h,000h	; 5a00  ................
	defb 0ffh,007h,000h,0c8h,0fch,08bh,001h,084h,0fdh,005h,003h,040h,0fah,059h,003h,000h	; 5a10  ...........@.Y..
	defb 0fah,01fh,003h,060h,0f2h,06fh,006h,090h,0a4h,097h,006h,090h,004h,097h,056h,0b0h	; 5a20  ...`.o........V.
	defb 054h,0b7h,016h,090h,094h,097h,006h,060h,0c4h,06fh,002h,000h,0e2h,01fh,006h,080h	; 5a30  T......`.o......
	defb 0f4h,0bfh,003h,000h,0f2h,01fh,001h,040h,0f9h,05fh,000h,000h,0fch,03fh,010h,004h	; 5a40  .......@._...?..
	defb 000h,000h,0ffh,00fh,000h,0b0h,0feh,0b7h,000h,018h,0feh,00bh,000h,00ch,0ffh,0c5h	; 5a50  ................
	defb 000h,00ch,084h,004h,009h,0b6h,009h,0b2h,007h,04ah,0e7h,04ah,001h,04ah,0f9h,04ah	; 5a60  .........J.J.J.J
	defb 000h,06ah,0feh,06ah,001h,04ah,0fdh,04ah,000h,0b4h,0f8h,0b0h,000h,006h,0fch,002h	; 5a70  .j.j.J.J........
	defb 000h,006h,0ffh,082h,000h,05ch,0ffh,054h,000h,008h,0ffh,009h,000h,000h,0ffh,0c7h	; 5a80  .....\.T........
	defb 010h,004h,000h,000h,0e3h,0ffh,000h,000h,0f0h,0ffh,002h,000h,0fah,07fh,000h,000h	; 5a90  ................
	defb 0f8h,033h,000h,0c4h,0fch,0d5h,000h,0e0h,0fch,0e0h,000h,012h,0feh,012h,000h,0e6h	; 5aa0  .3..............
	defb 0f0h,0e2h,005h,016h,0e5h,012h,003h,014h,0e3h,015h,002h,02ch,0f2h,025h,001h,0d8h	; 5ab0  ...........,.%..
	defb 0f1h,0cbh,008h,030h,0e8h,013h,015h,0e0h,090h,06fh,027h,080h,0a7h,08fh,008h,000h	; 5ac0  ...0.....o'.....
	defb 0c8h,07fh,010h,004h,000h,000h,0ffh,0cfh,000h,000h,0ffh,08fh,000h,000h,0ffh,08fh	; 5ad0  ................
	defb 000h,020h,0ffh,0afh,000h,000h,0fbh,01fh,000h,040h,0f1h,04fh,002h,0e0h,0f2h,0e9h	; 5ae0  . .......@.O....
	defb 004h,022h,094h,02ah,023h,0c0h,0a3h,0c8h,005h,022h,005h,022h,024h,026h,024h,022h	; 5af0  .".*#...."."$&$"
	defb 06bh,0cch,043h,0c5h,03ch,018h,0a0h,01bh,01bh,0e0h,09bh,0e7h,000h,000h,0c0h,00fh	; 5b00  k.C.<...........
	defb 000h,000h,0f0h,0ffh,010h,004h,000h,000h,0ffh,0c7h,000h,000h,0ffh,00fh,000h,040h	; 5b10  ...............@
	defb 0feh,05fh,000h,000h,0cch,01fh,023h,000h,0abh,03fh,007h,000h,007h,03fh,048h,000h	; 5b20  ._....#..?...?H.
	defb 048h,07fh,067h,000h,047h,00fh,068h,0a0h,048h,0a7h,028h,0c0h,0a8h,0c7h,034h,040h	; 5b30  H.g.G.h.H.(...4@
	defb 0a4h,04fh,01bh,080h,0d3h,08fh,00ch,010h,0c8h,017h,007h,0a8h,0f6h,009h,001h,0e4h	; 5b40  .O..............
	defb 0f1h,0e5h,000h,010h,0feh,013h,010h,004h,000h,000h,0f0h,0ffh,00dh,000h,0edh,07fh	; 5b50  ................
	defb 018h,000h,0d0h,07fh,030h,000h,0a3h,0ffh,030h,000h,020h,021h,06dh,090h,04dh,090h	; 5b60  ....0...0. !m.M.
	defb 052h,0e0h,052h,0e7h,052h,080h,052h,09fh,056h,000h,056h,07fh,052h,080h,052h,0bfh	; 5b70  R.R.R.R.V.V.R.R.
	defb 02dh,000h,00dh,01fh,060h,000h,040h,03fh,060h,000h,041h,0ffh,03ah,000h,02ah,0ffh	; 5b80  -...`.@?`.A.:.*.
	defb 010h,000h,090h,0ffh,000h,000h,0e3h,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,07fh	; 5b90  ................
	defb 000h,000h,080h,0ffh,0feh,0bfh,000h,000h,040h,0ffh,0feh,05fh,000h,000h,020h,0ffh	; 5ba0  ........@.._.. .
	defb 0ffh,02fh,000h,000h,020h,0ffh,0ffh,0afh,000h,000h,010h,0ffh,0ffh,097h,000h,000h	; 5bb0  ./.. ...........
	defb 010h,0ffh,0ffh,0d7h,000h,000h,010h,0ffh,0ffh,093h,000h,000h,048h,082h,012h,04bh	; 5bc0  ............H..K
	defb 00dh,0a0h,0ach,00dh,0a0h,08dh,001h,081h,0d2h,0c1h,081h,012h,000h,041h,0d2h,0fch	; 5bd0  .............A..
	defb 041h,012h,000h,005h,0d6h,0ffh,0b5h,016h,000h,009h,0d2h,0ffh,0e9h,092h,000h,000h	; 5be0  A...............
	defb 0ech,0ffh,0c0h,08ch,000h,000h,060h,0ffh,0e2h,041h,000h,000h,008h,0ffh,0ffh,08bh	; 5bf0  ......`..A......
	defb 000h,000h,008h,0ffh,0ffh,0cbh,000h,000h,010h,0ffh,0ffh,0d7h,000h,000h,010h,0ffh	; 5c00  ................
	defb 0ffh,097h,000h,000h,020h,0ffh,0ffh,02fh,000h,000h,000h,0ffh,0feh,01fh,000h,000h	; 5c10  .... ../........
	defb 080h,0ffh,0feh,0bfh,000h,000h,000h,0ffh,0ffh,07fh,018h,006h,000h,000h,000h,0e3h	; 5c20  ................
	defb 0ffh,0ffh,000h,000h,000h,0f1h,0ffh,0ffh,002h,000h,000h,0fah,0ffh,0ffh,000h,000h	; 5c30  ................
	defb 000h,0f8h,07fh,0ffh,000h,000h,000h,0fch,07fh,0ffh,000h,080h,000h,0fch,0bfh,0ffh	; 5c40  ................
	defb 000h,0c0h,000h,0feh,0cfh,0ffh,000h,060h,000h,0feh,067h,0fdh,000h,070h,002h,0ffh	; 5c50  .......`..g..p..
	defb 073h,0fah,000h,024h,000h,0ffh,025h,0f8h,000h,022h,002h,0ffh,022h,0fah,000h,010h	; 5c60  s..$..%..".."...
	defb 006h,0feh,010h,076h,000h,002h,004h,0feh,000h,035h,000h,047h,084h,0ffh,047h,085h	; 5c70  ...v.....5.G..G.
	defb 000h,00eh,028h,0ffh,008h,00bh,000h,00ch,0d8h,0ffh,088h,0dbh,000h,015h,020h,0ffh	; 5c80  ..(........... .
	defb 0d1h,027h,000h,00ah,020h,0ffh,0c2h,027h,000h,00ah,060h,0ffh,0e2h,06fh,000h,00dh	; 5c90  .'.. ..'..`..o..
	defb 0c0h,0ffh,0c1h,0cfh,000h,01eh,000h,0fdh,00eh,01fh,002h,0f0h,000h,0fah,0f0h,0ffh	; 5ca0  ................
	defb 000h,000h,000h,0fch,00fh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h,000h,000h	; 5cb0  ................
	defb 000h,0ffh,0fdh,0ffh,000h,000h,000h,0ffh,0fch,0ffh,000h,000h,000h,0ffh,0f8h,0ffh	; 5cc0  ................
	defb 000h,000h,000h,0ffh,0f8h,0ffh,000h,002h,000h,0ffh,0fah,0ffh,000h,002h,000h,0ffh	; 5cd0  ................
	defb 0fah,0ffh,000h,000h,000h,0ffh,0f1h,0ffh,000h,006h,000h,0ffh,0f6h,0ffh,000h,006h	; 5ce0  ................
	defb 000h,0ffh,0f6h,0ffh,000h,008h,000h,0ffh,0e8h,0ffh,000h,002h,000h,0ffh,0b2h,0ffh	; 5cf0  ................
	defb 000h,000h,000h,0ffh,011h,0ffh,000h,020h,000h,0ffh,020h,0ffh,000h,010h,000h,0ffh	; 5d00  ....... .. .....
	defb 010h,0ffh,000h,000h,000h,0ffh,081h,0ffh,000h,03ch,000h,09fh,03ch,0f9h,040h,07eh	; 5d10  .........<..<.@~
	defb 002h,04fh,062h,0f2h,010h,0fdh,00ch,086h,081h,045h,018h,082h,038h,0d0h,000h,01bh	; 5d20  .Ob......E..8...
	defb 00eh,03dh,0e0h,0ech,03ch,067h,003h,053h,080h,0f3h,053h,09fh,000h,042h,000h,0fch	; 5d30  .=..<g.S..S..B..
	defb 042h,07fh,000h,03ch,000h,0ffh,03dh,0ffh,000h,000h,000h,0ffh,083h,0ffh,018h,006h	; 5d40  B..<..=.........
	defb 000h,000h,000h,0ffh,0ffh,0c7h,000h,000h,000h,0ffh,0ffh,08fh,000h,000h,040h,0ffh	; 5d50  ..............@.
	defb 0ffh,05fh,000h,000h,000h,0ffh,0feh,01fh,000h,000h,000h,0ffh,0feh,03fh,000h,001h	; 5d60  ._...........?..
	defb 000h,0ffh,0fdh,03fh,000h,003h,000h,0ffh,0f3h,07fh,000h,006h,000h,0bfh,0e6h,07fh	; 5d70  ...?............
	defb 040h,00eh,000h,05fh,0ceh,0ffh,000h,024h,000h,01fh,0a4h,0ffh,040h,044h,000h,05fh	; 5d80  @.._...$....@D._
	defb 044h,0ffh,060h,008h,000h,06eh,008h,07fh,020h,040h,000h,0ach,000h,07fh,021h,0e2h	; 5d90  D.`..n.. @....!.
	defb 000h,0a1h,0e2h,0ffh,014h,070h,000h,0d0h,010h,0ffh,01bh,030h,000h,0dbh,011h,0ffh	; 5da0  .....p.....0....
	defb 004h,0a8h,000h,0e4h,08bh,0ffh,004h,050h,000h,0e4h,043h,0ffh,006h,050h,000h,0f6h	; 5db0  .......P..C..P..
	defb 047h,0ffh,003h,0b0h,000h,0f3h,083h,0ffh,000h,078h,000h,0f8h,070h,0bfh,000h,00fh	; 5dc0  G........x..p...
	defb 040h,0ffh,00fh,05fh,000h,000h,000h,0ffh,0f0h,03fh,000h,000h,000h,0ffh,0ffh,0ffh	; 5dd0  @.._.....?......
	defb 018h,006h,000h,000h,000h,0feh,0ffh,0ffh,001h,000h,000h,0fdh,07fh,0ffh,002h,000h	; 5de0  ................
	defb 000h,0fah,07fh,0ffh,004h,000h,000h,0f4h,0ffh,0ffh,004h,000h,000h,0f5h,0ffh,0ffh	; 5df0  ................
	defb 008h,000h,000h,0e9h,0ffh,0ffh,008h,000h,000h,0ebh,0ffh,0ffh,008h,000h,000h,0c9h	; 5e00  ................
	defb 0ffh,0ffh,012h,000h,000h,0d2h,048h,041h,035h,005h,0b0h,0b1h,005h,0b0h,04bh,081h	; 5e10  ......HA5.....K.
	defb 080h,048h,081h,083h,04bh,082h,000h,048h,082h,03fh,06bh,0a0h,000h,068h,0adh,0ffh	; 5e20  .H..K..H.?k..h..
	defb 04bh,090h,000h,049h,097h,0ffh,037h,000h,000h,031h,003h,0ffh,006h,000h,000h,082h	; 5e30  K..I..7..1......
	defb 047h,0ffh,010h,000h,000h,0d1h,0ffh,0ffh,010h,000h,000h,0d3h,0ffh,0ffh,008h,000h	; 5e40  G...............
	defb 000h,0ebh,0ffh,0ffh,008h,000h,000h,0e9h,0ffh,0ffh,004h,000h,000h,0f4h,0ffh,0ffh	; 5e50  ................
	defb 000h,000h,000h,0f8h,07fh,0ffh,001h,000h,000h,0fdh,07fh,0ffh,000h,000h,000h,0feh	; 5e60  ................
	defb 0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0f3h,0ffh,000h,000h,0f0h,04fh	; 5e70  ...............O
	defb 001h,0b0h,0d9h,0b3h,007h,0d8h,086h,04bh,006h,00ch,0c4h,005h,00ch,0c8h,0e8h,0c1h	; 5e80  .......K........
	defb 00dh,024h,0e9h,025h,01ah,036h,0d2h,036h,00ah,040h,0cah,041h,012h,0bch,0d2h,0bdh	; 5e90  .$.%.6.6.@.A....
	defb 019h,04eh,0d1h,04eh,008h,04eh,0c8h,04eh,003h,072h,0e3h,072h,001h,02ch,0f1h,02dh	; 5ea0  .N.N.N.N.r.r.,.-
	defb 000h,000h,0feh,043h,010h,004h,000h,000h,0ffh,01fh,000h,040h,0feh,047h,000h,010h	; 5eb0  ...C.......@.G..
	defb 0ffh,097h,000h,008h,0fch,0cbh,003h,018h,0fbh,04bh,004h,098h,0f4h,08bh,008h,0b0h	; 5ec0  .........K......
	defb 0a8h,097h,009h,070h,029h,017h,056h,0e0h,056h,027h,001h,0c8h,000h,0cbh,037h,010h	; 5ed0  ...p).V.V'....7.
	defb 0a3h,013h,00ch,000h,08ch,0e3h,000h,000h,0e3h,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 5ee0  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,00fh,000h,0d0h,0feh,0d3h	; 5ef0  ................
	defb 000h,0e8h,0feh,089h,001h,09ch,0fdh,01ch,001h,082h,0f9h,002h,003h,031h,0f2h,031h	; 5f00  .............1.1
	defb 003h,04eh,0f2h,04eh,003h,04eh,0fah,04eh,003h,072h,0fah,072h,003h,02dh,0f2h,02dh	; 5f10  .N.N.N.N.r.r.-.-
	defb 003h,083h,0f2h,003h,001h,08ah,0f9h,00ah,001h,0d4h,0fdh,014h,000h,0e8h,0feh,089h	; 5f20  ................
	defb 000h,0d0h,0feh,0d3h,000h,000h,0ffh,00fh,010h,004h,000h,000h,0e1h,0ffh,010h,000h	; 5f30  ................
	defb 0d0h,03fh,021h,080h,0a1h,09fh,045h,0c0h,054h,05fh,009h,0c0h,038h,04fh,00ch,0e0h	; 5f40  .?!...E.T_..8O..
	defb 0ech,023h,012h,0e8h,0d2h,029h,012h,0eah,0d2h,02ah,016h,0e0h,0d6h,020h,012h,0e0h	; 5f50  .#...)...*... ..
	defb 0d2h,025h,00ch,0c0h,0ech,04fh,009h,0c0h,038h,05fh,045h,080h,054h,09fh,021h,000h	; 5f60  .%...O..8_E.T.!.
	defb 0a1h,03fh,010h,000h,0d0h,07fh,000h,000h,0e1h,0ffh,010h,004h,000h,000h,0ffh,0ffh	; 5f70  .?..............
	defb 000h,000h,0ffh,0cfh,000h,000h,0f2h,00fh,00dh,080h,0cdh,09bh,01bh,0e0h,0d2h,061h	; 5f80  ...............a
	defb 030h,060h,0a0h,023h,013h,030h,083h,017h,024h,0b0h,0a4h,097h,06ch,058h,06ch,04bh	; 5f90  0`.#.0..$...lXlK
	defb 002h,050h,082h,053h,03dh,048h,0bdh,04bh,072h,098h,072h,08bh,072h,010h,072h,013h	; 5fa0  .P.S=H.Kr.r.r.r.
	defb 04eh,0c0h,04eh,0c7h,034h,080h,0b4h,08fh,000h,000h,0c2h,07fh,010h,004h,000h,000h	; 5fb0  N.N.4...........
	defb 0f8h,0ffh,002h,000h,0e2h,07fh,008h,000h,0e9h,0ffh,010h,000h,0d3h,03fh,018h,0c0h	; 5fc0  .............?..
	defb 0d2h,0dfh,019h,020h,0d1h,02fh,00dh,010h,0e9h,015h,00eh,090h,0e8h,094h,007h,06ah	; 5fd0  ... ./.........j
	defb 0e4h,06ah,013h,080h,0d3h,000h,008h,0ech,0c8h,0c5h,000h,030h,0c7h,031h,000h,000h	; 5fe0  .j.........0.1..
	defb 0ffh,0c7h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h	; 5ff0  ................
	defb 000h,000h,0f0h,0ffh,00bh,000h,0cbh,07fh,017h,000h,091h,07fh,039h,080h,038h,0bfh	; 6000  ............9.8.
	defb 041h,080h,040h,09fh,08ch,0c0h,08ch,04fh,072h,0c0h,072h,04fh,072h,0c0h,072h,05fh	; 6010  A.@....Or.rOr.r_
	defb 04eh,0c0h,04eh,05fh,0b4h,0c0h,0b4h,04fh,0c1h,0c0h,0c0h,04fh,051h,080h,050h,09fh	; 6020  N.N_...O...OQ.P.
	defb 02bh,080h,028h,0bfh,017h,000h,091h,07fh,00bh,000h,0cbh,07fh,000h,000h,0f0h,0ffh	; 6030  +.(.............
	defb 010h,004h,000h,000h,0ffh,087h,000h,008h,0fch,00bh,001h,084h,0f9h,085h,003h,0a2h	; 6040  ................
	defb 0fah,02ah,003h,090h,0f2h,01ch,007h,030h,0c4h,037h,017h,048h,094h,04bh,057h,048h	; 6050  .*.....0.7.H.KWH
	defb 054h,04bh,007h,068h,004h,06bh,007h,048h,0a4h,04bh,003h,030h,0f2h,037h,003h,090h	; 6060  TK.h.k.H.K.0.7..
	defb 0fah,01ch,001h,0a2h,0f9h,02ah,000h,084h,0fch,085h,000h,008h,0feh,00bh,000h,000h	; 6070  .....*..........
	defb 0ffh,087h,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,01fh,000h,020h,0feh,0a7h	; 6080  ............. ..
	defb 000h,008h,0ffh,083h,000h,018h,0fch,0cbh,003h,018h,0fbh,04bh,004h,088h,0f4h,08bh	; 6090  ...........K....
	defb 008h,0b0h,0a8h,097h,009h,030h,029h,011h,006h,060h,036h,023h,001h,0c0h,000h,0c3h	; 60a0  .....0)..`6#....
	defb 02bh,004h,0a3h,015h,01ch,000h,08ch,018h,000h,040h,0c2h,04eh,000h,000h,0ffh,08fh	; 60b0  +........@.N....
	defb 000h,000h,0ffh,0e7h,018h,006h,002h,000h,000h,0fah,0ffh,0ffh,005h,000h,000h,0f5h	; 60c0  ................
	defb 03fh,0ffh,000h,080h,000h,0f8h,01fh,0ffh,000h,040h,000h,0ffh,01fh,0ffh,000h,0a0h	; 60d0  ?........@......
	defb 000h,0f8h,08fh,0ffh,007h,060h,000h,0f7h,04fh,0ffh,008h,0a0h,000h,0e8h,08fh,0ffh	; 60e0  .....`..O.......
	defb 00ch,0b0h,000h,08ch,087h,0ffh,027h,070h,000h,027h,007h,0ffh,048h,0f0h,000h,048h	; 60f0  ......'p.'..H..H
	defb 003h,0ffh,002h,0f0h,000h,002h,000h,0ffh,025h,06ah,000h,0a4h,00ah,07fh,015h,090h	; 6100  ........%j......
	defb 000h,094h,010h,03fh,018h,060h,0c0h,0d8h,060h,0cfh,010h,004h,070h,0d3h,004h,077h	; 6110  ...?.`..`...p..w
	defb 000h,000h,020h,0e7h,083h,023h,000h,000h,008h,0ffh,083h,089h,000h,018h,000h,0ffh	; 6120  .. ..#..........
	defb 09bh,0e0h,000h,01ch,000h,0ffh,0ddh,0f8h,000h,004h,000h,0ffh,0e5h,0fch,000h,002h	; 6130  ................
	defb 000h,0ffh,0fah,07fh,000h,000h,000h,0ffh,0fch,03fh,000h,000h,000h,0ffh,0feh,03fh	; 6140  .........?.....?
	defb 000h,000h,000h,0ffh,0ffh,03fh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0f8h,0ffh	; 6150  .....?..........
	defb 004h,000h,0e5h,07fh,010h,000h,0c1h,0ffh,018h,000h,0d3h,03fh,018h,0c0h,0d2h,0dfh	; 6160  ...........?....
	defb 011h,020h,0d1h,02fh,00dh,010h,0e9h,015h,00ch,090h,088h,094h,006h,060h,0c4h,06ch	; 6170  . ./.........`.l
	defb 003h,080h,0c3h,000h,020h,0d4h,0a8h,0c5h,000h,038h,018h,031h,002h,000h,072h,043h	; 6180  .... ....8.1..rC
	defb 000h,000h,0f1h,0ffh,000h,000h,0e7h,0ffh,018h,006h,000h,000h,040h,0ffh,0ffh,05fh	; 6190  ............@.._
	defb 000h,000h,0a0h,0ffh,0fch,0afh,000h,001h,000h,0ffh,0f8h,01fh,000h,002h,000h,0ffh	; 61a0  ................
	defb 0f8h,0ffh,000h,005h,000h,0ffh,0f1h,01fh,000h,006h,0e0h,0ffh,0f2h,0efh,000h,005h	; 61b0  ................
	defb 010h,0ffh,0f1h,017h,000h,00dh,030h,0ffh,0e1h,031h,000h,00eh,0e4h,0ffh,0e0h,0e4h	; 61c0  ......0..1......
	defb 000h,00fh,012h,0ffh,0c0h,012h,000h,00fh,040h,0ffh,000h,040h,000h,056h,0a4h,0feh	; 61d0  ........@..@.V..
	defb 050h,025h,000h,009h,0a8h,0fch,008h,029h,003h,006h,018h,0f3h,006h,01bh,00eh,020h	; 61e0  P%.....)....... 
	defb 008h,0eeh,020h,0cbh,004h,000h,000h,0c4h,0c1h,0e7h,010h,000h,000h,091h,0c1h,0ffh	; 61f0  .. .............
	defb 000h,018h,000h,007h,0d9h,0ffh,000h,038h,000h,01fh,0bbh,0ffh,000h,020h,000h,03fh	; 6200  .......8..... .?
	defb 0a7h,0ffh,000h,040h,000h,0feh,05fh,0ffh,000h,000h,000h,0fch,03fh,0ffh,000h,000h	; 6210  ...@.._.....?...
	defb 000h,0fch,07fh,0ffh,000h,000h,000h,0fch,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh	; 6220  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0e3h,000h,010h,0ffh,0d1h,000h,00ch,0fch,005h	; 6230  ................
	defb 001h,0c4h,0f9h,0c5h,002h,02ch,0f2h,025h,006h,028h,0f6h,02bh,004h,058h,0f4h,04bh	; 6240  .....,.%.(.+.X.K
	defb 003h,0b0h,0e3h,097h,000h,060h,080h,027h,02ch,0c0h,0a0h,0dfh,00fh,000h,08fh,01fh	; 6250  .....`.',.......
	defb 000h,000h,0c0h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h	; 6260  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0e3h,000h,010h,0fch,011h,001h,084h,0f9h,085h,007h,04ch	; 6270  ...............L
	defb 0f7h,045h,006h,02ch,0e6h,025h,008h,028h,0e8h,02bh,00ch,058h,0ech,04bh,007h,0b0h	; 6280  .E.,.%.(.+.X.K..
	defb 0e7h,093h,000h,068h,080h,029h,025h,0c0h,0a0h,0c1h,00fh,000h,08fh,018h,000h,0c0h	; 6290  ...h.)%.........
	defb 0c0h,0dfh,000h,000h,0feh,00fh,000h,000h,0ffh,0c7h,000h,000h,0ffh,0ffh,018h,006h	; 62a0  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; 62b0  ................
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0fbh,000h,000h,004h,0ffh,0f8h,075h,000h,001h	; 62c0  .............u..
	defb 008h,0ffh,000h,009h,000h,066h,074h,0fch,060h,075h,001h,0fbh,028h,0fdh,0f8h,02bh	; 62d0  .....ft.`u..(..+
	defb 003h,085h,080h,0fbh,084h,003h,003h,002h,0c0h,0fbh,002h,057h,003h,002h,080h,0f3h	; 62e0  ...........W....
	defb 002h,03fh,004h,082h,080h,0f4h,082h,0bfh,004h,002h,000h,0e4h,002h,03fh,002h,002h	; 62f0  .?...........?..
	defb 000h,0e2h,002h,03fh,00bh,004h,0c0h,0e3h,004h,0dfh,00ch,0f8h,040h,0c0h,0f8h,05fh	; 6300  ...?........@.._
	defb 00eh,000h,000h,080h,001h,01fh,027h,0e4h,000h,0a3h,005h,09fh,034h,01ah,000h,0b4h	; 6310  ......'.....4...
	defb 01ah,0ffh,074h,002h,000h,075h,0e2h,0ffh,038h,000h,000h,03bh,0f8h,0ffh,020h,000h	; 6320  ..t..u..8..;.. .
	defb 000h,0a7h,0ffh,0ffh,000h,000h,000h,0cfh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; 6330  ................
	defb 018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 6340  ................
	defb 000h,0ffh,0feh,047h,000h,001h,098h,0ffh,0e1h,09bh,000h,00eh,04ch,0ffh,000h,04dh	; 6350  ...G........L..M
	defb 000h,00fh,028h,0fch,000h,029h,000h,063h,074h,0f8h,060h,075h,001h,0e5h,0a8h,0f1h	; 6360  ..(..).ct.`u....
	defb 0e4h,029h,003h,01ah,080h,0f3h,01ah,003h,003h,0a1h,040h,0e3h,0a1h,057h,002h,041h	; 6370  .)........@..W.A
	defb 000h,0e2h,041h,03fh,001h,0c0h,080h,0e1h,0c0h,0bfh,000h,001h,000h,0c0h,001h,03fh	; 6380  ..A?...........?
	defb 014h,021h,000h,0c4h,021h,01fh,034h,002h,0c0h,0a4h,002h,0dfh,013h,00ch,040h,0d3h	; 6390  .!..!.4.......@.
	defb 00ch,05fh,028h,0f8h,000h,0a0h,0f9h,00fh,02bh,004h,000h,0a3h,005h,08fh,00ch,018h	; 63a0  ._(.....+.......
	defb 000h,0c4h,018h,0efh,00ch,002h,000h,0e5h,0c2h,0ffh,018h,000h,000h,01bh,0f0h,07fh	; 63b0  ................
	defb 060h,000h,000h,063h,0fch,0ffh,030h,000h,000h,033h,0ffh,0ffh,000h,000h,000h,0c7h	; 63c0  `..c..0..3......
	defb 0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0c7h,0ffh	; 63d0  ................
	defb 008h,000h,08bh,0ffh,030h,000h,0a0h,03fh,023h,080h,0a3h,09fh,034h,040h,0a4h,04fh	; 63e0  ....0..?#...4@.O
	defb 014h,060h,0d4h,06fh,01ah,020h,0d2h,02fh,00dh,0c0h,0e9h,0c7h,006h,000h,0e4h,001h	; 63f0  .`.o. ./........
	defb 003h,034h,0fbh,005h,000h,0f0h,0f8h,0f1h,000h,000h,0ffh,003h,000h,000h,0ffh,0ffh	; 6400  .4..............
	defb 000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0c7h,0ffh,008h,000h	; 6410  ................
	defb 088h,03fh,021h,080h,0a1h,09fh,032h,0e0h,0a2h,0efh,034h,060h,0a4h,067h,014h,010h	; 6420  .?!...2...4`.g..
	defb 0d4h,017h,01ah,030h,0d2h,037h,00dh,0e0h,0c9h,0e7h,016h,000h,094h,001h,003h,0a4h	; 6430  ...0.7..........
	defb 083h,005h,000h,0f0h,018h,0f1h,003h,000h,0fbh,003h,000h,000h,0f0h,07fh,000h,000h	; 6440  ................
	defb 0e3h,0ffh,000h,000h,0ffh,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 6450  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0dfh,0ffh,0ffh	; 6460  ................
	defb 020h,000h,000h,0aeh,01fh,0ffh,010h,080h,000h,090h,000h,0ffh,02eh,066h,000h,0aeh	; 6470   ............f..
	defb 006h,03fh,014h,0dfh,080h,0d4h,01fh,0bfh,001h,0a1h,0c0h,0c0h,021h,0dfh,003h,040h	; 6480  .?..........!..@
	defb 0c0h,0eah,040h,0dfh,001h,040h,0c0h,0fch,040h,0cfh,001h,041h,020h,0fdh,041h,02fh	; 6490  ..@..@..@..A .A/
	defb 000h,040h,020h,0fch,040h,027h,000h,040h,040h,0fch,040h,047h,003h,020h,0d0h,0fbh	; 64a0  .@ .@'.@@.@G. ..
	defb 020h,0c7h,002h,01fh,030h,0fah,01fh,003h,000h,000h,070h,0f8h,080h,001h,000h,027h	; 64b0   ...0.....p....'
	defb 0e4h,0f9h,0a0h,0c5h,000h,058h,02ch,0ffh,058h,02dh,000h,040h,02eh,0ffh,047h,0aeh	; 64c0  .....X,.X-.@..G.
	defb 000h,000h,01ch,0ffh,01fh,0dch,000h,000h,004h,0ffh,0ffh,0e5h,000h,000h,000h,0ffh	; 64d0  ................
	defb 0ffh,0f3h,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h,000h,000h,000h,0ffh,0ffh,0ffh	; 64e0  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0e2h,07fh,0ffh,019h,080h,000h,0d9h	; 64f0  ................
	defb 087h,0ffh,032h,070h,000h,0b2h,000h,0ffh,014h,0f0h,000h,094h,000h,03fh,02eh,0c6h	; 6500  ..2p.........?..
	defb 000h,0aeh,006h,01fh,015h,0a7h,080h,094h,027h,08fh,001h,058h,0c0h,0c0h,058h,0cfh	; 6510  ........'..X..X.
	defb 002h,085h,0c0h,0eah,085h,0c7h,000h,082h,040h,0fch,082h,047h,001h,003h,080h,0fdh	; 6520  ........@..G....
	defb 003h,087h,000h,080h,000h,0fch,080h,003h,000h,084h,028h,0f8h,084h,023h,003h,040h	; 6530  ..........(..#.@
	defb 02ch,0fbh,040h,025h,002h,030h,0c8h,0fah,030h,0cbh,000h,01fh,014h,0f0h,09fh,005h	; 6540  ,.@%.0..0.......
	defb 000h,020h,0d4h,0f1h,0a0h,0c5h,000h,018h,030h,0f7h,018h,023h,000h,040h,030h,0ffh	; 6550  . ......0..#.@0.
	defb 043h,0a7h,000h,000h,018h,0feh,00fh,0d8h,000h,000h,006h,0ffh,03fh,0c6h,000h,000h	; 6560  C...........?...
	defb 00ch,0ffh,0ffh,0cch,000h,000h,000h,0ffh,0ffh,0e3h,008h,001h,000h,000h,000h,000h	; 6570  ................
	defb 000h,000h,000h,000h,008h,001h,000h,000h,000h,000h,000h,000h,000h,000h,008h,001h	; 6580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,001h,000h,000h,000h,000h,000h,000h	; 6590  ................
	defb 000h,000h,008h,001h,000h,000h,000h,000h,000h,000h,000h,000h,008h,002h,000h,0f0h	; 65a0  ................
	defb 006h,0c0h,01eh,000h,07eh,060h,01eh,018h,006h,006h,000h,0c0h,000h,0f0h,008h,002h	; 65b0  ....~`..........
	defb 000h,00fh,060h,003h,078h,000h,07eh,006h,078h,018h,060h,060h,000h,003h,000h,00fh	; 65c0  ..`.x.~.x.``....
	defb 010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 65d0  ................
	defb 0f8h,07fh,006h,000h,0f6h,03fh,009h,0c0h,0e9h,0dfh,009h,0c0h,0e9h,0cfh,00eh,040h	; 65e0  .....?.........@
	defb 0eeh,04fh,005h,080h,0f5h,08fh,000h,000h,0f8h,00fh,000h,000h,0fch,01fh,000h,000h	; 65f0  .O..............
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 6600  ................
	defb 0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 6610  ................
	defb 000h,000h,0f8h,07fh,005h,080h,0f5h,0bfh,00eh,040h,0eeh,05fh,009h,0c0h,0e9h,0cfh	; 6620  .........@._....
	defb 009h,0c0h,0e9h,0cfh,006h,080h,0f6h,08fh,000h,000h,0f8h,00fh,000h,000h,0fch,01fh	; 6630  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 6640  ................
	defb 000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 6650  ................
	defb 0f8h,03fh,001h,080h,0e1h,09fh,009h,0c0h,0c9h,0cfh,007h,080h,0c7h,08fh,01fh,000h	; 6660  .?..............
	defb 0dfh,003h,01fh,080h,0dfh,081h,017h,0e0h,0d7h,0e1h,00bh,0c0h,0cbh,0c1h,000h,080h	; 6670  ................
	defb 0e0h,081h,000h,000h,0f0h,001h,000h,000h,0fch,001h,000h,000h,0ffh,003h,000h,000h	; 6680  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 6690  ................
	defb 000h,000h,0f8h,03fh,007h,000h,0e7h,01fh,00fh,0c0h,0cfh,0cfh,018h,0c0h,0d8h,0cfh	; 66a0  ...?............
	defb 010h,060h,0d0h,063h,018h,0c0h,0d8h,0c1h,00fh,0a0h,0cfh,0a1h,00fh,0c0h,0cfh,0c1h	; 66b0  .`.c............
	defb 006h,080h,0e6h,081h,000h,000h,0f0h,001h,000h,000h,0fch,001h,000h,000h,0ffh,003h	; 66c0  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h	; 66d0  ................
	defb 0ffh,0ffh,000h,000h,0f8h,07fh,007h,000h,0e7h,01fh,00eh,000h,0ceh,00fh,01ch,000h	; 66e0  ................
	defb 0dch,00fh,00bh,0a0h,08bh,0a7h,006h,050h,086h,057h,006h,050h,086h,057h,00bh,0d0h	; 66f0  .......P.W.P.W..
	defb 08bh,0d7h,01dh,020h,0ddh,02fh,00eh,000h,0ceh,00fh,006h,000h,0e6h,01fh,000h,000h	; 6700  ... ./..........
	defb 0f8h,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh	; 6710  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0f8h,07fh,003h,080h,0e3h,09fh,00dh,0c0h,0cdh,0cfh	; 6720  ................
	defb 01eh,020h,0deh,02fh,03ch,010h,0bch,017h,038h,010h,0b8h,017h,036h,030h,0b6h,037h	; 6730  . ./<...8...60.7
	defb 00fh,0b0h,08fh,0b7h,006h,040h,0c6h,04fh,006h,040h,0c6h,04fh,007h,080h,0e7h,09fh	; 6740  .....@.O.@.O....
	defb 000h,000h,0f8h,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h	; 6750  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f8h,07fh,007h,080h,0e7h,09fh,006h,040h	; 6760  ...............@
	defb 0c6h,04fh,006h,040h,0c6h,04fh,00fh,0b0h,08fh,0b7h,036h,030h,0b6h,037h,038h,010h	; 6770  .O.@.O....60.78.
	defb 0b8h,017h,03ch,010h,0bch,017h,01eh,020h,0deh,02fh,00dh,0c0h,0cdh,0cfh,003h,080h	; 6780  ..<.... ./......
	defb 0e3h,09fh,000h,000h,0f8h,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h	; 6790  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f8h,07fh,000h,000h,0e0h,01fh	; 67a0  ................
	defb 000h,000h,0c0h,00fh,000h,000h,0c0h,00fh,000h,000h,080h,007h,000h,000h,080h,007h	; 67b0  ................
	defb 000h,000h,080h,007h,000h,000h,080h,007h,000h,000h,0c0h,00fh,000h,000h,0c0h,00fh	; 67c0  ................
	defb 000h,000h,0e0h,01fh,000h,000h,0f8h,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 67d0  ................
	defb 018h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 67e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 67f0  ................
	defb 000h,000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6800  ................
	defb 000h,007h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0e0h,000h	; 6810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ah,022h,022h,022h,022h,022h	; 6820  ..........."""""
	defb 022h,022h,022h,022h,022h,030h,0e2h,022h,022h,022h,022h,022h,022h,022h,022h,022h	; 6830  """""0."""""""""
	defb 022h,027h,015h,0d7h,057h,057h,057h,057h,057h,057h,057h,057h,057h,058h,0c5h,0d7h	; 6840  "'..WWWWWWWWWX..
	defb 0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,053h,018h,088h,088h,088h,088h,088h	; 6850  .........S......
	defb 088h,088h,088h,088h,088h,088h,0c8h,088h,088h,088h,088h,088h,088h,088h,088h,088h	; 6860  ................
	defb 088h,083h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,058h,0c5h,0ddh	; 6870  ...UUUUUUUUUUX..
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0d3h,022h,022h,022h,022h,022h,022h	; 6880  ..........""""""
	defb 022h,022h,022h,022h,022h,024h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6890  """""$..........
	defb 0ffh,0e1h,035h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,054h,095h,0ddh	; 68a0  ..5UUUUUUUUUUT..
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0d1h,028h,088h,088h,088h,088h,088h	; 68b0  ..........(.....
	defb 088h,088h,088h,088h,088h,08ch,088h,088h,088h,088h,088h,088h,088h,088h,088h,088h	; 68c0  ................
	defb 088h,089h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,01dh,0ddh	; 68d0  ..UUUUUUUUUUUV..
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0d4h,062h,022h,022h,022h,022h,022h	; 68e0  ..........b"""""
	defb 022h,022h,022h,022h,022h,022h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 68f0  """"""?.........
	defb 0ffh,0f0h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,054h,052h,01dh,0ddh	; 6900  ..UUUUUUUUUUTR..
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0d0h,048h,088h,088h,088h,088h,088h	; 6910  ..........H.....
	defb 088h,088h,088h,088h,08ah,0aah,008h,088h,088h,088h,088h,088h,088h,088h,088h,088h	; 6920  ................
	defb 088h,0a8h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,052h,015h,055h	; 6930  ..UUUUUUUUUUUR.U
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,050h,040h,000h,000h,000h,000h,000h	; 6940  UUUUUUUUUP@.....
	defb 000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6950  ................
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h	; 6960  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6970  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6980  ................
	defb 000h,000h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,000h	; 6990  ..`.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,000h	; 69a0  ..........0.....
	defb 000h,000h,000h,000h,000h,00ch,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69b0  ................
	defb 0ffh,0c0h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,081h,0ffh	; 69c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,081h,00ch,000h,000h,000h,000h,000h	; 69d0  ................
	defb 000h,000h,000h,000h,000h,030h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69e0  .....0..........
	defb 0ffh,003h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,0e0h,0ffh	; 69f0  .............`..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,000h,000h,000h,000h,000h,000h	; 6a00  ................
	defb 000h,000h,000h,000h,000h,000h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a10  ................
	defb 0ffh,00fh,010h,006h,000h,000h,000h,0ffh,0ffh,0f1h,000h,000h,000h,0ffh,0ffh,0e0h	; 6a20  ................
	defb 000h,000h,000h,0ffh,03bh,0e0h,000h,000h,000h,0ffh,018h,0c0h,000h,084h,000h,0feh	; 6a30  ....;...........
	defb 084h,001h,000h,084h,000h,0feh,0a5h,003h,001h,002h,000h,0fdh,022h,083h,000h,000h	; 6a40  ............"...
	defb 000h,0f0h,000h,061h,00ch,0e5h,080h,0cch,0e5h,093h,011h,03eh,040h,091h,03eh,04bh	; 6a50  ...a.......>@.>K
	defb 018h,016h,0c0h,018h,016h,0c3h,011h,03ch,040h,091h,03ch,04bh,009h,0e6h,080h,089h	; 6a60  .......<@.<K....
	defb 0e6h,087h,005h,0dah,000h,0c5h,0dah,01fh,000h,0c4h,000h,0f0h,0c4h,07fh,000h,000h	; 6a70  ................
	defb 000h,0ffh,003h,0ffh,010h,006h,000h,084h,000h,0fch,084h,0ffh,001h,062h,000h,0f9h	; 6a80  .............b..
	defb 062h,07fh,000h,09ch,000h,0f8h,09ch,07fh,000h,09ch,000h,0f8h,09ch,07fh,002h,0e1h	; 6a90  b...............
	defb 000h,0f2h,0e1h,033h,006h,059h,080h,0f6h,059h,0a1h,005h,002h,080h,0f5h,002h,0a1h	; 6aa0  ...3.Y..Y.......
	defb 004h,078h,080h,0c4h,078h,081h,004h,0a4h,080h,0c4h,0a4h,087h,006h,085h,080h,0e6h	; 6ab0  .x..x...........
	defb 085h,083h,004h,078h,080h,0f4h,078h,087h,003h,087h,000h,0fbh,087h,007h,001h,0feh	; 6ac0  ...x..x.........
	defb 000h,0fdh,0feh,08fh,000h,0fch,000h,0fch,0fch,00fh,000h,000h,000h,0ffh,000h,01fh	; 6ad0  ................
	defb 000h,000h,000h,0ffh,0f8h,0ffh,010h,006h,000h,000h,000h,0ffh,007h,0ffh,000h,098h	; 6ae0  ................
	defb 000h,0feh,09bh,0ffh,000h,050h,000h,0feh,053h,0bfh,001h,0ach,000h,0fdh,0adh,00fh	; 6af0  .....P..S.......
	defb 001h,072h,000h,0fdh,072h,08fh,002h,001h,000h,0fah,001h,04fh,006h,079h,080h,0f6h	; 6b00  .r..r......O.y..
	defb 079h,08fh,004h,0a4h,080h,0c4h,0a4h,08fh,006h,085h,080h,0c6h,085h,08fh,006h,079h	; 6b10  y..............y
	defb 080h,0e6h,079h,09fh,003h,003h,000h,0f3h,003h,01fh,002h,0fdh,000h,0f2h,0fdh,03fh	; 6b20  ..y............?
	defb 003h,0cfh,000h,0fbh,0cfh,03fh,001h,0eeh,000h,0fdh,0eeh,0ffh,000h,0fch,000h,0fch	; 6b30  .....?..........
	defb 0fch,0ffh,000h,000h,000h,0ffh,003h,0ffh,010h,006h,000h,000h,000h,0ffh,0ffh,0ffh	; 6b40  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; 6b50  ................
	defb 09fh,03bh,000h,000h,000h,0ffh,08ch,00dh,000h,000h,000h,0f3h,038h,065h,000h,000h	; 6b60  .;..........8e..
	defb 000h,0e1h,004h,095h,000h,078h,000h,0c3h,07ah,001h,010h,0a4h,020h,0d0h,0a4h,021h	; 6b70  .....x..z... ..!
	defb 002h,085h,000h,0c2h,085h,003h,01fh,07bh,0e0h,0dfh,07bh,0e3h,019h,086h,060h,0d9h	; 6b80  .......{..{...`.
	defb 086h,067h,000h,078h,000h,0e4h,078h,09fh,000h,020h,000h,0feh,021h,0ffh,000h,000h	; 6b90  .g.x..x.. ..!...
	defb 000h,0ffh,087h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,010h,006h,000h,000h,000h,0ffh	; 6ba0  ................
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; 6bb0  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,09fh,000h,000h,000h,0ffh,0feh,00fh	; 6bc0  ................
	defb 000h,000h,000h,0e6h,078h,003h,000h,000h,000h,0f0h,001h,01ch,000h,078h,000h,01ch	; 6bd0  ....x........x..
	defb 078h,0e2h,002h,0a5h,000h,002h,0a5h,002h,02eh,085h,0d0h,02eh,085h,0d3h,019h,07ah	; 6be0  x..............z
	defb 060h,099h,07ah,067h,001h,086h,000h,0e5h,086h,09fh,000h,0fch,000h,0fch,0fch,0ffh	; 6bf0  `.zg............
	defb 000h,000h,000h,0ffh,003h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,008h,002h,000h,000h	; 6c00  ................
	defb 07eh,07eh,07eh,042h,07eh,042h,07eh,042h,07eh,042h,07eh,07eh,000h,000h,008h,002h	; 6c10  ~~~B~B~B~B~~....
	defb 000h,0ffh,000h,0e3h,014h,0d5h,036h,0b6h,000h,080h,036h,0b6h,014h,0d5h,000h,0e3h	; 6c20  ......6...6.....

; ----------------------------------------------------------------------
; DATOS titulo: El rotulo de la portada: lineas, bytes de ancho (bit 7: con
;   colores), el dibujo y sus atributos
;   0x6c30..0x6d64  (308 bytes)
DATA_titulo:
	defb 00fh,092h	; 6c30
	defb 030h,00ch,060h,03eh,006h,006h,03fh,0c6h,000h,000h,0feh,030h,073h,0ffh,03fh,081h	; 6c32  0.`>..?....0s.?.
	defb 0f0h,01ch,038h,01ch,060h,0ffh,086h,006h,03fh,0c6h,000h,001h,0fch,060h,0e7h,0feh	; 6c42  ..8.`...?....`..
	defb 071h,0c7h,0f8h,038h,03ch,03ch,061h,0e1h,0c6h,006h,030h,006h,000h,003h,080h,0c1h	; 6c52  q..8<<a...0.....
	defb 0c0h,0e0h,0e3h,08eh,018h,070h,03eh,07ch,061h,080h,0c6h,006h,030h,006h,000h,007h	; 6c62  .....p>|a...0...
	defb 0f1h,083h,081h,0c1h,0feh,01ch,038h,0e0h,037h,0ech,063h,000h,006h,006h,030h,006h	; 6c72  ......8.7.c...0.
	defb 000h,00fh,0e3h,08fh,003h,083h,087h,03ch,071h,0c0h,033h,0cch,063h,000h,006h,006h	; 6c82  .......<q.3.c...
	defb 03fh,086h,000h,01ch,007h,0feh,007h,007h,00fh,03fh,0e3h,0feh,031h,08ch,063h,000h	; 6c92  ?........?..1.c.
	defb 007h,0feh,03fh,086h,000h,038h,003h,0f8h,00eh,00fh,0feh,03fh,0c7h,0fch,030h,00ch	; 6ca2  ..?..8.....?..0.
	defb 063h,000h,007h,0feh,030h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cb2  c...0...........
	defb 030h,00ch,063h,000h,006h,006h,030h,006h,000h,070h,073h,0feh,03fh,0efh,0feh,0ffh	; 6cc2  0.c...0..ps.?...
	defb 0efh,0fch,030h,00ch,063h,000h,006h,006h,030h,006h,000h,058h,0d4h,001h,040h,000h	; 6cd2  ..0.c...0..X..@.
	defb 0c0h,080h,008h,002h,030h,00ch,061h,080h,0c6h,006h,030h,006h,000h,04dh,094h,001h	; 6ce2  ....0.a...0..M..
	defb 040h,000h,0c0h,080h,008h,002h,030h,00ch,061h,0e1h,0c6h,006h,030h,006h,000h,047h	; 6cf2  @.....0.a...0..G
	defb 017h,0ffh,03fh,0c0h,0c0h,0feh,008h,002h,030h,00ch,060h,0ffh,086h,006h,03fh,0c7h	; 6d02  ..?.....0.`...?.
	defb 0fch,042h,014h,001h,000h,020h,0c0h,080h,00fh,0fch,030h,00ch,060h,03eh,006h,006h	; 6d12  .B... ....0.`>..
	defb 03fh,0c7h,0fch,040h,014h,001h,000h,020h,0c0h,080h,008h,004h,000h,000h,000h,000h	; 6d22  ?..@... ........
	defb 000h,000h,000h,000h,000h,040h,014h,001h,07fh,0c0h,0c0h,0ffh,0e8h,002h,046h,046h	; 6d32  .....@........FF
	defb 046h,046h,046h,046h,046h,046h,001h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 6d42  FFFFFF.AAAAAAAAA
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,005h,005h,005h,005h,005h,005h,005h	; 6d52  ................
	defb 005h,005h	; 6d62

; ======================================================================
; CODIGO 0x6d64..0x6e5f  (251 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MICHEL FUTBOL MASTER: LOS MENUS Y EL CAMPEONATO =====
; Esta parte (0x6D64-0x8E99) y la del partido (0x8EC6-0xB776) no estan escritas a mano: las saco un compilador. Cada orden del
; programa original sale siempre con la misma ristra de instrucciones; tools/compilado.py las relee y de ahi salen casi todos los
; comentarios, que dicen la orden entera en su primera instruccion. Las variables son de dos bytes y van desde 0xE204 (src/variables_a.txt).
; ----------------------------------------------------------------------
v_principal:		; Tabla de saltos de esta mitad
	jp principal		;6d64
v_pinta_fuerza:
	jp pinta_fuerza		;6d67
v_vacia_fuerza:
	jp vacia_fuerza		;6d6a
v_lee_mandos:
	jp lee_mandos		;6d6d
v_coloca_saque:
	jp coloca_saque		;6d70
v_repinta_campo:
	jp repinta_campo		;6d73
principal:		; Aqui se vuelve al abandonar un partido o al acabar el campeonato
	call v_arranque_maquina		;6d76   ; rAM en la pagina 1, el VDP, la interrupcion y la memoria
	call v_prepara_sonido		;6d79   ; los tres canales parados y los efectos en la interrupcion
	ld hl,0b823h		;6d7c   ; [0xB823] = 0
	ex de,hl			;6d7f
	ld a,000h		;6d80
	ld (de),a			;6d82
	ld hl,0b822h		;6d83   ; [0xB822] = 0
	ex de,hl			;6d86
	ld a,000h		;6d87
	ld (de),a			;6d89
menu:
	call v_borra_pantalla		;6d8a   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0e290h		;6d8d   ; todas las variables de aqui, a cero
	ld bc,001f4h		;6d90
	call v_borra_memoria		;6d93
	ld a,017h		;6d96   ; semilla = 23
	ld (0e290h),a		;6d98   ; semilla
	ld a,001h		;6d9b   ; minutos = 1
	ld (0e292h),a		;6d9d   ; minutos
	ld a,000h		;6da0   ; cual_pantalla = 0
	ld (0e294h),a		;6da2   ; cual pantalla
	call pinta_pantalla		;6da5   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,06c30h		;6da8   ; p5 = [titulo].b
	ld l,(hl)			;6dab
	ld h,000h		;6dac
	ld (0e20ch),hl		;6dae   ; p5
	ld hl,06c30h		;6db1   ; p6 = [0x6C30 + 1].b
	ld bc,00001h		;6db4
	add hl,bc			;6db7
	ld l,(hl)			;6db8
	ld h,000h		;6db9
	ld (0e20eh),hl		;6dbb   ; p6
	ld hl,06c30h		;6dbe   ; p2 = 0x6C30 + 2
	ld bc,00002h		;6dc1
	add hl,bc			;6dc4
	ld (0e206h),hl		;6dc5   ; el dibujo del titulo: dos bytes de medidas y los puntos
	ld hl,00e20h		;6dc8   ; fila 14 y columna 32
	ld (0e204h),hl		;6dcb   ; p1
	call v_pinta_puntos		;6dce   ; p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
	ld hl,0b963h		;6dd1   ; borra_memoria(hl=0xB963, bc=32)
	ld bc,00020h		;6dd4
	call v_borra_memoria		;6dd7
	ld hl,00000h		;6dda   ; i = 0
	ld (0e21eh),hl		;6ddd   ; i
	ld hl,00007h		;6de0   ; fin_i = 7 + 1
	inc hl			;6de3
	ld (0e252h),hl		;6de4   ; fin i
diferencias_a_cero:		; 100 es empezar igualado: los goles a favor suman y los que encaja restan
	ld hl,0b983h		;6de7   ; [0xB983 + i] = 100
	ld bc,(0e21eh)		;6dea   ; i
	add hl,bc			;6dee
	ex de,hl			;6def
	ld a,064h		;6df0
	ld (de),a			;6df2
	ld hl,(0e21eh)		;6df3   ; i = i + 1
	inc hl			;6df6
	ld (0e21eh),hl		;6df7   ; i
	ld de,(0e252h)		;6dfa   ; si i >= fin_i...
	xor a			;6dfe
	sbc hl,de		;6dff
	jp c,diferencias_a_cero		;6e01   ; si no, a diferencias_a_cero
	ld hl,00000h		;6e04   ; i = 0
	ld (0e21eh),hl		;6e07   ; i
	ld hl,00007h		;6e0a   ; fin_i = 7 + 1
	inc hl			;6e0d
	ld (0e252h),hl		;6e0e   ; fin i
grupos_en_orden:		; El sorteo es fijo: los cuatro primeros paises en el grupo 1 y los demas en el 2
	ld hl,0b98bh		;6e11   ; [0xB98B + i] = i
	ld bc,(0e21eh)		;6e14   ; i
	add hl,bc			;6e18
	ex de,hl			;6e19
	ld a,(0e21eh)		;6e1a   ; i
	ld (de),a			;6e1d
	ld hl,(0e21eh)		;6e1e   ; i = i + 1
	inc hl			;6e21
	ld (0e21eh),hl		;6e22   ; i
	ld de,(0e252h)		;6e25   ; si i >= fin_i...
	xor a			;6e29
	sbc hl,de		;6e2a
	jp c,grupos_en_orden		;6e2c   ; si no, a grupos_en_orden
	ld hl,0be05h		;6e2f   ; el reloj, a cero
	ex de,hl			;6e32
	ld hl,00000h		;6e33
	call v_guarda_palabra		;6e36
	ld hl,0be05h		;6e39   ; y parado
	ld bc,00003h		;6e3c
	add hl,bc			;6e3f
	ex de,hl			;6e40
	ld a,0c9h		;6e41
	ld (de),a			;6e43
	ld hl,0b822h		;6e44   ; [0xB822] = 0
	ex de,hl			;6e47
	ld a,000h		;6e48
	ld (de),a			;6e4a
	ld hl,0b823h		;6e4b   ; [0xB823] = 0
	ex de,hl			;6e4e
	ld a,000h		;6e4f
	ld (de),a			;6e51
	ld a,009h		;6e52   ; posicion = columna 9, fila 9
	ld e,a			;6e54
	ld a,009h		;6e55
	ld d,a			;6e57
	ld (0b820h),de		;6e58   ; posicion
	call v_escribe_texto		;6e5c   ; escribe "0 campeonato"

; ----------------------------------------------------------------------
; DATOS texto_6e5f: Texto: "0 campeonato"
;   0x6e5f..0x6e6c  (13 bytes)
DATA_texto_6e5f:
	defb 030h,020h,063h,061h,06dh,070h,065h,06fh,06eh,061h,074h,06fh,000h	; 6e5f  0 campeonato.

; ======================================================================
; CODIGO 0x6e6c..0x6e79  (13 bytes)
; ======================================================================


	ld a,00bh		;6e6c   ; posicion = columna 9, fila 11
	ld e,a			;6e6e
	ld a,009h		;6e6f
	ld d,a			;6e71
	ld (0b820h),de		;6e72   ; posicion
	call v_escribe_texto		;6e76   ; escribe "1 amistoso 1 jug"

; ----------------------------------------------------------------------
; DATOS texto_6e79: Texto: "1 amistoso 1 jug"
;   0x6e79..0x6e8a  (17 bytes)
DATA_texto_6e79:
	defb 031h,020h,061h,06dh,069h,073h,074h,06fh,073h,06fh,020h,031h,020h,06ah,075h,067h,000h	; 6e79  1 amistoso 1 jug.

; ======================================================================
; CODIGO 0x6e8a..0x6e97  (13 bytes)
; ======================================================================


	ld a,00dh		;6e8a   ; posicion = columna 9, fila 13
	ld e,a			;6e8c
	ld a,009h		;6e8d
	ld d,a			;6e8f
	ld (0b820h),de		;6e90   ; posicion
	call v_escribe_texto		;6e94   ; escribe "2 amistoso 2 jug"

; ----------------------------------------------------------------------
; DATOS texto_6e97: Texto: "2 amistoso 2 jug"
;   0x6e97..0x6ea8  (17 bytes)
DATA_texto_6e97:
	defb 032h,020h,061h,06dh,069h,073h,074h,06fh,073h,06fh,020h,032h,020h,06ah,075h,067h,000h	; 6e97  2 amistoso 2 jug.

; ======================================================================
; CODIGO 0x6ea8..0x6eb5  (13 bytes)
; ======================================================================


	ld a,00fh		;6ea8   ; posicion = columna 9, fila 15
	ld e,a			;6eaa
	ld a,009h		;6eab
	ld d,a			;6ead
	ld (0b820h),de		;6eae   ; posicion
	call v_escribe_texto		;6eb2   ; escribe "3 Redefinir"

; ----------------------------------------------------------------------
; DATOS texto_6eb5: Texto: "3 Redefinir"
;   0x6eb5..0x6ec1  (12 bytes)
DATA_texto_6eb5:
	defb 033h,020h,052h,065h,064h,065h,066h,069h,06eh,069h,072h,000h	; 6eb5  3 Redefinir.

; ======================================================================
; CODIGO 0x6ec1..0x6ece  (13 bytes)
; ======================================================================


	ld a,011h		;6ec1   ; posicion = columna 9, fila 17
	ld e,a			;6ec3
	ld a,009h		;6ec4
	ld d,a			;6ec6
	ld (0b820h),de		;6ec7   ; posicion
	call v_escribe_texto		;6ecb   ; escribe "4 demo"

; ----------------------------------------------------------------------
; DATOS texto_6ece: Texto: "4 demo"
;   0x6ece..0x6ed5  (7 bytes)
DATA_texto_6ece:
	defb 034h,020h,064h,065h,06dh,06fh,000h	; 6ece

; ======================================================================
; CODIGO 0x6ed5..0x6ee2  (13 bytes)
; ======================================================================


	ld a,015h		;6ed5   ; posicion = columna 2, fila 21
	ld e,a			;6ed7
	ld a,002h		;6ed8
	ld d,a			;6eda
	ld (0b820h),de		;6edb   ; posicion
	call v_escribe_texto		;6edf   ; escribe "programa: Pedro Sudon"

; ----------------------------------------------------------------------
; DATOS texto_6ee2: Texto: "programa: Pedro Sudon"
;   0x6ee2..0x6ef8  (22 bytes)
DATA_texto_6ee2:
	defb 070h,072h,06fh,067h,072h,061h,06dh,061h,03ah,020h,050h,065h,064h,072h,06fh,020h,053h,075h,064h,06fh,06eh,000h	; 6ee2  programa: Pedro Sudon.

; ======================================================================
; CODIGO 0x6ef8..0x6f05  (13 bytes)
; ======================================================================


	ld a,016h		;6ef8   ; posicion = columna 1, fila 22
	ld e,a			;6efa
	ld a,001h		;6efb
	ld d,a			;6efd
	ld (0b820h),de		;6efe   ; posicion
	call v_escribe_texto		;6f02   ; escribe "Graficos:  J.Cubedo y"

; ----------------------------------------------------------------------
; DATOS texto_6f05: Texto: "Graficos:  J.Cubedo y"
;   0x6f05..0x6f1b  (22 bytes)
DATA_texto_6f05:
	defb 047h,072h,061h,066h,069h,063h,06fh,073h,03ah,020h,020h,04ah,02eh,043h,075h,062h,065h,064h,06fh,020h,079h,000h	; 6f05  Graficos:  J.Cubedo y.

; ======================================================================
; CODIGO 0x6f1b..0x6f28  (13 bytes)
; ======================================================================


	ld a,017h		;6f1b   ; posicion = columna 14, fila 23
	ld e,a			;6f1d
	ld a,00eh		;6f1e
	ld d,a			;6f20
	ld (0b820h),de		;6f21   ; posicion
	call v_escribe_texto		;6f25   ; escribe "Snatcho"

; ----------------------------------------------------------------------
; DATOS texto_6f28: Texto: "Snatcho"
;   0x6f28..0x6f30  (8 bytes)
DATA_texto_6f28:
	defb 053h,06eh,061h,074h,063h,068h,06fh,000h	; 6f28  Snatcho.

; ======================================================================
; CODIGO 0x6f30..0x6f40  (16 bytes)
; ======================================================================


	call v_baja_linea		;6f30
	ld a,016h		;6f33   ; la @ es el dibujo del simbolo de copyright
	ld e,a			;6f35
	ld a,019h		;6f36
	ld d,a			;6f38
	ld (0b820h),de		;6f39   ; posicion
	call v_escribe_texto		;6f3d   ; escribe "@ 1989"

; ----------------------------------------------------------------------
; DATOS texto_6f40: Texto: "@ 1989"
;   0x6f40..0x6f47  (7 bytes)
DATA_texto_6f40:
	defb 040h,020h,031h,039h,038h,039h,000h	; 6f40

; ======================================================================
; CODIGO 0x6f47..0x7058  (273 bytes)
; ======================================================================


	call v_nada_1		;6f47
	call repone_banderas		;6f4a   ; los ocho huecos, con las ocho banderas
mira_menu:		; Las teclas 0 a 4. Si nadie toca nada en 65.536 vueltas, la demostracion
	ld a,000h		;6f4d   ; campeonato
	call v_tecla_pulsada		;6f4f
	or a			;6f52
	jp nz,L_6F5C		;6f53   ; si no, a 0x6F5C
	call v_nada_2		;6f56
	jp campeonato		;6f59
L_6F5C:
	ld a,001h		;6f5c   ; amistoso de un jugador
	call v_tecla_pulsada		;6f5e
	or a			;6f61
	jp nz,L_6F70		;6f62   ; si no, a 0x6F70
	ld a,002h		;6f65   ; con_maquina = 2
	ld (0e296h),a		;6f67   ; con maquina
	call v_nada_2		;6f6a
	jp amistoso		;6f6d
L_6F70:
	ld a,002h		;6f70   ; amistoso de dos
	call v_tecla_pulsada		;6f72
	or a			;6f75
	jp nz,L_6F84		;6f76   ; si no, a 0x6F84
	ld a,000h		;6f79   ; con_maquina = 0
	ld (0e296h),a		;6f7b   ; con maquina
	call v_nada_2		;6f7e
	jp amistoso		;6f81
L_6F84:
	ld a,003h		;6f84   ; redefinir
	call v_tecla_pulsada		;6f86
	or a			;6f89
	jp nz,L_6F96		;6f8a   ; si no, a 0x6F96
	call v_nada_2		;6f8d
	call redefinir		;6f90   ; las teclas de cada teclado, o todas, con la pausa y la velocidad
	jp menu		;6f93
L_6F96:
	ld a,004h		;6f96   ; demostracion
	call v_tecla_pulsada		;6f98
	or a			;6f9b
	jp nz,nadie_toca		;6f9c   ; si no, a nadie_toca
	call v_nada_2		;6f9f
	call demostracion		;6fa2   ; italia contra Espania, los dos del ordenador, con dificultad 4
	jp menu		;6fa5
nadie_toca:
	ld hl,(0e298h)		;6fa8   ; espera_demo = espera_demo + 1
	ld bc,00001h		;6fab
	add hl,bc			;6fae
	ld (0e298h),hl		;6faf   ; espera demo
	ld hl,(0e298h)		;6fb2   ; si espera_demo <> 0...
	ld a,h			;6fb5
	or l			;6fb6
	jp z,demostracion		;6fb7   ; si no, a demostracion
	jp mira_menu		;6fba
demostracion:		; Italia contra Espania, los dos del ordenador, con dificultad 4
	call pitido_de_eleccion		;6fbd   ; un pitido
	ld a,001h		;6fc0   ; demo = 1
	ld (0e29ah),a		;6fc2   ; demo
	ld a,004h		;6fc5   ; dificultad = 4
	ld (0e29ch),a		;6fc7   ; dificultad
	ld a,003h		;6fca   ; con_maquina = 3
	ld (0e296h),a		;6fcc   ; con maquina
	ld hl,00000h		;6fcf   ; Italia
	ld (0e29eh),hl		;6fd2   ; equipo a
	ld hl,00003h		;6fd5   ; Espania
	ld (0e2a0h),hl		;6fd8   ; equipo b
	ld hl,0b83ah		;6fdb   ; las teclas del teclado 1 y del 2
	ex de,hl			;6fde
	ld hl,0b826h		;6fdf   ; teclas control
	ld bc,0000ah		;6fe2
	ldir		;6fe5
	call v_borra_pantalla		;6fe7   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call presenta_partido		;6fea
	jp menu		;6fed
amistoso:		; Pais y control del primero; del segundo, el pais, y el control solo si hay dos jugadores
	ld a,001h		;6ff0   ; no_repite_mando = 1
	ld (0e2a2h),a		;6ff2   ; no repite mando
	call pitido_de_eleccion		;6ff5
	call v_borra_pantalla		;6ff8   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld a,001h		;6ffb   ; num = 1
	ld (0e216h),a		;6ffd   ; num
	call elige_pais		;7000   ; el espacio pasa de bandera y RETURN la coge
	ld a,(0e2a4h)		;7003   ; equipo_a = pais
	ld (0e29eh),a		;7006   ; equipo a
	call pide_control		;7009
	ld hl,(0e21eh)		;700c   ; control_a = i
	ld (0e2a6h),hl		;700f   ; control a
	ld a,002h		;7012   ; num = 2
	ld (0e216h),a		;7014   ; num
	call elige_pais		;7017   ; el espacio pasa de bandera y RETURN la coge
	ld a,(0e2a4h)		;701a   ; equipo_b = pais
	ld (0e2a0h),a		;701d   ; equipo b
	ld a,(0e296h)		;7020   ; si con_maquina = 0...
	or a			;7023
	jp nz,pide_dificultad		;7024   ; si no, a pide_dificultad
	call pide_control		;7027
	ld hl,(0e21eh)		;702a   ; control_b = i
	ld (0e2a8h),hl		;702d   ; control b
	ld a,005h		;7030   ; dificultad = 5
	ld (0e29ch),a		;7032   ; dificultad
	jp a_jugar		;7035
pide_dificultad:		; Contra el ordenador: del 1 al 7
	call v_borra_pantalla		;7038   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,00002h		;703b   ; cual_pantalla = 2
	ld (0e294h),hl		;703e   ; cual pantalla
	call pinta_pantalla		;7041   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;7044   ; [0xB822] = 0
	ex de,hl			;7047
	ld a,000h		;7048
	ld (de),a			;704a
	ld a,005h		;704b   ; posicion = columna 7, fila 5
	ld e,a			;704d
	ld a,007h		;704e
	ld d,a			;7050
	ld (0b820h),de		;7051   ; posicion
	call v_escribe_texto		;7055   ; escribe "Elige  Dificultad"

; ----------------------------------------------------------------------
; DATOS texto_7058: Texto: "Elige  Dificultad"
;   0x7058..0x706a  (18 bytes)
DATA_texto_7058:
	defb 045h,06ch,069h,067h,065h,020h,020h,044h,069h,066h,069h,063h,075h,06ch,074h,061h,064h,000h	; 7058  Elige  Dificultad.

; ======================================================================
; CODIGO 0x706a..0x7142  (216 bytes)
; ======================================================================


	ld hl,00000h		;706a   ; lista = 0
	ld (0e2aah),hl		;706d   ; lista
	ld a,001h		;7070   ; i = 1
	ld (0e21eh),a		;7072   ; i
	ld a,007h		;7075   ; ultimo = 7
	ld (0e2ach),a		;7077   ; ultimo
	ld a,001h		;707a   ; primero = 1
	ld (0e2aeh),a		;707c   ; primero
	call elige_de_lista		;707f   ; con el espacio pasa al siguiente y con RETURN se queda
	ld a,(0e21eh)		;7082   ; dificultad = i
	ld (0e29ch),a		;7085   ; dificultad
	ld hl,00000h		;7088   ; control_b = 0
	ld (0e2a8h),hl		;708b   ; control b
a_jugar:
	call empieza		;708e   ; con los dos controles en ordenador, pregunta si se quiere ver
	jp menu		;7091
elige_de_lista:		; Con el espacio pasa al siguiente y con RETURN se queda. Sirve para numeros y para nombres. Sale con el puesto en i
	ld hl,0b822h		;7094   ; [0xB822] = 1
	ex de,hl			;7097
	ld a,001h		;7098
	ld (de),a			;709a
	ld hl,0b823h		;709b   ; [0xB823] = 0
	ex de,hl			;709e
	ld a,000h		;709f
	ld (de),a			;70a1
	call escribe_elegido		;70a2
espera_eleccion:
	ld a,(0e2a2h)		;70a5   ; si no_repite_mando <> 0...
	or a			;70a8
	jp z,L_70C7		;70a9   ; si no, a 0x70C7
	ld hl,(0e2aah)		;70ac   ; solo en la lista de controles
	ex de,hl			;70af
	ld hl,0bd69h		;70b0   ; nombres controles
	xor a			;70b3
	sbc hl,de		;70b4
	jp nz,L_70C7		;70b6   ; si no, a 0x70C7
	ld a,(0e21eh)		;70b9   ; ese ya lo tiene el otro
	ld e,a			;70bc
	ld a,(0e2a6h)		;70bd   ; control a
	cp e			;70c0
	jp nz,L_70C7		;70c1   ; si no, a 0x70C7
	call siguiente_de_lista		;70c4   ; de uno en uno; en las listas largas (el tiempo de juego), de dos en dos hasta 10 y luego de diez en diez
L_70C7:
	ld a,040h		;70c7   ; el espacio
	call v_tecla_pulsada		;70c9
	or a			;70cc
	jp nz,L_70D6		;70cd   ; si no, a 0x70D6
	call pitido_de_eleccion		;70d0
	call siguiente_de_lista		;70d3   ; de uno en uno; en las listas largas (el tiempo de juego), de dos en dos hasta 10 y luego de diez en diez
L_70D6:
	ld a,03fh		;70d6   ; RETURN
	call v_tecla_pulsada		;70d8
	or a			;70db
	jp nz,L_70E2		;70dc   ; si no, a 0x70E2
	jp pitido_de_eleccion		;70df
L_70E2:
	jp espera_eleccion		;70e2
siguiente_de_lista:		; De uno en uno; en las listas largas (el tiempo de juego), de dos en dos hasta 10 y luego de diez en diez
	ld a,(0e21eh)		;70e5   ; i = i + 1
	ld c,001h		;70e8
	add a,c			;70ea
	ld (0e21eh),a		;70eb   ; i
	ld a,(0e2ach)		;70ee   ; si ultimo > 8...
	ld e,a			;70f1
	ld a,008h		;70f2
	cp e			;70f4
	jp nc,da_la_vuelta		;70f5   ; si no, a da_la_vuelta
	ld hl,(0e21eh)		;70f8   ; i = i + 1
	ld bc,00001h		;70fb
	add hl,bc			;70fe
	ld (0e21eh),hl		;70ff   ; i
	ld a,(0e21eh)		;7102   ; si i > 10...
	ld e,a			;7105
	ld a,00ah		;7106
	cp e			;7108
	jp nc,da_la_vuelta		;7109   ; si no, a da_la_vuelta
	ld hl,(0e21eh)		;710c   ; i = i + 8
	ld bc,00008h		;710f
	add hl,bc			;7112
	ld (0e21eh),hl		;7113   ; i
da_la_vuelta:
	ld a,(0e21eh)		;7116   ; si ultimo < i...
	ld e,a			;7119
	ld a,(0e2ach)		;711a   ; ultimo
	cp e			;711d
	jp nc,escribe_elegido		;711e   ; si no, a escribe_elegido
	ld a,(0e2aeh)		;7121   ; i = primero
	ld (0e21eh),a		;7124   ; i
escribe_elegido:
	ld hl,(0e2aah)		;7127   ; si lista = 0...
	ld a,h			;712a
	or l			;712b
	jp nz,escribe_su_nombre		;712c   ; si no, a escribe_su_nombre
	ld a,013h		;712f   ; posicion = columna 15, fila 19
	ld e,a			;7131
	ld a,00fh		;7132
	ld d,a			;7134
	ld (0b820h),de		;7135   ; posicion
	ld a,(0e21eh)		;7139   ; escribe_byte(a=i)
	call v_escribe_byte		;713c
	call v_escribe_texto		;713f   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_7142: 1 espacio, para borrar
;   0x7142..0x7144  (2 bytes)
DATA_texto_7142:
	defb 020h,000h	; 7142

; ======================================================================
; CODIGO 0x7144..0x71d1  (141 bytes)
; ======================================================================


	jp espera_soltar		;7144
escribe_su_nombre:
	ld a,013h		;7147   ; posicion = columna 10, fila 19
	ld e,a			;7149
	ld a,00ah		;714a
	ld d,a			;714c
	ld (0b820h),de		;714d   ; posicion
	ld a,(0e21eh)		;7151   ; p1 = i
	ld (0e204h),a		;7154   ; p1
	ld hl,(0e2aah)		;7157   ; p2 = lista
	ld (0e206h),hl		;715a   ; p2
	ld hl,0000bh		;715d   ; p3 = 11
	ld (0e208h),hl		;7160   ; p3
	call v_escribe_de_lista		;7163   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
espera_soltar:
	ld hl,0b81dh		;7166   ; si [tecla_n] <> 255...
	ld a,(hl)			;7169
	ld e,a			;716a
	ld a,0ffh		;716b
	cp e			;716d
	jp z,L_7174		;716e   ; si no, a 0x7174
	jp espera_soltar		;7171
L_7174:
	ret			;7174
redefinir:		; Las teclas de cada teclado, o todas, con la pausa y la velocidad
	call v_borra_pantalla		;7175   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,00000h		;7178   ; i = 0
	ld (0e21eh),hl		;717b   ; i
	ld hl,00007h		;717e   ; fin_i = 7 + 1
	inc hl			;7181
	ld (0e252h),hl		;7182   ; fin i
quita_banderas:		; Pone la pieza 19, vacia, en los ocho huecos de las banderas del recuadro
	ld hl,(0e21eh)		;7185   ; [i + i + i + i + 0x4719 + 157] = 19
	ld bc,(0e21eh)		;7188   ; i
	add hl,bc			;718c
	ld bc,(0e21eh)		;718d   ; i
	add hl,bc			;7191
	ld bc,(0e21eh)		;7192   ; i
	add hl,bc			;7196
	ld bc,04719h		;7197   ; pantalla portada
	add hl,bc			;719a
	ld bc,0009dh		;719b
	add hl,bc			;719e
	ex de,hl			;719f
	ld a,013h		;71a0
	ld (de),a			;71a2
	ld hl,(0e21eh)		;71a3   ; i = i + 1
	inc hl			;71a6
	ld (0e21eh),hl		;71a7   ; i
	ld de,(0e252h)		;71aa   ; si i >= fin_i...
	xor a			;71ae
	sbc hl,de		;71af
	jp c,quita_banderas		;71b1   ; si no, a quita_banderas
	ld hl,00002h		;71b4   ; cual_pantalla = 2
	ld (0e294h),hl		;71b7   ; cual pantalla
	call pinta_pantalla		;71ba   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;71bd   ; [0xB822] = 0
	ex de,hl			;71c0
	ld a,000h		;71c1
	ld (de),a			;71c3
	ld a,005h		;71c4   ; posicion = columna 11, fila 5
	ld e,a			;71c6
	ld a,00bh		;71c7
	ld d,a			;71c9
	ld (0b820h),de		;71ca   ; posicion
	call v_escribe_texto		;71ce   ; escribe "Redefinir"

; ----------------------------------------------------------------------
; DATOS texto_71d1: Texto: "Redefinir"
;   0x71d1..0x71db  (10 bytes)
DATA_texto_71d1:
	defb 052h,065h,064h,065h,066h,069h,06eh,069h,072h,000h	; 71d1  Redefinir.

; ======================================================================
; CODIGO 0x71db..0x71eb  (16 bytes)
; ======================================================================


	call v_baja_linea		;71db
	ld a,00ah		;71de   ; posicion = columna 6, fila 10
	ld e,a			;71e0
	ld a,006h		;71e1
	ld d,a			;71e3
	ld (0b820h),de		;71e4   ; posicion
	call v_escribe_texto		;71e8   ; escribe "1:Definir teclado 1"

; ----------------------------------------------------------------------
; DATOS texto_71eb: Texto: "1:Definir teclado 1"
;   0x71eb..0x71ff  (20 bytes)
DATA_texto_71eb:
	defb 031h,03ah,044h,065h,066h,069h,06eh,069h,072h,020h,074h,065h,063h,06ch,061h,064h,06fh,020h,031h,000h	; 71eb  1:Definir teclado 1.

; ======================================================================
; CODIGO 0x71ff..0x720c  (13 bytes)
; ======================================================================


	ld a,00ch		;71ff   ; posicion = columna 6, fila 12
	ld e,a			;7201
	ld a,006h		;7202
	ld d,a			;7204
	ld (0b820h),de		;7205   ; posicion
	call v_escribe_texto		;7209   ; escribe "2:Definir teclado 2"

; ----------------------------------------------------------------------
; DATOS texto_720c: Texto: "2:Definir teclado 2"
;   0x720c..0x7220  (20 bytes)
DATA_texto_720c:
	defb 032h,03ah,044h,065h,066h,069h,06eh,069h,072h,020h,074h,065h,063h,06ch,061h,064h,06fh,020h,032h,000h	; 720c  2:Definir teclado 2.

; ======================================================================
; CODIGO 0x7220..0x7230  (16 bytes)
; ======================================================================


	call v_baja_linea		;7220
	ld a,00eh		;7223   ; posicion = columna 6, fila 14
	ld e,a			;7225
	ld a,006h		;7226
	ld d,a			;7228
	ld (0b820h),de		;7229   ; posicion
	call v_escribe_texto		;722d   ; escribe "0:Todas las teclas"

; ----------------------------------------------------------------------
; DATOS texto_7230: Texto: "0:Todas las teclas"
;   0x7230..0x7243  (19 bytes)
DATA_texto_7230:
	defb 030h,03ah,054h,06fh,064h,061h,073h,020h,06ch,061h,073h,020h,074h,065h,063h,06ch,061h,073h,000h	; 7230  0:Todas las teclas.

; ======================================================================
; CODIGO 0x7243..0x7338  (245 bytes)
; ======================================================================


	call v_baja_linea		;7243
cual_redefine:
	ld a,001h		;7246   ; si tecla(1) = 0...
	call v_tecla_pulsada		;7248
	or a			;724b
	jp nz,L_7263		;724c   ; si no, a 0x7263
	ld hl,0b826h		;724f   ; las cinco primeras
	ld (0e2b0h),hl		;7252   ; teclas nuevas
	ld hl,00005h		;7255   ; i = 5
	ld (0e21eh),hl		;7258   ; i
	ld a,001h		;725b   ; k = 1
	ld (0e22ah),a		;725d   ; k
	jp pide_teclas		;7260
L_7263:
	ld a,002h		;7263   ; si tecla(2) = 0...
	call v_tecla_pulsada		;7265
	or a			;7268
	jp nz,L_7284		;7269   ; si no, a 0x7284
	ld hl,0b826h		;726c   ; las cinco segundas
	ld bc,00005h		;726f
	add hl,bc			;7272
	ld (0e2b0h),hl		;7273   ; teclas nuevas
	ld hl,00005h		;7276   ; i = 5
	ld (0e21eh),hl		;7279   ; i
	ld a,002h		;727c   ; k = 2
	ld (0e22ah),a		;727e   ; k
	jp pide_teclas		;7281
L_7284:
	ld a,000h		;7284   ; si tecla(0) = 0...
	call v_tecla_pulsada		;7286
	or a			;7289
	jp nz,L_72BA		;728a   ; si no, a 0x72BA
	ld hl,0b824h		;728d   ; pausa y velocidad, a cero
	ex de,hl			;7290
	ld hl,00000h		;7291
	call v_guarda_palabra		;7294
	ld hl,0b826h		;7297   ; las diez, y luego estas dos
	ld (0e2b0h),hl		;729a   ; teclas nuevas
	ld hl,0000ah		;729d   ; i = 10
	ld (0e21eh),hl		;72a0   ; i
	ld a,001h		;72a3   ; k = 1
	ld (0e22ah),a		;72a5   ; k
	call pide_teclas		;72a8   ; teclas_nuevas dice donde van; i, cuantas son
	ld hl,0b824h		;72ab   ; teclas_nuevas = 0xB824
	ld (0e2b0h),hl		;72ae   ; teclas nuevas
	ld hl,00002h		;72b1   ; i = 2
	ld (0e21eh),hl		;72b4   ; i
	jp pide_teclas		;72b7
L_72BA:
	jp cual_redefine		;72ba
pide_teclas:		; teclas_nuevas dice donde van; i, cuantas son
	ld hl,(0e2b0h)		;72bd   ; borra_memoria(hl=teclas_nuevas, bc=i)
	ld bc,(0e21eh)		;72c0   ; i
	call v_borra_memoria		;72c4
	ld hl,0b822h		;72c7   ; [0xB822] = 1
	ex de,hl			;72ca
	ld a,001h		;72cb
	ld (de),a			;72cd
	ld hl,00000h		;72ce   ; ficha_i = 0
	ld (0e21ch),hl		;72d1   ; ficha i
	ld hl,(0e21eh)		;72d4   ; fin_teclas = i - 1 + 1
	ld bc,00001h		;72d7
	xor a			;72da
	sbc hl,bc		;72db
	inc hl			;72dd
	ld (0e250h),hl		;72de   ; fin teclas
pide_una_tecla:
	ld a,013h		;72e1   ; posicion = columna 10, fila 19
	ld e,a			;72e3
	ld a,00ah		;72e4
	ld d,a			;72e6
	ld (0b820h),de		;72e7   ; posicion
	ld a,(0e21ch)		;72eb   ; p1 = ficha_i
	ld (0e204h),a		;72ee   ; p1
	ld a,(0e204h)		;72f1   ; si p1 > 4...
	ld e,a			;72f4
	ld a,004h		;72f5
	cp e			;72f7
	jp nc,es_de_las_dos_ultimas		;72f8   ; si no, a es_de_las_dos_ultimas
	ld a,(0e204h)		;72fb   ; p1 = p1 - 5
	ld c,005h		;72fe
	sub c			;7300
	ld (0e204h),a		;7301   ; p1
	ld a,002h		;7304   ; k = 2
	ld (0e22ah),a		;7306   ; k
es_de_las_dos_ultimas:
	ld hl,(0e2b0h)		;7309   ; si 0xB824 = teclas_nuevas...
	ex de,hl			;730c
	ld hl,0b824h		;730d   ; teclas partido
	xor a			;7310
	sbc hl,de		;7311
	jp nz,dice_cual_pide		;7313   ; si no, a dice_cual_pide
	ld a,(0e204h)		;7316   ; p1 = p1 + 5
	ld c,005h		;7319
	add a,c			;731b
	ld (0e204h),a		;731c   ; p1
dice_cual_pide:
	ld hl,0b823h		;731f   ; [0xB823] = 0
	ex de,hl			;7322
	ld a,000h		;7323
	ld (de),a			;7325
	ld hl,0bd23h		;7326   ; p2 = 0xBD23
	ld (0e206h),hl		;7329   ; p2
	ld hl,0000ah		;732c   ; p3 = 10
	ld (0e208h),hl		;732f   ; p3
	call v_escribe_de_lista		;7332   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	call v_escribe_texto		;7335   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_7338: 1 espacio, para borrar
;   0x7338..0x733a  (2 bytes)
DATA_texto_7338:
	defb 020h,000h	; 7338

; ======================================================================
; CODIGO 0x733a..0x740c  (210 bytes)
; ======================================================================


	ld hl,(0e2b0h)		;733a   ; si 0xB824 < teclas_nuevas...
	ex de,hl			;733d
	ld hl,0b824h		;733e   ; teclas partido
	xor a			;7341
	sbc hl,de		;7342
	jp nc,suelta_antes		;7344   ; si no, a suelta_antes
	ld a,013h		;7347   ; posicion = columna 20, fila 19
	ld e,a			;7349
	ld a,014h		;734a
	ld d,a			;734c
	ld (0b820h),de		;734d   ; posicion
	ld a,(0e22ah)		;7351   ; escribe_byte(a=k)
	call v_escribe_byte		;7354
suelta_antes:
	ld hl,0b81dh		;7357   ; si [tecla_n] <> 255...
	ld a,(hl)			;735a
	ld e,a			;735b
	ld a,0ffh		;735c
	cp e			;735e
	jp z,tecla_pedida		;735f   ; si no, a tecla_pedida
	jp suelta_antes		;7362
tecla_pedida:
	ld hl,0b81dh		;7365   ; p2 = [tecla_n]
	ld a,(hl)			;7368
	ld (0e206h),a		;7369   ; p2
	ld a,(0e206h)		;736c   ; si p2 = 255...
	ld e,a			;736f
	ld a,0ffh		;7370
	cp e			;7372
	jp nz,L_7379		;7373   ; si no, a 0x7379
	jp tecla_pedida		;7376
L_7379:
	ld hl,0b826h		;7379   ; mira si ya esta puesta en algun sitio
	ld bc,00002h		;737c
	xor a			;737f
	sbc hl,bc		;7380
	ld (0e218h),hl		;7382   ; j
	ld hl,0b826h		;7385   ; fin_j = 0xB826 + 19 + 1
	ld bc,00013h		;7388
	add hl,bc			;738b
	inc hl			;738c
	ld (0e24ch),hl		;738d   ; fin j
busca_repetida:
	ld a,(0e206h)		;7390   ; si [j] = p2...
	ld e,a			;7393
	ld hl,(0e218h)		;7394   ; j
	ld a,(hl)			;7397
	cp e			;7398
	jp nz,siguiente_repetida		;7399   ; si no, a siguiente_repetida
	ld hl,00002h		;739c   ; p1 = 2
	ld (0e204h),hl		;739f   ; p1
	ld hl,04649h		;73a2   ; p2 = 0x4649
	ld (0e206h),hl		;73a5   ; p2
	call v_efecto		;73a8   ; p1 = lo que dura cada paso, p2 = los datos
	jp tecla_pedida		;73ab
siguiente_repetida:
	ld hl,(0e218h)		;73ae   ; j = j + 1
	inc hl			;73b1
	ld (0e218h),hl		;73b2   ; j
	ld de,(0e24ch)		;73b5   ; si j >= fin_j...
	xor a			;73b9
	sbc hl,de		;73ba
	jp c,busca_repetida		;73bc   ; si no, a busca_repetida
	ld hl,(0e2b0h)		;73bf   ; [teclas_nuevas + ficha_i] = p2
	ld bc,(0e21ch)		;73c2   ; ficha i
	add hl,bc			;73c6
	ex de,hl			;73c7
	ld a,(0e206h)		;73c8   ; p2
	ld (de),a			;73cb
	call pitido_de_eleccion		;73cc
	ld a,014h		;73cf   ; espera(a=20)
	call v_espera		;73d1
	ld hl,(0e21ch)		;73d4   ; ficha_i = ficha_i + 1
	inc hl			;73d7
	ld (0e21ch),hl		;73d8   ; ficha i
	ld de,(0e250h)		;73db   ; si ficha_i >= fin_teclas...
	xor a			;73df
	sbc hl,de		;73e0
	jp c,pide_una_tecla		;73e2   ; si no, a pide_una_tecla
	ret			;73e5
campeonato:
	call pitido_de_eleccion		;73e6
	call v_borra_pantalla		;73e9   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call v_nada_1		;73ec
	ld hl,00002h		;73ef   ; cual_pantalla = 2
	ld (0e294h),hl		;73f2   ; cual pantalla
	call pinta_pantalla		;73f5   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;73f8   ; [0xB822] = 0
	ex de,hl			;73fb
	ld a,000h		;73fc
	ld (de),a			;73fe
	ld a,005h		;73ff   ; posicion = columna 6, fila 5
	ld e,a			;7401
	ld a,006h		;7402
	ld d,a			;7404
	ld (0b820h),de		;7405   ; posicion
	call v_escribe_texto		;7409   ; escribe "Numero de jugadores"

; ----------------------------------------------------------------------
; DATOS texto_740c: Texto: "Numero de jugadores"
;   0x740c..0x7420  (20 bytes)
DATA_texto_740c:
	defb 04eh,075h,06dh,065h,072h,06fh,020h,064h,065h,020h,06ah,075h,067h,061h,064h,06fh,072h,065h,073h,000h	; 740c  Numero de jugadores.

; ======================================================================
; CODIGO 0x7420..0x749c  (124 bytes)
; ======================================================================


	ld hl,00000h		;7420   ; lista = 0
	ld (0e2aah),hl		;7423   ; lista
	ld a,001h		;7426   ; i = 1
	ld (0e21eh),a		;7428   ; i
	ld a,008h		;742b   ; ultimo = 8
	ld (0e2ach),a		;742d   ; ultimo
	ld a,001h		;7430   ; primero = 1
	ld (0e2aeh),a		;7432   ; primero
	call elige_de_lista		;7435   ; cuantos juegan, hasta ocho
	ld a,(0e21eh)		;7438   ; jugadores = i
	ld (0e2b2h),a		;743b   ; jugadores
	ld hl,0bdabh		;743e   ; su_nombre = 0xBDAB + 10
	ld bc,0000ah		;7441
	add hl,bc			;7444
	ld (0e2b4h),hl		;7445   ; su nombre
	ld a,001h		;7448   ; num = 1
	ld (0e216h),a		;744a   ; num
	ld a,(0e2b2h)		;744d   ; fin_num = jugadores
	ld (0e24ah),a		;7450   ; fin num
pide_jugador:
	call v_borra_pantalla		;7453   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,(0e2b4h)		;7456   ; i = su_nombre
	ld (0e21eh),hl		;7459   ; i
	ld hl,(0e2b4h)		;745c   ; fin_i = su_nombre + 9 + 1
	ld bc,00009h		;745f
	add hl,bc			;7462
	inc hl			;7463
	ld (0e252h),hl		;7464   ; fin i
borra_nombre:
	ld hl,(0e21eh)		;7467   ; [i] = 32
	ex de,hl			;746a
	ld a,020h		;746b
	ld (de),a			;746d
	ld hl,(0e21eh)		;746e   ; i = i + 1
	inc hl			;7471
	ld (0e21eh),hl		;7472   ; i
	ld de,(0e252h)		;7475   ; si i >= fin_i...
	xor a			;7479
	sbc hl,de		;747a
	jp c,borra_nombre		;747c   ; si no, a borra_nombre
	ld hl,00002h		;747f   ; cual_pantalla = 2
	ld (0e294h),hl		;7482   ; cual pantalla
	call pinta_pantalla		;7485   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;7488   ; [0xB822] = 0
	ex de,hl			;748b
	ld a,000h		;748c
	ld (de),a			;748e
	ld a,005h		;748f   ; posicion = columna 7, fila 5
	ld e,a			;7491
	ld a,007h		;7492
	ld d,a			;7494
	ld (0b820h),de		;7495   ; posicion
	call v_escribe_texto		;7499   ; escribe "Nombre jugador "

; ----------------------------------------------------------------------
; DATOS texto_749c: Texto: "Nombre jugador "
;   0x749c..0x74ac  (16 bytes)
DATA_texto_749c:
	defb 04eh,06fh,06dh,062h,072h,065h,020h,06ah,075h,067h,061h,064h,06fh,072h,020h,000h	; 749c  Nombre jugador .

; ======================================================================
; CODIGO 0x74ac..0x74b5  (9 bytes)
; ======================================================================


	ld a,(0e216h)		;74ac   ; escribe_byte(a=num)
	call v_escribe_byte		;74af
	call v_escribe_texto		;74b2   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_74b5: 1 espacio, para borrar
;   0x74b5..0x74b7  (2 bytes)
DATA_texto_74b5:
	defb 020h,000h	; 74b5

; ======================================================================
; CODIGO 0x74b7..0x754d  (150 bytes)
; ======================================================================


	ld hl,0b822h		;74b7   ; [0xB822] = 1
	ex de,hl			;74ba
	ld a,001h		;74bb
	ld (de),a			;74bd
	ld a,013h		;74be   ; posicion = columna 10, fila 19
	ld e,a			;74c0
	ld a,00ah		;74c1
	ld d,a			;74c3
	ld (0b820h),de		;74c4   ; posicion
	ld a,00ah		;74c8   ; p1 = 10
	ld (0e204h),a		;74ca   ; p1
	ld hl,(0e2b4h)		;74cd   ; p2 = su_nombre
	ld (0e206h),hl		;74d0   ; p2
	call v_lee_texto		;74d3   ; p1 letras como mucho, en p2: RETURN acaba y la de borrar vuelve atras
	call elige_pais		;74d6   ; el espacio pasa de bandera y RETURN la coge
	call v_nada_2		;74d9
	call pide_control		;74dc
	call v_nada_2		;74df
	call v_borra_pantalla		;74e2   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,00001h		;74e5   ; i = 1
	ld (0e21eh),hl		;74e8   ; i
	ld hl,00007h		;74eb   ; fin_i = 7 + 1
	inc hl			;74ee
	ld (0e252h),hl		;74ef   ; fin i
una_sola_bandera:
	ld hl,(0e21eh)		;74f2   ; [i + i + i + i + 0x4719 + 157] = 19
	ld bc,(0e21eh)		;74f5   ; i
	add hl,bc			;74f9
	ld bc,(0e21eh)		;74fa   ; i
	add hl,bc			;74fe
	ld bc,(0e21eh)		;74ff   ; i
	add hl,bc			;7503
	ld bc,04719h		;7504   ; pantalla portada
	add hl,bc			;7507
	ld bc,0009dh		;7508
	add hl,bc			;750b
	ex de,hl			;750c
	ld a,013h		;750d
	ld (de),a			;750f
	ld hl,(0e21eh)		;7510   ; i = i + 1
	inc hl			;7513
	ld (0e21eh),hl		;7514   ; i
	ld de,(0e252h)		;7517   ; si i >= fin_i...
	xor a			;751b
	sbc hl,de		;751c
	jp c,una_sola_bandera		;751e   ; si no, a una_sola_bandera
	ld hl,04719h		;7521   ; [0x4719 + 157] = pais + 39
	ld bc,0009dh		;7524
	add hl,bc			;7527
	ex de,hl			;7528
	ld a,(0e2a4h)		;7529   ; pais
	ld c,027h		;752c
	add a,c			;752e
	ld (de),a			;752f
	ld hl,00002h		;7530   ; cual_pantalla = 2
	ld (0e294h),hl		;7533   ; cual pantalla
	call pinta_pantalla		;7536   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;7539   ; [0xB822] = 0
	ex de,hl			;753c
	ld a,000h		;753d
	ld (de),a			;753f
	ld a,005h		;7540   ; posicion = columna 7, fila 5
	ld e,a			;7542
	ld a,007h		;7543
	ld d,a			;7545
	ld (0b820h),de		;7546   ; posicion
	call v_escribe_texto		;754a   ; escribe " Datos jugador "

; ----------------------------------------------------------------------
; DATOS texto_754d: Texto: " Datos jugador "
;   0x754d..0x755d  (16 bytes)
DATA_texto_754d:
	defb 020h,044h,061h,074h,06fh,073h,020h,06ah,075h,067h,061h,064h,06fh,072h,020h,000h	; 754d   Datos jugador .

; ======================================================================
; CODIGO 0x755d..0x7566  (9 bytes)
; ======================================================================


	ld a,(0e216h)		;755d   ; escribe_byte(a=num)
	call v_escribe_byte		;7560
	call v_escribe_texto		;7563   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_7566: 1 espacio, para borrar
;   0x7566..0x7568  (2 bytes)
DATA_texto_7566:
	defb 020h,000h	; 7566

; ======================================================================
; CODIGO 0x7568..0x75f0  (136 bytes)
; ======================================================================


	call repone_banderas		;7568   ; los ocho huecos, con las ocho banderas
	ld hl,0b822h		;756b   ; [0xB822] = 1
	ex de,hl			;756e
	ld a,001h		;756f
	ld (de),a			;7571
	ld a,00ah		;7572   ; posicion = columna 14, fila 10
	ld e,a			;7574
	ld a,00eh		;7575
	ld d,a			;7577
	ld (0b820h),de		;7578   ; posicion
	ld a,(0e2a4h)		;757c   ; p1 = pais
	ld (0e204h),a		;757f   ; p1
	ld hl,0bc6bh		;7582   ; p2 = 0xBC6B
	ld (0e206h),hl		;7585   ; p2
	ld hl,0000ah		;7588   ; p3 = 10
	ld (0e208h),hl		;758b   ; p3
	call v_escribe_de_lista		;758e   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,0b822h		;7591   ; [0xB822] = 0
	ex de,hl			;7594
	ld a,000h		;7595
	ld (de),a			;7597
	ld a,00dh		;7598   ; posicion = columna 8, fila 13
	ld e,a			;759a
	ld a,008h		;759b
	ld d,a			;759d
	ld (0b820h),de		;759e   ; posicion
	ld a,(0e216h)		;75a2   ; p1 = num
	ld (0e204h),a		;75a5   ; p1
	ld hl,0bdabh		;75a8   ; p2 = 0xBDAB
	ld (0e206h),hl		;75ab   ; p2
	call v_escribe_de_lista		;75ae   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,00fh		;75b1   ; posicion = columna 13, fila 15
	ld e,a			;75b3
	ld a,00dh		;75b4
	ld d,a			;75b6
	ld (0b820h),de		;75b7   ; posicion
	ld hl,0b96bh		;75bb   ; p1 = [0xB96B + num - 1]
	ld bc,(0e216h)		;75be   ; num
	add hl,bc			;75c2
	ld bc,00001h		;75c3
	xor a			;75c6
	sbc hl,bc		;75c7
	ld a,(hl)			;75c9
	ld (0e204h),a		;75ca   ; p1
	ld hl,(0e2aah)		;75cd   ; p2 = lista
	ld (0e206h),hl		;75d0   ; p2
	ld hl,0000bh		;75d3   ; p3 = 11
	ld (0e208h),hl		;75d6   ; p3
	call v_escribe_de_lista		;75d9   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,0b822h		;75dc   ; [0xB822] = 1
	ex de,hl			;75df
	ld a,001h		;75e0
	ld (de),a			;75e2
	ld a,013h		;75e3   ; posicion = columna 8, fila 19
	ld e,a			;75e5
	ld a,008h		;75e6
	ld d,a			;75e8
	ld (0b820h),de		;75e9   ; posicion
	call v_escribe_texto		;75ed   ; escribe "Correcto ?  s/n "

; ----------------------------------------------------------------------
; DATOS texto_75f0: Texto: "Correcto ?  s/n "
;   0x75f0..0x7601  (17 bytes)
DATA_texto_75f0:
	defb 043h,06fh,072h,072h,065h,063h,074h,06fh,020h,03fh,020h,020h,073h,02fh,06eh,020h,000h	; 75f0  Correcto ?  s/n .

; ======================================================================
; CODIGO 0x7601..0x7721  (288 bytes)
; ======================================================================


	call v_nada_2		;7601
pregunta_correcto:
	ld a,023h		;7604   ; si tecla(35) = 0...
	call v_tecla_pulsada		;7606
	or a			;7609
	jp nz,L_761F		;760a   ; si no, a 0x761F
	call pitido_de_eleccion		;760d   ; la N: suelta el pais y otra vez
	ld hl,0b973h		;7610   ; [0xB973 + pais] = 0
	ld bc,(0e2a4h)		;7613   ; pais
	add hl,bc			;7617
	ex de,hl			;7618
	ld a,000h		;7619
	ld (de),a			;761b
	jp pide_jugador		;761c
L_761F:
	ld a,028h		;761f   ; la S
	call v_tecla_pulsada		;7621
	or a			;7624
	jp nz,L_762B		;7625   ; si no, a 0x762B
	jp jugador_correcto		;7628
L_762B:
	ld a,02eh		;762b   ; y tambien la Y
	call v_tecla_pulsada		;762d
	or a			;7630
	jp nz,sigue_preguntando		;7631   ; si no, a sigue_preguntando
	jp jugador_correcto		;7634
sigue_preguntando:
	jp pregunta_correcto		;7637
jugador_correcto:
	call pitido_de_eleccion		;763a
	ld hl,(0e2b4h)		;763d   ; su_nombre = su_nombre + 10
	ld bc,0000ah		;7640
	add hl,bc			;7643
	ld (0e2b4h),hl		;7644   ; su nombre
	ld hl,0e216h		;7647   ; num = num + 1
	inc (hl)			;764a
	ld a,(0e24ah)		;764b   ; si fin_num < num...
	cp (hl)			;764e
	jp nc,pide_jugador		;764f   ; si no, a pide_jugador
	call v_nada_2		;7652
	jp jornada_siguiente		;7655
recuadro_con_dos_banderas:
	ld hl,00001h		;7658   ; i = 1
	ld (0e21eh),hl		;765b   ; i
	ld hl,00007h		;765e   ; fin_i = 7 + 1
	inc hl			;7661
	ld (0e252h),hl		;7662   ; fin i
quita_las_ocho:
	ld hl,(0e21eh)		;7665   ; [i + i + i + i + 0x4719 + 157] = 19
	ld bc,(0e21eh)		;7668   ; i
	add hl,bc			;766c
	ld bc,(0e21eh)		;766d   ; i
	add hl,bc			;7671
	ld bc,(0e21eh)		;7672   ; i
	add hl,bc			;7676
	ld bc,04719h		;7677   ; pantalla portada
	add hl,bc			;767a
	ld bc,0009dh		;767b
	add hl,bc			;767e
	ex de,hl			;767f
	ld a,013h		;7680
	ld (de),a			;7682
	ld hl,(0e21eh)		;7683   ; i = i + 1
	inc hl			;7686
	ld (0e21eh),hl		;7687   ; i
	ld de,(0e252h)		;768a   ; si i >= fin_i...
	xor a			;768e
	sbc hl,de		;768f
	jp c,quita_las_ocho		;7691   ; si no, a quita_las_ocho
	ld hl,04719h		;7694   ; [0x4719 + 157] = equipo_a + 39
	ld bc,0009dh		;7697
	add hl,bc			;769a
	ex de,hl			;769b
	ld a,(0e29eh)		;769c   ; equipo a
	ld c,027h		;769f
	add a,c			;76a1
	ld (de),a			;76a2
	ld hl,04719h		;76a3   ; [0x4719 + 173] = equipo_b + 39
	ld bc,000adh		;76a6
	add hl,bc			;76a9
	ex de,hl			;76aa
	ld a,(0e2a0h)		;76ab   ; equipo b
	ld c,027h		;76ae
	add a,c			;76b0
	ld (de),a			;76b1
	ld hl,00002h		;76b2   ; cual_pantalla = 2
	ld (0e294h),hl		;76b5   ; cual pantalla
	call pinta_pantalla		;76b8   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;76bb   ; [0xB822] = 0
	ex de,hl			;76be
	ld a,000h		;76bf
	ld (de),a			;76c1
	ret			;76c2
repone_banderas:		; Los ocho huecos, con las ocho banderas
	ld hl,00000h		;76c3   ; i = 0
	ld (0e21eh),hl		;76c6   ; i
	ld hl,00007h		;76c9   ; fin_i = 7 + 1
	inc hl			;76cc
	ld (0e252h),hl		;76cd   ; fin i
repone_una:
	ld hl,(0e21eh)		;76d0   ; [i + i + i + i + 0x4719 + 157] = i + 39
	ld bc,(0e21eh)		;76d3   ; i
	add hl,bc			;76d7
	ld bc,(0e21eh)		;76d8   ; i
	add hl,bc			;76dc
	ld bc,(0e21eh)		;76dd   ; i
	add hl,bc			;76e1
	ld bc,04719h		;76e2   ; pantalla portada
	add hl,bc			;76e5
	ld bc,0009dh		;76e6
	add hl,bc			;76e9
	ex de,hl			;76ea
	ld a,(0e21eh)		;76eb   ; i
	ld c,027h		;76ee
	add a,c			;76f0
	ld (de),a			;76f1
	ld hl,(0e21eh)		;76f2   ; i = i + 1
	inc hl			;76f5
	ld (0e21eh),hl		;76f6   ; i
	ld de,(0e252h)		;76f9   ; si i >= fin_i...
	xor a			;76fd
	sbc hl,de		;76fe
	jp c,repone_una		;7700   ; si no, a repone_una
	ret			;7703
pide_control:
	ld hl,00002h		;7704   ; cual_pantalla = 2
	ld (0e294h),hl		;7707   ; cual pantalla
	call pinta_pantalla		;770a   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;770d   ; [0xB822] = 0
	ex de,hl			;7710
	ld a,000h		;7711
	ld (de),a			;7713
	ld a,005h		;7714   ; posicion = columna 7, fila 5
	ld e,a			;7716
	ld a,007h		;7717
	ld d,a			;7719
	ld (0b820h),de		;771a   ; posicion
	call v_escribe_texto		;771e   ; escribe "Control jugador "

; ----------------------------------------------------------------------
; DATOS texto_7721: Texto: "Control jugador "
;   0x7721..0x7732  (17 bytes)
DATA_texto_7721:
	defb 043h,06fh,06eh,074h,072h,06fh,06ch,020h,06ah,075h,067h,061h,064h,06fh,072h,020h,000h	; 7721  Control jugador .

; ======================================================================
; CODIGO 0x7732..0x796d  (571 bytes)
; ======================================================================


	ld a,(0e216h)		;7732   ; escribe_byte(a=num)
	call v_escribe_byte		;7735
	ld hl,0bd69h		;7738   ; lista = 0xBD69
	ld (0e2aah),hl		;773b   ; lista
	ld a,001h		;773e   ; i = 1
	ld (0e21eh),a		;7740   ; i
	ld a,001h		;7743   ; primero = 1
	ld (0e2aeh),a		;7745   ; primero
	ld a,004h		;7748   ; ultimo = 4
	ld (0e2ach),a		;774a   ; ultimo
	ld a,003h		;774d   ; una comparacion entre dos numeros fijos: 3 no es 2, asi que el tope se queda en 4. Con la condicion al reves habria un control mas
	ld e,a			;774f
	ld a,002h		;7750
	cp e			;7752
	jp nz,L_775B		;7753   ; si no, a 0x775B
	ld a,005h		;7756   ; ultimo = 5
	ld (0e2ach),a		;7758   ; ultimo
L_775B:
	call elige_de_lista		;775b   ; con el espacio pasa al siguiente y con RETURN se queda
	ld hl,0b96bh		;775e   ; [0xB96B + num - 1] = i
	ld bc,(0e216h)		;7761   ; num
	add hl,bc			;7765
	ld bc,00001h		;7766
	xor a			;7769
	sbc hl,bc		;776a
	ex de,hl			;776c
	ld a,(0e21eh)		;776d   ; i
	ld (de),a			;7770
	ret			;7771
jornada_siguiente:
	ld a,(0e2b6h)		;7772   ; si jornada <= 2...
	ld e,a			;7775
	ld a,002h		;7776
	cp e			;7778
	jp c,semifinales		;7779   ; si no, a semifinales
	ld a,000h		;777c   ; partido_jornada = 0
	ld (0e2b8h),a		;777e   ; partido jornada
partidos_de_la_jornada:		; Los cuatro. Puntos: 2 por ganar y 1 por empatar
	ld a,(0e2b8h)		;7781   ; si partido_jornada <= 3...
	ld e,a			;7784
	ld a,003h		;7785
	cp e			;7787
	jp c,ensenia_resultados		;7788   ; si no, a ensenia_resultados
	ld a,(0e2b6h)		;778b   ; dificultad = jornada + 1
	ld c,001h		;778e
	add a,c			;7790
	ld (0e29ch),a		;7791   ; dificultad
	ld hl,(0e2bah)		;7794   ; 0xB993: que equipos juegan
	ld bc,(0e2bah)		;7797   ; partido total
	add hl,bc			;779b
	ld bc,0b993h		;779c   ; calendario
	add hl,bc			;779f
	ld a,(hl)			;77a0
	ld (0e29eh),a		;77a1   ; equipo a
	ld hl,(0e2bah)		;77a4   ; equipo_b = [partido_total + partido_total + 0xB993 + 1]
	ld bc,(0e2bah)		;77a7   ; partido total
	add hl,bc			;77ab
	ld bc,0b993h		;77ac   ; calendario
	add hl,bc			;77af
	ld bc,00001h		;77b0
	add hl,bc			;77b3
	ld a,(hl)			;77b4
	ld (0e2a0h),a		;77b5   ; equipo b
	call juega_o_sortea		;77b8   ; si alguno de los dos lo lleva un jugador, se juega; si no, se sortea el resultado
	ld hl,0b97bh		;77bb   ; p1 = 0xB97B + equipo_a
	ld bc,(0e29eh)		;77be   ; equipo a
	add hl,bc			;77c2
	ld (0e204h),hl		;77c3   ; p1
	ld hl,0b97bh		;77c6   ; p2 = 0xB97B + equipo_b
	ld bc,(0e2a0h)		;77c9   ; equipo b
	add hl,bc			;77cd
	ld (0e206h),hl		;77ce   ; p2
	ld hl,(0e204h)		;77d1   ; [p1 + 8] = [p1 + 8] + goles_a - goles_b
	ld bc,00008h		;77d4
	add hl,bc			;77d7
	ex de,hl			;77d8
	ld hl,(0e204h)		;77d9   ; p1
	ld bc,00008h		;77dc
	add hl,bc			;77df
	ld a,(hl)			;77e0
	ld hl,0e2bch		;77e1   ; goles a
	ld c,(hl)			;77e4
	add a,c			;77e5
	ld hl,0e2beh		;77e6   ; goles b
	ld c,(hl)			;77e9
	sub c			;77ea
	ld (de),a			;77eb
	ld hl,(0e206h)		;77ec   ; [p2 + 8] = [p2 + 8] + goles_b - goles_a
	ld bc,00008h		;77ef
	add hl,bc			;77f2
	ex de,hl			;77f3
	ld hl,(0e206h)		;77f4   ; p2
	ld bc,00008h		;77f7
	add hl,bc			;77fa
	ld a,(hl)			;77fb
	ld hl,0e2beh		;77fc   ; goles b
	ld c,(hl)			;77ff
	add a,c			;7800
	ld hl,0e2bch		;7801   ; goles a
	ld c,(hl)			;7804
	sub c			;7805
	ld (de),a			;7806
	ld a,(0e2bch)		;7807   ; si goles_b < goles_a...
	ld e,a			;780a
	ld a,(0e2beh)		;780b   ; goles b
	cp e			;780e
	jp nc,empate		;780f   ; si no, a empate
	ld hl,(0e204h)		;7812   ; [p1] = [p1] + 2
	ex de,hl			;7815
	ld hl,(0e204h)		;7816   ; p1
	ld a,(hl)			;7819
	ld c,002h		;781a
	add a,c			;781c
	ld (de),a			;781d
	jp apunta_resultado		;781e
empate:
	ld a,(0e2bch)		;7821   ; si goles_b = goles_a...
	ld e,a			;7824
	ld a,(0e2beh)		;7825   ; goles b
	cp e			;7828
	jp nz,gana_el_segundo		;7829   ; si no, a gana_el_segundo
	ld hl,(0e204h)		;782c   ; [p1] = [p1] + 1
	ex de,hl			;782f
	ld hl,(0e204h)		;7830   ; p1
	ld a,(hl)			;7833
	ld c,001h		;7834
	add a,c			;7836
	ld (de),a			;7837
	ld hl,(0e206h)		;7838   ; [p2] = [p2] + 1
	ex de,hl			;783b
	ld hl,(0e206h)		;783c   ; p2
	ld a,(hl)			;783f
	ld c,001h		;7840
	add a,c			;7842
	ld (de),a			;7843
	jp apunta_resultado		;7844
gana_el_segundo:
	ld hl,(0e206h)		;7847   ; [p2] = [p2] + 2
	ex de,hl			;784a
	ld hl,(0e206h)		;784b   ; p2
	ld a,(hl)			;784e
	ld c,002h		;784f
	add a,c			;7851
	ld (de),a			;7852
apunta_resultado:
	ld hl,(0e2b8h)		;7853   ; [partido_jornada + partido_jornada + 0xB9AB] = goles_a
	ld bc,(0e2b8h)		;7856   ; partido jornada
	add hl,bc			;785a
	ld bc,0b9abh		;785b   ; goles jornada
	add hl,bc			;785e
	ex de,hl			;785f
	ld a,(0e2bch)		;7860   ; goles a
	ld (de),a			;7863
	ld hl,(0e2b8h)		;7864   ; [partido_jornada + partido_jornada + 0xB9AB + 1] = goles_b
	ld bc,(0e2b8h)		;7867   ; partido jornada
	add hl,bc			;786b
	ld bc,0b9abh		;786c   ; goles jornada
	add hl,bc			;786f
	ld bc,00001h		;7870
	add hl,bc			;7873
	ex de,hl			;7874
	ld a,(0e2beh)		;7875   ; goles b
	ld (de),a			;7878
	ld a,(0e2bah)		;7879   ; partido_total = partido_total + 1
	ld c,001h		;787c
	add a,c			;787e
	ld (0e2bah),a		;787f   ; partido total
	ld a,(0e2b8h)		;7882   ; partido_jornada = partido_jornada + 1
	ld c,001h		;7885
	add a,c			;7887
	ld (0e2b8h),a		;7888   ; partido jornada
	jp partidos_de_la_jornada		;788b
ensenia_resultados:
	call v_borra_pantalla		;788e   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,(0e2b6h)		;7891   ; p4 = jornada * 8 + 0xB993
	ld bc,00008h		;7894
	call v_multiplica		;7897
	ld bc,0b993h		;789a   ; calendario
	add hl,bc			;789d
	ld (0e20ah),hl		;789e   ; p4
	ld hl,00000h		;78a1   ; i = 0
	ld (0e21eh),hl		;78a4   ; i
	ld hl,00007h		;78a7   ; fin_i = 7 + 1
	inc hl			;78aa
	ld (0e252h),hl		;78ab   ; fin i
bandera_del_partido:
	ld hl,0b9b3h		;78ae   ; p1 = [0xB9B3 + i].b + 400 + 0x480B
	ld bc,(0e21eh)		;78b1   ; i
	add hl,bc			;78b5
	ld l,(hl)			;78b6
	ld h,000h		;78b7
	ld bc,00190h		;78b9
	add hl,bc			;78bc
	ld bc,0480bh		;78bd   ; pantalla partido
	add hl,bc			;78c0
	ld (0e204h),hl		;78c1   ; p1
	ld hl,(0e20ah)		;78c4   ; p2 = [p4 + i] + 39
	ld bc,(0e21eh)		;78c7   ; i
	add hl,bc			;78cb
	ld a,(hl)			;78cc
	ld c,027h		;78cd
	add a,c			;78cf
	ld (0e206h),a		;78d0   ; p2
	ld hl,(0e204h)		;78d3   ; [p1] = p2
	ex de,hl			;78d6
	ld a,(0e206h)		;78d7   ; p2
	ld (de),a			;78da
	ld hl,(0e21eh)		;78db   ; i = i + 1
	inc hl			;78de
	ld (0e21eh),hl		;78df   ; i
	ld de,(0e252h)		;78e2   ; si i >= fin_i...
	xor a			;78e6
	sbc hl,de		;78e7
	jp c,bandera_del_partido		;78e9   ; si no, a bandera_del_partido
	ld hl,00006h		;78ec   ; cual_pantalla = 6
	ld (0e294h),hl		;78ef   ; cual pantalla
	call pinta_pantalla		;78f2   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,00000h		;78f5   ; i = 0
	ld (0e21eh),hl		;78f8   ; i
	ld hl,00003h		;78fb   ; fin_i = 3 + 1
	inc hl			;78fe
	ld (0e252h),hl		;78ff   ; fin i
resultado_de_un_partido:
	ld hl,(0e21eh)		;7902   ; fila = [i + i + 0xB9BB]
	ld bc,(0e21eh)		;7905   ; i
	add hl,bc			;7909
	ld bc,0b9bbh		;790a   ; sitio resultados
	add hl,bc			;790d
	ld a,(hl)			;790e
	ld (0e21ah),a		;790f   ; fila
	ld hl,(0e21eh)		;7912   ; p3 = [i + i + 0xB9BB + 1]
	ld bc,(0e21eh)		;7915   ; i
	add hl,bc			;7919
	ld bc,0b9bbh		;791a   ; sitio resultados
	add hl,bc			;791d
	ld bc,00001h		;791e
	add hl,bc			;7921
	ld a,(hl)			;7922
	ld (0e208h),a		;7923   ; p3
	ld hl,(0e21eh)		;7926   ; goles_a = [i + i + 0xB9AB]
	ld bc,(0e21eh)		;7929   ; i
	add hl,bc			;792d
	ld bc,0b9abh		;792e   ; goles jornada
	add hl,bc			;7931
	ld a,(hl)			;7932
	ld (0e2bch),a		;7933   ; goles a
	ld hl,(0e21eh)		;7936   ; goles_b = [i + i + 0xB9AB + 1]
	ld bc,(0e21eh)		;7939   ; i
	add hl,bc			;793d
	ld bc,0b9abh		;793e   ; goles jornada
	add hl,bc			;7941
	ld bc,00001h		;7942
	add hl,bc			;7945
	ld a,(hl)			;7946
	ld (0e2beh),a		;7947   ; goles b
	ld hl,0b822h		;794a   ; [0xB822] = 0
	ex de,hl			;794d
	ld a,000h		;794e
	ld (de),a			;7950
	ld hl,0b823h		;7951   ; [0xB823] = 5
	ex de,hl			;7954
	ld a,005h		;7955
	ld (de),a			;7957
	ld a,(0e21ah)		;7958   ; posicion = columna p3, fila fila
	ld e,a			;795b
	ld a,(0e208h)		;795c   ; p3
	ld d,a			;795f
	ld (0b820h),de		;7960   ; posicion
	ld a,(0e2bch)		;7964   ; escribe_byte(a=goles_a)
	call v_escribe_byte		;7967
	call v_escribe_texto		;796a   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_796d: Texto: ":"
;   0x796d..0x796f  (2 bytes)
DATA_texto_796d:
	defb 03ah,000h	; 796d

; ======================================================================
; CODIGO 0x796f..0x799d  (46 bytes)
; ======================================================================


	ld a,(0e2beh)		;796f   ; escribe_byte(a=goles_b)
	call v_escribe_byte		;7972
	call v_baja_linea		;7975
	ld hl,(0e21eh)		;7978   ; i = i + 1
	inc hl			;797b
	ld (0e21eh),hl		;797c   ; i
	ld de,(0e252h)		;797f   ; si i >= fin_i...
	xor a			;7983
	sbc hl,de		;7984
	jp c,resultado_de_un_partido		;7986   ; si no, a resultado_de_un_partido
	ld hl,0b823h		;7989   ; [0xB823] = 0
	ex de,hl			;798c
	ld a,000h		;798d
	ld (de),a			;798f
	ld a,003h		;7990   ; posicion = columna 6, fila 3
	ld e,a			;7992
	ld a,006h		;7993
	ld d,a			;7995
	ld (0b820h),de		;7996   ; posicion
	call v_escribe_texto		;799a   ; escribe "Resultados jornada "

; ----------------------------------------------------------------------
; DATOS texto_799d: Texto: "Resultados jornada "
;   0x799d..0x79b1  (20 bytes)
DATA_texto_799d:
	defb 052h,065h,073h,075h,06ch,074h,061h,064h,06fh,073h,020h,06ah,06fh,072h,06eh,061h,064h,061h,020h,000h	; 799d  Resultados jornada .

; ======================================================================
; CODIGO 0x79b1..0x79c7  (22 bytes)
; ======================================================================


	ld a,(0e2b6h)		;79b1   ; escribe_byte(a=jornada + 1)
	ld c,001h		;79b4
	add a,c			;79b6
	call v_escribe_byte		;79b7
	ld a,007h		;79ba   ; posicion = columna 6, fila 7
	ld e,a			;79bc
	ld a,006h		;79bd
	ld d,a			;79bf
	ld (0b820h),de		;79c0   ; posicion
	call v_escribe_texto		;79c4   ; escribe "grupo 1"

; ----------------------------------------------------------------------
; DATOS texto_79c7: Texto: "grupo 1"
;   0x79c7..0x79cf  (8 bytes)
DATA_texto_79c7:
	defb 067h,072h,075h,070h,06fh,020h,031h,000h	; 79c7  grupo 1.

; ======================================================================
; CODIGO 0x79cf..0x79dc  (13 bytes)
; ======================================================================


	ld a,007h		;79cf   ; posicion = columna 19, fila 7
	ld e,a			;79d1
	ld a,013h		;79d2
	ld d,a			;79d4
	ld (0b820h),de		;79d5   ; posicion
	call v_escribe_texto		;79d9   ; escribe "grupo 2"

; ----------------------------------------------------------------------
; DATOS texto_79dc: Texto: "grupo 2"
;   0x79dc..0x79e4  (8 bytes)
DATA_texto_79dc:
	defb 067h,072h,075h,070h,06fh,020h,032h,000h	; 79dc  grupo 2.

; ======================================================================
; CODIGO 0x79e4..0x7bf4  (528 bytes)
; ======================================================================


	ld hl,0b823h		;79e4   ; [0xB823] = 5
	ex de,hl			;79e7
	ld a,005h		;79e8
	ld (de),a			;79ea
	ld a,000h		;79eb   ; espera(a=0, de=0xB823+1)
	call v_espera		;79ed
ordena_los_grupos:
	ld hl,0b98bh		;79f0   ; su_grupo = 0xB98B
	ld (0e2c0h),hl		;79f3   ; su grupo
	ld hl,00000h		;79f6   ; k = 0
	ld (0e22ah),hl		;79f9   ; k
	ld hl,00001h		;79fc   ; fin_k = 1 + 1
	inc hl			;79ff
	ld (0e25eh),hl		;7a00   ; fin k
ordena_un_grupo:
	ld hl,00000h		;7a03   ; i = 0
	ld (0e21eh),hl		;7a06   ; i
	ld hl,00002h		;7a09   ; fin_i = 2 + 1
	inc hl			;7a0c
	ld (0e252h),hl		;7a0d   ; fin i
pasada:
	ld hl,00000h		;7a10   ; j = 0
	ld (0e218h),hl		;7a13   ; j
	ld hl,00002h		;7a16   ; fin_j = 2 + 1
	inc hl			;7a19
	ld (0e24ch),hl		;7a1a   ; fin j
compara_dos:		; Primero los puntos y luego la diferencia de goles
	ld hl,(0e2c0h)		;7a1d   ; p1 = [su_grupo + j].b
	ld bc,(0e218h)		;7a20   ; j
	add hl,bc			;7a24
	ld l,(hl)			;7a25
	ld h,000h		;7a26
	ld (0e204h),hl		;7a28   ; p1
	ld hl,(0e2c0h)		;7a2b   ; p2 = [su_grupo + j + 1].b
	ld bc,(0e218h)		;7a2e   ; j
	add hl,bc			;7a32
	ld bc,00001h		;7a33
	add hl,bc			;7a36
	ld l,(hl)			;7a37
	ld h,000h		;7a38
	ld (0e206h),hl		;7a3a   ; p2
	ld hl,0b97bh		;7a3d   ; si [0xB97B + p2] < [0xB97B + p1]...
	ld bc,(0e204h)		;7a40   ; p1
	add hl,bc			;7a44
	ld a,(hl)			;7a45
	ld e,a			;7a46
	ld hl,0b97bh		;7a47   ; puntos
	ld bc,(0e206h)		;7a4a   ; p2
	add hl,bc			;7a4e
	ld a,(hl)			;7a4f
	cp e			;7a50
	jp nc,puntos_iguales		;7a51   ; si no, a puntos_iguales
	jp ya_estan		;7a54
puntos_iguales:
	ld hl,0b97bh		;7a57   ; si [0xB97B + p2] = [0xB97B + p1]...
	ld bc,(0e204h)		;7a5a   ; p1
	add hl,bc			;7a5e
	ld a,(hl)			;7a5f
	ld e,a			;7a60
	ld hl,0b97bh		;7a61   ; puntos
	ld bc,(0e206h)		;7a64   ; p2
	add hl,bc			;7a68
	ld a,(hl)			;7a69
	cp e			;7a6a
	jp nz,cambialos		;7a6b   ; si no, a cambialos
	ld hl,0b983h		;7a6e   ; si [0xB983 + p1] >= [0xB983 + p2]...
	ld bc,(0e206h)		;7a71   ; p2
	add hl,bc			;7a75
	ld a,(hl)			;7a76
	ld e,a			;7a77
	ld hl,0b983h		;7a78   ; diferencia goles
	ld bc,(0e204h)		;7a7b   ; p1
	add hl,bc			;7a7f
	ld a,(hl)			;7a80
	cp e			;7a81
	jp c,cambialos		;7a82   ; si no, a cambialos
	jp ya_estan		;7a85
cambialos:
	ld hl,(0e2c0h)		;7a88   ; [su_grupo + j] = p2
	ld bc,(0e218h)		;7a8b   ; j
	add hl,bc			;7a8f
	ex de,hl			;7a90
	ld a,(0e206h)		;7a91   ; p2
	ld (de),a			;7a94
	ld hl,(0e2c0h)		;7a95   ; [su_grupo + j + 1] = p1
	ld bc,(0e218h)		;7a98   ; j
	add hl,bc			;7a9c
	ld bc,00001h		;7a9d
	add hl,bc			;7aa0
	ex de,hl			;7aa1
	ld a,(0e204h)		;7aa2   ; p1
	ld (de),a			;7aa5
ya_estan:
	ld hl,(0e218h)		;7aa6   ; j = j + 1
	inc hl			;7aa9
	ld (0e218h),hl		;7aaa   ; j
	ld de,(0e24ch)		;7aad   ; si j >= fin_j...
	xor a			;7ab1
	sbc hl,de		;7ab2
	jp c,compara_dos		;7ab4   ; si no, a compara_dos
	ld hl,(0e21eh)		;7ab7   ; i = i + 1
	inc hl			;7aba
	ld (0e21eh),hl		;7abb   ; i
	ld de,(0e252h)		;7abe   ; si i >= fin_i...
	xor a			;7ac2
	sbc hl,de		;7ac3
	jp c,pasada		;7ac5   ; si no, a pasada
	ld hl,(0e2c0h)		;7ac8   ; su_grupo = su_grupo + 4
	ld bc,00004h		;7acb
	add hl,bc			;7ace
	ld (0e2c0h),hl		;7acf   ; su grupo
	ld hl,(0e22ah)		;7ad2   ; k = k + 1
	inc hl			;7ad5
	ld (0e22ah),hl		;7ad6   ; k
	ld de,(0e25eh)		;7ad9   ; si k >= fin_k...
	xor a			;7add
	sbc hl,de		;7ade
	jp c,ordena_un_grupo		;7ae0   ; si no, a ordena_un_grupo
clasificacion:
	call v_borra_pantalla		;7ae3   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,00000h		;7ae6   ; i = 0
	ld (0e21eh),hl		;7ae9   ; i
	ld hl,00007h		;7aec   ; fin_i = 7 + 1
	inc hl			;7aef
	ld (0e252h),hl		;7af0   ; fin i
bandera_de_clasificacion:
	ld hl,0b9c3h		;7af3   ; p1 = [0xB9C3 + i].b + 600 + 0x480B
	ld bc,(0e21eh)		;7af6   ; i
	add hl,bc			;7afa
	ld l,(hl)			;7afb
	ld h,000h		;7afc
	ld bc,00258h		;7afe
	add hl,bc			;7b01
	ld bc,0480bh		;7b02   ; pantalla partido
	add hl,bc			;7b05
	ld (0e204h),hl		;7b06   ; p1
	ld hl,0b98bh		;7b09   ; p2 = [0xB98B + i] + 39
	ld bc,(0e21eh)		;7b0c   ; i
	add hl,bc			;7b10
	ld a,(hl)			;7b11
	ld c,027h		;7b12
	add a,c			;7b14
	ld (0e206h),a		;7b15   ; p2
	ld hl,(0e204h)		;7b18   ; [p1] = p2
	ex de,hl			;7b1b
	ld a,(0e206h)		;7b1c   ; p2
	ld (de),a			;7b1f
	ld hl,(0e21eh)		;7b20   ; i = i + 1
	inc hl			;7b23
	ld (0e21eh),hl		;7b24   ; i
	ld de,(0e252h)		;7b27   ; si i >= fin_i...
	xor a			;7b2b
	sbc hl,de		;7b2c
	jp c,bandera_de_clasificacion		;7b2e   ; si no, a bandera_de_clasificacion
	ld hl,00008h		;7b31   ; cual_pantalla = 8
	ld (0e294h),hl		;7b34   ; cual pantalla
	call pinta_pantalla		;7b37   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,00000h		;7b3a   ; i = 0
	ld (0e21eh),hl		;7b3d   ; i
	ld hl,00003h		;7b40   ; fin_i = 3 + 1
	inc hl			;7b43
	ld (0e252h),hl		;7b44   ; fin i
escribe_puntos_grupo:
	ld hl,(0e21eh)		;7b47   ; fila = [i + i + 0xB9CB]
	ld bc,(0e21eh)		;7b4a   ; i
	add hl,bc			;7b4e
	ld bc,0b9cbh		;7b4f   ; sitio clasificacion
	add hl,bc			;7b52
	ld a,(hl)			;7b53
	ld (0e21ah),a		;7b54   ; fila
	ld hl,(0e21eh)		;7b57   ; p3 = [i + i + 0xB9CB + 1]
	ld bc,(0e21eh)		;7b5a   ; i
	add hl,bc			;7b5e
	ld bc,0b9cbh		;7b5f   ; sitio clasificacion
	add hl,bc			;7b62
	ld bc,00001h		;7b63
	add hl,bc			;7b66
	ld a,(hl)			;7b67
	ld (0e208h),a		;7b68   ; p3
	ld hl,0b98bh		;7b6b   ; p1 = [0xB98B + i].b
	ld bc,(0e21eh)		;7b6e   ; i
	add hl,bc			;7b72
	ld l,(hl)			;7b73
	ld h,000h		;7b74
	ld (0e204h),hl		;7b76   ; p1
	ld hl,0b97bh		;7b79   ; p1 = [0xB97B + p1]
	ld bc,(0e204h)		;7b7c   ; p1
	add hl,bc			;7b80
	ld a,(hl)			;7b81
	ld (0e204h),a		;7b82   ; p1
	ld hl,0b98fh		;7b85   ; p2 = [0xB98F + i].b
	ld bc,(0e21eh)		;7b88   ; i
	add hl,bc			;7b8c
	ld l,(hl)			;7b8d
	ld h,000h		;7b8e
	ld (0e206h),hl		;7b90   ; p2
	ld hl,0b97bh		;7b93   ; p2 = [0xB97B + p2]
	ld bc,(0e206h)		;7b96   ; p2
	add hl,bc			;7b9a
	ld a,(hl)			;7b9b
	ld (0e206h),a		;7b9c   ; p2
	ld a,(0e21ah)		;7b9f   ; posicion = columna p3, fila fila
	ld e,a			;7ba2
	ld a,(0e208h)		;7ba3   ; p3
	ld d,a			;7ba6
	ld (0b820h),de		;7ba7   ; posicion
	ld a,(0e204h)		;7bab   ; escribe_byte(a=p1)
	call v_escribe_byte		;7bae
	call v_baja_linea		;7bb1
	ld a,(0e21ah)		;7bb4   ; posicion = columna p3 + 4, fila fila
	ld e,a			;7bb7
	ld a,(0e208h)		;7bb8   ; p3
	ld c,004h		;7bbb
	add a,c			;7bbd
	ld d,a			;7bbe
	ld (0b820h),de		;7bbf   ; posicion
	ld a,(0e206h)		;7bc3   ; escribe_byte(a=p2)
	call v_escribe_byte		;7bc6
	call v_baja_linea		;7bc9
	ld hl,(0e21eh)		;7bcc   ; i = i + 1
	inc hl			;7bcf
	ld (0e21eh),hl		;7bd0   ; i
	ld de,(0e252h)		;7bd3   ; si i >= fin_i...
	xor a			;7bd7
	sbc hl,de		;7bd8
	jp c,escribe_puntos_grupo		;7bda   ; si no, a escribe_puntos_grupo
	ld a,(0e2b6h)		;7bdd   ; si jornada <= 1...
	ld e,a			;7be0
	ld a,001h		;7be1
	cp e			;7be3
	jp c,es_la_definitiva		;7be4   ; si no, a es_la_definitiva
	ld a,002h		;7be7   ; posicion = columna 3, fila 2
	ld e,a			;7be9
	ld a,003h		;7bea
	ld d,a			;7bec
	ld (0b820h),de		;7bed   ; posicion
	call v_escribe_texto		;7bf1   ; escribe "Clasificacion  provisional"

; ----------------------------------------------------------------------
; DATOS texto_7bf4: Texto: "Clasificacion  provisional"
;   0x7bf4..0x7c0f  (27 bytes)
DATA_texto_7bf4:
	defb 043h,06ch,061h,073h,069h,066h,069h,063h,061h,063h,069h,06fh,06eh,020h,020h,070h,072h,06fh,076h,069h,073h,069h,06fh,06eh,061h,06ch,000h	; 7bf4  Clasificacion  provisional.

; ======================================================================
; CODIGO 0x7c0f..0x7c22  (19 bytes)
; ======================================================================


	call v_baja_linea		;7c0f
	jp rotulos_de_grupo		;7c12
es_la_definitiva:
	ld a,002h		;7c15   ; posicion = columna 4, fila 2
	ld e,a			;7c17
	ld a,004h		;7c18
	ld d,a			;7c1a
	ld (0b820h),de		;7c1b   ; posicion
	call v_escribe_texto		;7c1f   ; escribe "Clasificacion definitiva"

; ----------------------------------------------------------------------
; DATOS texto_7c22: Texto: "Clasificacion definitiva"
;   0x7c22..0x7c3b  (25 bytes)
DATA_texto_7c22:
	defb 043h,06ch,061h,073h,069h,066h,069h,063h,061h,063h,069h,06fh,06eh,020h,064h,065h,066h,069h,06eh,069h,074h,069h,076h,061h,000h	; 7c22  Clasificacion definitiva.

; ======================================================================
; CODIGO 0x7c3b..0x7c4b  (16 bytes)
; ======================================================================


	call v_baja_linea		;7c3b
rotulos_de_grupo:
	ld a,004h		;7c3e   ; posicion = columna 7, fila 4
	ld e,a			;7c40
	ld a,007h		;7c41
	ld d,a			;7c43
	ld (0b820h),de		;7c44   ; posicion
	call v_escribe_texto		;7c48   ; escribe "grupo 1"

; ----------------------------------------------------------------------
; DATOS texto_7c4b: Texto: "grupo 1"
;   0x7c4b..0x7c53  (8 bytes)
DATA_texto_7c4b:
	defb 067h,072h,075h,070h,06fh,020h,031h,000h	; 7c4b  grupo 1.

; ======================================================================
; CODIGO 0x7c53..0x7c60  (13 bytes)
; ======================================================================


	ld a,004h		;7c53   ; posicion = columna 18, fila 4
	ld e,a			;7c55
	ld a,012h		;7c56
	ld d,a			;7c58
	ld (0b820h),de		;7c59   ; posicion
	call v_escribe_texto		;7c5d   ; escribe "grupo 2"

; ----------------------------------------------------------------------
; DATOS texto_7c60: Texto: "grupo 2"
;   0x7c60..0x7c68  (8 bytes)
DATA_texto_7c60:
	defb 067h,072h,075h,070h,06fh,020h,032h,000h	; 7c60  grupo 2.

; ======================================================================
; CODIGO 0x7c68..0x7ec4  (604 bytes)
; ======================================================================


	ld a,000h		;7c68   ; espera(a=0)
	call v_espera		;7c6a
	ld a,(0e2b6h)		;7c6d   ; jornada = jornada + 1
	ld c,001h		;7c70
	add a,c			;7c72
	ld (0e2b6h),a		;7c73   ; jornada
	jp jornada_siguiente		;7c76
semifinales:		; El primero de un grupo contra el segundo del otro
	ld a,001h		;7c79   ; eliminatoria = 1
	ld (0e2c2h),a		;7c7b   ; eliminatoria
	call v_borra_pantalla		;7c7e   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b9d3h		;7c81   ; p1 = [hueco_bandera_finales].b + 900 + 0x480B
	ld l,(hl)			;7c84
	ld h,000h		;7c85
	ld bc,00384h		;7c87
	add hl,bc			;7c8a
	ld bc,0480bh		;7c8b   ; pantalla partido
	add hl,bc			;7c8e
	ld (0e204h),hl		;7c8f   ; p1
	ld hl,(0e204h)		;7c92   ; [p1] = [clasificados] + 39
	ex de,hl			;7c95
	ld hl,0b98bh		;7c96   ; clasificados
	ld a,(hl)			;7c99
	ld c,027h		;7c9a
	add a,c			;7c9c
	ld (de),a			;7c9d
	ld hl,0b9d3h		;7c9e   ; p1 = [0xB9D3 + 1].b + 900 + 0x480B
	ld bc,00001h		;7ca1
	add hl,bc			;7ca4
	ld l,(hl)			;7ca5
	ld h,000h		;7ca6
	ld bc,00384h		;7ca8
	add hl,bc			;7cab
	ld bc,0480bh		;7cac   ; pantalla partido
	add hl,bc			;7caf
	ld (0e204h),hl		;7cb0   ; p1
	ld hl,(0e204h)		;7cb3   ; [p1] = [0xB98F + 1] + 39
	ex de,hl			;7cb6
	ld hl,0b98fh		;7cb7
	ld bc,00001h		;7cba
	add hl,bc			;7cbd
	ld a,(hl)			;7cbe
	ld c,027h		;7cbf
	add a,c			;7cc1
	ld (de),a			;7cc2
	ld hl,0b9d3h		;7cc3   ; p1 = [0xB9D3 + 2].b + 900 + 0x480B
	ld bc,00002h		;7cc6
	add hl,bc			;7cc9
	ld l,(hl)			;7cca
	ld h,000h		;7ccb
	ld bc,00384h		;7ccd
	add hl,bc			;7cd0
	ld bc,0480bh		;7cd1   ; pantalla partido
	add hl,bc			;7cd4
	ld (0e204h),hl		;7cd5   ; p1
	ld hl,(0e204h)		;7cd8   ; [p1] = [vB98F] + 39
	ex de,hl			;7cdb
	ld hl,0b98fh		;7cdc
	ld a,(hl)			;7cdf
	ld c,027h		;7ce0
	add a,c			;7ce2
	ld (de),a			;7ce3
	ld hl,0b9d3h		;7ce4   ; p1 = [0xB9D3 + 3].b + 900 + 0x480B
	ld bc,00003h		;7ce7
	add hl,bc			;7cea
	ld l,(hl)			;7ceb
	ld h,000h		;7cec
	ld bc,00384h		;7cee
	add hl,bc			;7cf1
	ld bc,0480bh		;7cf2   ; pantalla partido
	add hl,bc			;7cf5
	ld (0e204h),hl		;7cf6   ; p1
	ld hl,(0e204h)		;7cf9   ; [p1] = [0xB98B + 1] + 39
	ex de,hl			;7cfc
	ld hl,0b98bh		;7cfd   ; clasificados
	ld bc,00001h		;7d00
	add hl,bc			;7d03
	ld a,(hl)			;7d04
	ld c,027h		;7d05
	add a,c			;7d07
	ld (de),a			;7d08
	ld hl,00004h		;7d09   ; i = 4
	ld (0e21eh),hl		;7d0c   ; i
	ld hl,00007h		;7d0f   ; fin_i = 7 + 1
	inc hl			;7d12
	ld (0e252h),hl		;7d13   ; fin i
tapa_hueco:		; Donde iran los finalistas, un hueco vacio
	ld hl,0b9d3h		;7d16   ; p1 = [0xB9D3 + i].b + 900 + 0x480B
	ld bc,(0e21eh)		;7d19   ; i
	add hl,bc			;7d1d
	ld l,(hl)			;7d1e
	ld h,000h		;7d1f
	ld bc,00384h		;7d21
	add hl,bc			;7d24
	ld bc,0480bh		;7d25   ; pantalla partido
	add hl,bc			;7d28
	ld (0e204h),hl		;7d29   ; p1
	ld hl,(0e204h)		;7d2c   ; [p1] = 33
	ex de,hl			;7d2f
	ld a,021h		;7d30
	ld (de),a			;7d32
	ld hl,(0e21eh)		;7d33   ; i = i + 1
	inc hl			;7d36
	ld (0e21eh),hl		;7d37   ; i
	ld de,(0e252h)		;7d3a   ; si i >= fin_i...
	xor a			;7d3e
	sbc hl,de		;7d3f
	jp c,tapa_hueco		;7d41   ; si no, a tapa_hueco
	ld hl,0b98bh		;7d44   ; equipo_a = [clasificados]
	ld a,(hl)			;7d47
	ld (0e29eh),a		;7d48   ; equipo a
	ld hl,0b98fh		;7d4b   ; equipo_b = [0xB98F + 1]
	ld bc,00001h		;7d4e
	add hl,bc			;7d51
	ld a,(hl)			;7d52
	ld (0e2a0h),a		;7d53   ; equipo b
	call juega_o_sortea		;7d56   ; si alguno de los dos lo lleva un jugador, se juega; si no, se sortea el resultado
	ld a,(0e29eh)		;7d59   ; finalista_a = equipo_a
	ld (0e2c4h),a		;7d5c   ; finalista a
	ld a,(0e2beh)		;7d5f   ; si goles_a < goles_b...
	ld e,a			;7d62
	ld a,(0e2bch)		;7d63   ; goles a
	cp e			;7d66
	jp nc,primera_semifinal		;7d67   ; si no, a primera_semifinal
	ld a,(0e2a0h)		;7d6a   ; finalista_a = equipo_b
	ld (0e2c4h),a		;7d6d   ; finalista a
primera_semifinal:
	call v_borra_pantalla		;7d70   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b822h		;7d73   ; [0xB822] = 0
	ex de,hl			;7d76
	ld a,000h		;7d77
	ld (de),a			;7d79
	ld hl,0000ah		;7d7a   ; cual_pantalla = 10
	ld (0e294h),hl		;7d7d   ; cual pantalla
	call pinta_pantalla		;7d80   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld a,(0e2bch)		;7d83   ; semi1_a = goles_a
	ld (0e2c6h),a		;7d86   ; semi1 a
	ld a,(0e2beh)		;7d89   ; semi1_b = goles_b
	ld (0e2c8h),a		;7d8c   ; semi1 b
	call rotulos_primera		;7d8f
	ld a,000h		;7d92   ; espera(a=0)
	call v_espera		;7d94
	ld hl,0b98fh		;7d97   ; equipo_a = [vB98F]
	ld a,(hl)			;7d9a
	ld (0e29eh),a		;7d9b   ; equipo a
	ld hl,0b98bh		;7d9e   ; equipo_b = [0xB98B + 1]
	ld bc,00001h		;7da1
	add hl,bc			;7da4
	ld a,(hl)			;7da5
	ld (0e2a0h),a		;7da6   ; equipo b
	call juega_o_sortea		;7da9   ; si alguno de los dos lo lleva un jugador, se juega; si no, se sortea el resultado
	ld a,(0e29eh)		;7dac   ; finalista_b = equipo_a
	ld (0e2cah),a		;7daf   ; finalista b
	ld a,(0e2beh)		;7db2   ; si goles_a < goles_b...
	ld e,a			;7db5
	ld a,(0e2bch)		;7db6   ; goles a
	cp e			;7db9
	jp nc,segunda_semifinal		;7dba   ; si no, a segunda_semifinal
	ld a,(0e2a0h)		;7dbd   ; finalista_b = equipo_b
	ld (0e2cah),a		;7dc0   ; finalista b
segunda_semifinal:
	call v_borra_pantalla		;7dc3   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b9d3h		;7dc6   ; p1 = [0xB9D3 + 4].b + 900 + 0x480B
	ld bc,00004h		;7dc9
	add hl,bc			;7dcc
	ld l,(hl)			;7dcd
	ld h,000h		;7dce
	ld bc,00384h		;7dd0
	add hl,bc			;7dd3
	ld bc,0480bh		;7dd4   ; pantalla partido
	add hl,bc			;7dd7
	ld (0e204h),hl		;7dd8   ; p1
	ld hl,(0e204h)		;7ddb   ; [p1] = finalista_a + 39
	ex de,hl			;7dde
	ld a,(0e2c4h)		;7ddf   ; finalista a
	ld c,027h		;7de2
	add a,c			;7de4
	ld (de),a			;7de5
	ld hl,0b9d3h		;7de6   ; p1 = [0xB9D3 + 5].b + 900 + 0x480B
	ld bc,00005h		;7de9
	add hl,bc			;7dec
	ld l,(hl)			;7ded
	ld h,000h		;7dee
	ld bc,00384h		;7df0
	add hl,bc			;7df3
	ld bc,0480bh		;7df4   ; pantalla partido
	add hl,bc			;7df7
	ld (0e204h),hl		;7df8   ; p1
	ld hl,(0e204h)		;7dfb   ; [p1] = finalista_b + 39
	ex de,hl			;7dfe
	ld a,(0e2cah)		;7dff   ; finalista b
	ld c,027h		;7e02
	add a,c			;7e04
	ld (de),a			;7e05
	call v_borra_pantalla		;7e06   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b822h		;7e09   ; [0xB822] = 0
	ex de,hl			;7e0c
	ld a,000h		;7e0d
	ld (de),a			;7e0f
	ld hl,0000ah		;7e10   ; cual_pantalla = 10
	ld (0e294h),hl		;7e13   ; cual pantalla
	call pinta_pantalla		;7e16   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld a,(0e2bch)		;7e19   ; semi2_a = goles_a
	ld (0e2cch),a		;7e1c   ; semi2 a
	ld a,(0e2beh)		;7e1f   ; semi2_b = goles_b
	ld (0e2ceh),a		;7e22   ; semi2 b
	call rotulos_segunda		;7e25
	ld a,000h		;7e28   ; espera(a=0)
	call v_espera		;7e2a
	ld a,001h		;7e2d   ; es_la_final = 1
	ld (0e2d0h),a		;7e2f   ; es la final
	ld a,(0e2c4h)		;7e32   ; equipo_a = finalista_a
	ld (0e29eh),a		;7e35   ; equipo a
	ld a,(0e2cah)		;7e38   ; equipo_b = finalista_b
	ld (0e2a0h),a		;7e3b   ; equipo b
	call juega_o_sortea		;7e3e   ; si alguno de los dos lo lleva un jugador, se juega; si no, se sortea el resultado
	ld a,(0e2beh)		;7e41   ; si goles_a < goles_b...
	ld e,a			;7e44
	ld a,(0e2bch)		;7e45   ; goles a
	cp e			;7e48
	jp nc,final		;7e49   ; si no, a final
	ld a,(0e2a0h)		;7e4c   ; finalista_a = equipo_b
	ld (0e2c4h),a		;7e4f   ; finalista a
	ld a,(0e29eh)		;7e52   ; finalista_b = equipo_a
	ld (0e2cah),a		;7e55   ; finalista b
final:		; El ganador, arriba
	call v_borra_pantalla		;7e58   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b9d3h		;7e5b   ; p1 = [0xB9D3 + 6].b + 900 + 0x480B
	ld bc,00006h		;7e5e
	add hl,bc			;7e61
	ld l,(hl)			;7e62
	ld h,000h		;7e63
	ld bc,00384h		;7e65
	add hl,bc			;7e68
	ld bc,0480bh		;7e69   ; pantalla partido
	add hl,bc			;7e6c
	ld (0e204h),hl		;7e6d   ; p1
	ld hl,(0e204h)		;7e70   ; [p1] = finalista_a + 39
	ex de,hl			;7e73
	ld a,(0e2c4h)		;7e74   ; finalista a
	ld c,027h		;7e77
	add a,c			;7e79
	ld (de),a			;7e7a
	ld hl,0b9d3h		;7e7b   ; p1 = [0xB9D3 + 7].b + 900 + 0x480B
	ld bc,00007h		;7e7e
	add hl,bc			;7e81
	ld l,(hl)			;7e82
	ld h,000h		;7e83
	ld bc,00384h		;7e85
	add hl,bc			;7e88
	ld bc,0480bh		;7e89   ; pantalla partido
	add hl,bc			;7e8c
	ld (0e204h),hl		;7e8d   ; p1
	ld hl,(0e204h)		;7e90   ; [p1] = finalista_b + 39
	ex de,hl			;7e93
	ld a,(0e2cah)		;7e94   ; finalista b
	ld c,027h		;7e97
	add a,c			;7e99
	ld (de),a			;7e9a
	call v_borra_pantalla		;7e9b   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,0b822h		;7e9e   ; [0xB822] = 0
	ex de,hl			;7ea1
	ld a,000h		;7ea2
	ld (de),a			;7ea4
	ld hl,0000ah		;7ea5   ; cual_pantalla = 10
	ld (0e294h),hl		;7ea8   ; cual pantalla
	call pinta_pantalla		;7eab   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	call rotulos_segunda		;7eae
	ld a,012h		;7eb1   ; posicion = columna 4, fila 18
	ld e,a			;7eb3
	ld a,004h		;7eb4
	ld d,a			;7eb6
	ld (0b820h),de		;7eb7   ; posicion
	ld a,(0e2bch)		;7ebb   ; escribe_byte(a=goles_a)
	call v_escribe_byte		;7ebe
	call v_escribe_texto		;7ec1   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_7ec4: Texto: ":"
;   0x7ec4..0x7ec6  (2 bytes)
DATA_texto_7ec4:
	defb 03ah,000h	; 7ec4

; ======================================================================
; CODIGO 0x7ec6..0x7ee0  (26 bytes)
; ======================================================================


	ld a,(0e2beh)		;7ec6   ; escribe_byte(a=goles_b)
	call v_escribe_byte		;7ec9
	ld hl,0b822h		;7ecc   ; [0xB822] = 1
	ex de,hl			;7ecf
	ld a,001h		;7ed0
	ld (de),a			;7ed2
	ld a,00eh		;7ed3   ; posicion = columna 18, fila 14
	ld e,a			;7ed5
	ld a,012h		;7ed6
	ld d,a			;7ed8
	ld (0b820h),de		;7ed9   ; posicion
	call v_escribe_texto		;7edd   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_7ee0: 1 espacio, para borrar
;   0x7ee0..0x7ee2  (2 bytes)
DATA_texto_7ee0:
	defb 020h,000h	; 7ee0

; ======================================================================
; CODIGO 0x7ee2..0x7f04  (34 bytes)
; ======================================================================


	ld a,(0e2c4h)		;7ee2   ; p1 = finalista_a
	ld (0e204h),a		;7ee5   ; p1
	ld hl,0bc6bh		;7ee8   ; p2 = 0xBC6B
	ld (0e206h),hl		;7eeb   ; p2
	ld hl,0000ah		;7eee   ; p3 = 10
	ld (0e208h),hl		;7ef1   ; p3
	call v_escribe_de_lista		;7ef4   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,011h		;7ef7   ; posicion = columna 18, fila 17
	ld e,a			;7ef9
	ld a,012h		;7efa
	ld d,a			;7efc
	ld (0b820h),de		;7efd   ; posicion
	call v_escribe_texto		;7f01   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_7f04: 1 espacio, para borrar
;   0x7f04..0x7f06  (2 bytes)
DATA_texto_7f04:
	defb 020h,000h	; 7f04

; ======================================================================
; CODIGO 0x7f06..0x7f2f  (41 bytes)
; ======================================================================


	ld a,(0e2cah)		;7f06   ; p1 = finalista_b
	ld (0e204h),a		;7f09   ; p1
	call v_escribe_de_lista		;7f0c   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,000h		;7f0f   ; espera(a=0)
	call v_espera		;7f11
	ld a,000h		;7f14   ; espera(a=0)
	call v_espera		;7f16
	jp principal		;7f19
rotulos_segunda:
	ld a,008h		;7f1c   ; posicion = columna 20, fila 8
	ld e,a			;7f1e
	ld a,014h		;7f1f
	ld d,a			;7f21
	ld (0b820h),de		;7f22   ; posicion
	ld a,(0e2cch)		;7f26   ; escribe_byte(a=semi2_a)
	call v_escribe_byte		;7f29
	call v_escribe_texto		;7f2c   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_7f2f: Texto: ":"
;   0x7f2f..0x7f31  (2 bytes)
DATA_texto_7f2f:
	defb 03ah,000h	; 7f2f

; ======================================================================
; CODIGO 0x7f31..0x7f4a  (25 bytes)
; ======================================================================


	ld a,(0e2ceh)		;7f31   ; escribe_byte(a=semi2_b)
	call v_escribe_byte		;7f34
rotulos_primera:
	ld a,008h		;7f37   ; posicion = columna 7, fila 8
	ld e,a			;7f39
	ld a,007h		;7f3a
	ld d,a			;7f3c
	ld (0b820h),de		;7f3d   ; posicion
	ld a,(0e2c6h)		;7f41   ; escribe_byte(a=semi1_a)
	call v_escribe_byte		;7f44
	call v_escribe_texto		;7f47   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_7f4a: Texto: ":"
;   0x7f4a..0x7f4c  (2 bytes)
DATA_texto_7f4a:
	defb 03ah,000h	; 7f4a

; ======================================================================
; CODIGO 0x7f4c..0x7f5f  (19 bytes)
; ======================================================================


	ld a,(0e2c8h)		;7f4c   ; escribe_byte(a=semi1_b)
	call v_escribe_byte		;7f4f
	ld a,003h		;7f52   ; posicion = columna 4, fila 3
	ld e,a			;7f54
	ld a,004h		;7f55
	ld d,a			;7f57
	ld (0b820h),de		;7f58   ; posicion
	call v_escribe_texto		;7f5c   ; escribe "Semifinal 1"

; ----------------------------------------------------------------------
; DATOS texto_7f5f: Texto: "Semifinal 1"
;   0x7f5f..0x7f6b  (12 bytes)
DATA_texto_7f5f:
	defb 053h,065h,06dh,069h,066h,069h,06eh,061h,06ch,020h,031h,000h	; 7f5f  Semifinal 1.

; ======================================================================
; CODIGO 0x7f6b..0x7f78  (13 bytes)
; ======================================================================


	ld a,003h		;7f6b   ; posicion = columna 17, fila 3
	ld e,a			;7f6d
	ld a,011h		;7f6e
	ld d,a			;7f70
	ld (0b820h),de		;7f71   ; posicion
	call v_escribe_texto		;7f75   ; escribe "Semifinal 2"

; ----------------------------------------------------------------------
; DATOS texto_7f78: Texto: "Semifinal 2"
;   0x7f78..0x7f84  (12 bytes)
DATA_texto_7f78:
	defb 053h,065h,06dh,069h,066h,069h,06eh,061h,06ch,020h,032h,000h	; 7f78  Semifinal 2.

; ======================================================================
; CODIGO 0x7f84..0x7f91  (13 bytes)
; ======================================================================


	ld a,00dh		;7f84   ; posicion = columna 4, fila 13
	ld e,a			;7f86
	ld a,004h		;7f87
	ld d,a			;7f89
	ld (0b820h),de		;7f8a   ; posicion
	call v_escribe_texto		;7f8e   ; escribe "Final"

; ----------------------------------------------------------------------
; DATOS texto_7f91: Texto: "Final"
;   0x7f91..0x7f97  (6 bytes)
DATA_texto_7f91:
	defb 046h,069h,06eh,061h,06ch,000h	; 7f91

; ======================================================================
; CODIGO 0x7f97..0x8085  (238 bytes)
; ======================================================================


	ret			;7f97
juega_o_sortea:		; Si alguno de los dos lo lleva un jugador, se juega; si no, se sortea el resultado
	ld hl,0b973h		;7f98   ; quien_a = [0xB973 + equipo_a].b
	ld bc,(0e29eh)		;7f9b   ; equipo a
	add hl,bc			;7f9f
	ld l,(hl)			;7fa0
	ld h,000h		;7fa1
	ld (0e2d2h),hl		;7fa3   ; quien a
	ld hl,0b973h		;7fa6   ; quien_b = [0xB973 + equipo_b].b
	ld bc,(0e2a0h)		;7fa9   ; equipo b
	add hl,bc			;7fad
	ld l,(hl)			;7fae
	ld h,000h		;7faf
	ld (0e2d4h),hl		;7fb1   ; quien b
	call v_azar		;7fb4   ; a uno de los dos, dos goles de mas
	ld bc,00002h		;7fb7
	ld a,b			;7fba
	and h			;7fbb
	ld h,a			;7fbc
	ld a,c			;7fbd
	and l			;7fbe
	ld l,a			;7fbf
	ld (0e204h),hl		;7fc0   ; p1
	call v_azar		;7fc3   ; de 0 a 3 para cada uno
	ld c,003h		;7fc6
	and c			;7fc8
	ld (0e2bch),a		;7fc9   ; goles a
	call v_azar		;7fcc   ; goles_b = azar & 3
	ld c,003h		;7fcf
	and c			;7fd1
	ld (0e2beh),a		;7fd2   ; goles b
	ld a,(0e2bch)		;7fd5   ; goles_a = (goles_a + semilla) & 3 + p1
	ld hl,0e290h		;7fd8   ; semilla
	ld c,(hl)			;7fdb
	add a,c			;7fdc
	ld c,003h		;7fdd
	and c			;7fdf
	ld hl,0e204h		;7fe0   ; p1
	ld c,(hl)			;7fe3
	add a,c			;7fe4
	ld (0e2bch),a		;7fe5   ; goles a
	ld hl,(0e290h)		;7fe8   ; semilla = semilla * 7
	ld bc,00007h		;7feb
	call v_multiplica		;7fee
	ld (0e290h),hl		;7ff1   ; semilla
	ld a,(0e2beh)		;7ff4   ; goles_b = (goles_b + semilla) & 3 + 2 - p1
	ld hl,0e290h		;7ff7   ; semilla
	ld c,(hl)			;7ffa
	add a,c			;7ffb
	ld c,003h		;7ffc
	and c			;7ffe
	ld c,002h		;7fff
	add a,c			;8001
	ld hl,0e204h		;8002   ; p1
	ld c,(hl)			;8005
	sub c			;8006
	ld (0e2beh),a		;8007   ; goles b
	ld a,(0e2d2h)		;800a   ; si quien_a | quien_b <> 0...
	ld hl,0e2d4h		;800d   ; quien b
	ld c,(hl)			;8010
	or c			;8011
	or a			;8012
	jp z,ninguno_juega		;8013   ; si no, a ninguno_juega
	jp alguien_juega		;8016
ninguno_juega:
	ld a,(0e2c2h)		;8019   ; si eliminatoria | es_la_final <> 0...
	ld hl,0e2d0h		;801c   ; es la final
	ld c,(hl)			;801f
	or c			;8020
	or a			;8021
	jp z,solo_el_sorteo		;8022   ; si no, a solo_el_sorteo
	jp presenta_partido		;8025   ; desde las semifinales se ve aunque nadie juegue
solo_el_sorteo:
	ret			;8028
alguien_juega:
	ld a,000h		;8029   ; con_maquina = 0
	ld (0e296h),a		;802b   ; con maquina
	ld a,(0e2d2h)		;802e   ; si quien_a = 0...
	or a			;8031
	jp nz,y_el_segundo		;8032   ; si no, a y_el_segundo
	ld a,(0e296h)		;8035   ; con_maquina = con_maquina | 1
	ld c,001h		;8038
	or c			;803a
	ld (0e296h),a		;803b   ; con maquina
y_el_segundo:
	ld a,(0e2d4h)		;803e   ; si quien_b = 0...
	or a			;8041
	jp nz,dificultad_de_eliminatoria		;8042   ; si no, a dificultad_de_eliminatoria
	ld a,(0e296h)		;8045   ; con_maquina = con_maquina | 2
	ld c,002h		;8048
	or c			;804a
	ld (0e296h),a		;804b   ; con maquina
dificultad_de_eliminatoria:
	ld a,(0e2c2h)		;804e   ; si eliminatoria <> 0...
	or a			;8051
	jp z,dificultad_de_la_final		;8052   ; si no, a dificultad_de_la_final
	ld a,005h		;8055   ; contra el ordenador en semifinales: 5
	ld (0e29ch),a		;8057   ; dificultad
	ld a,(0e2d2h)		;805a   ; si quien_a = 0...
	or a			;805d
	jp nz,dificultad_de_la_final		;805e   ; si no, a dificultad_de_la_final
	ld a,006h		;8061   ; la segunda, 6
	ld (0e29ch),a		;8063   ; dificultad
dificultad_de_la_final:
	ld a,(0e2d0h)		;8066   ; si es_la_final <> 0...
	or a			;8069
	jp z,presenta_partido		;806a   ; si no, a presenta_partido
	ld a,007h		;806d   ; la final, 7
	ld (0e29ch),a		;806f   ; dificultad
presenta_partido:
	call v_borra_pantalla		;8072   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call recuadro_con_dos_banderas		;8075
	ld a,00ah		;8078   ; posicion = columna 12, fila 10
	ld e,a			;807a
	ld a,00ch		;807b
	ld d,a			;807d
	ld (0b820h),de		;807e   ; posicion
	call v_escribe_texto		;8082   ; escribe "a:"

; ----------------------------------------------------------------------
; DATOS texto_8085: Texto: "a:"
;   0x8085..0x8088  (3 bytes)
DATA_texto_8085:
	defb 061h,03ah,000h	; 8085

; ======================================================================
; CODIGO 0x8088..0x80d5  (77 bytes)
; ======================================================================


	ld a,(0e29eh)		;8088   ; p1 = equipo_a
	ld (0e204h),a		;808b   ; p1
	ld hl,0bc6bh		;808e   ; p2 = 0xBC6B
	ld (0e206h),hl		;8091   ; p2
	ld hl,0000ah		;8094   ; p3 = 10
	ld (0e208h),hl		;8097   ; p3
	call v_escribe_de_lista		;809a   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,00bh		;809d   ; posicion = columna 14, fila 11
	ld e,a			;809f
	ld a,00eh		;80a0
	ld d,a			;80a2
	ld (0b820h),de		;80a3   ; posicion
	ld a,(0e2d2h)		;80a7   ; p1 = quien_a
	ld (0e204h),a		;80aa   ; p1
	ld hl,0bdabh		;80ad   ; p2 = 0xBDAB
	ld (0e206h),hl		;80b0   ; p2
	call v_escribe_de_lista		;80b3   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,0b96bh		;80b6   ; control_a = [0xB96B + quien_a - 1]
	ld bc,(0e2d2h)		;80b9   ; quien a
	add hl,bc			;80bd
	ld bc,00001h		;80be
	xor a			;80c1
	sbc hl,bc		;80c2
	ld a,(hl)			;80c4
	ld (0e2a6h),a		;80c5   ; control a
	ld a,00dh		;80c8   ; posicion = columna 12, fila 13
	ld e,a			;80ca
	ld a,00ch		;80cb
	ld d,a			;80cd
	ld (0b820h),de		;80ce   ; posicion
	call v_escribe_texto		;80d2   ; escribe "b:"

; ----------------------------------------------------------------------
; DATOS texto_80d5: Texto: "b:"
;   0x80d5..0x80d8  (3 bytes)
DATA_texto_80d5:
	defb 062h,03ah,000h	; 80d5

; ======================================================================
; CODIGO 0x80d8..0x8125  (77 bytes)
; ======================================================================


	ld a,(0e2a0h)		;80d8   ; p1 = equipo_b
	ld (0e204h),a		;80db   ; p1
	ld hl,0bc6bh		;80de   ; p2 = 0xBC6B
	ld (0e206h),hl		;80e1   ; p2
	ld hl,0000ah		;80e4   ; p3 = 10
	ld (0e208h),hl		;80e7   ; p3
	call v_escribe_de_lista		;80ea   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,00eh		;80ed   ; posicion = columna 14, fila 14
	ld e,a			;80ef
	ld a,00eh		;80f0
	ld d,a			;80f2
	ld (0b820h),de		;80f3   ; posicion
	ld a,(0e2d4h)		;80f7   ; p1 = quien_b
	ld (0e204h),a		;80fa   ; p1
	ld hl,0bdabh		;80fd   ; p2 = 0xBDAB
	ld (0e206h),hl		;8100   ; p2
	call v_escribe_de_lista		;8103   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,0b96bh		;8106   ; control_b = [0xB96B + quien_b - 1]
	ld bc,(0e2d4h)		;8109   ; quien b
	add hl,bc			;810d
	ld bc,00001h		;810e
	xor a			;8111
	sbc hl,bc		;8112
	ld a,(hl)			;8114
	ld (0e2a8h),a		;8115   ; control b
escribe_controles:
	ld a,013h		;8118   ; posicion = columna 8, fila 19
	ld e,a			;811a
	ld a,008h		;811b
	ld d,a			;811d
	ld (0b820h),de		;811e   ; posicion
	call v_escribe_texto		;8122   ; escribe " a: "

; ----------------------------------------------------------------------
; DATOS texto_8125: Texto: " a: "
;   0x8125..0x812a  (5 bytes)
DATA_texto_8125:
	defb 020h,061h,03ah,020h,000h	; 8125

; ======================================================================
; CODIGO 0x812a..0x814c  (34 bytes)
; ======================================================================


	ld a,(0e2a6h)		;812a   ; p1 = control_a
	ld (0e204h),a		;812d   ; p1
	ld hl,0bd69h		;8130   ; p2 = 0xBD69
	ld (0e206h),hl		;8133   ; p2
	ld hl,0000bh		;8136   ; p3 = 11
	ld (0e208h),hl		;8139   ; p3
	call v_escribe_de_lista		;813c   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,014h		;813f   ; posicion = columna 8, fila 20
	ld e,a			;8141
	ld a,008h		;8142
	ld d,a			;8144
	ld (0b820h),de		;8145   ; posicion
	call v_escribe_texto		;8149   ; escribe " b: "

; ----------------------------------------------------------------------
; DATOS texto_814c: Texto: " b: "
;   0x814c..0x8151  (5 bytes)
DATA_texto_814c:
	defb 020h,062h,03ah,020h,000h	; 814c

; ======================================================================
; CODIGO 0x8151..0x817e  (45 bytes)
; ======================================================================


	ld a,(0e2a8h)		;8151   ; p1 = control_b
	ld (0e204h),a		;8154   ; p1
	call v_escribe_de_lista		;8157   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
espera_empezar:
	ld a,005h		;815a   ; posicion = columna 6, fila 5
	ld e,a			;815c
	ld a,006h		;815d
	ld d,a			;815f
	ld (0b820h),de		;8160   ; posicion
	ld a,(0e2a6h)		;8164   ; si control_b = control_a...
	ld e,a			;8167
	ld a,(0e2a8h)		;8168   ; control b
	cp e			;816b
	jp nz,controles_buenos		;816c   ; si no, a controles_buenos
	ld a,(0e2a6h)		;816f   ; si control_a + control_b <> 0...
	ld hl,0e2a8h		;8172   ; control b
	ld c,(hl)			;8175
	add a,c			;8176
	or a			;8177
	jp z,controles_buenos		;8178   ; si no, a controles_buenos
	call v_escribe_texto		;817b   ; los dos ordenadores no; los dos el mismo mando, tampoco

; ----------------------------------------------------------------------
; DATOS texto_817e: Texto: " Cambia  controles "
;   0x817e..0x8192  (20 bytes)
DATA_texto_817e:
	defb 020h,043h,061h,06dh,062h,069h,061h,020h,020h,063h,06fh,06eh,074h,072h,06fh,06ch,065h,073h,020h,000h	; 817e   Cambia  controles .

; ======================================================================
; CODIGO 0x8192..0x819f  (13 bytes)
; ======================================================================


	jp mira_a		;8192
controles_buenos:
	ld a,(0e29ah)		;8195   ; si demo <> 0...
	or a			;8198
	jp z,ofrece_empezar		;8199   ; si no, a ofrece_empezar
	call v_escribe_texto		;819c   ; la demostracion no espera

; ----------------------------------------------------------------------
; DATOS texto_819f: Texto: "    DEMOSTRACION"
;   0x819f..0x81b0  (17 bytes)
DATA_texto_819f:
	defb 020h,020h,020h,020h,044h,045h,04dh,04fh,053h,054h,052h,041h,043h,049h,04fh,04eh,000h	; 819f      DEMOSTRACION.

; ======================================================================
; CODIGO 0x81b0..0x81bb  (11 bytes)
; ======================================================================


	ld a,0fah		;81b0   ; espera(a=250)
	call v_espera		;81b2
	jp pone_teclas_1		;81b5
ofrece_empezar:
	call v_escribe_texto		;81b8   ; escribe "S Comenzar partido"

; ----------------------------------------------------------------------
; DATOS texto_81bb: Texto: "S Comenzar partido"
;   0x81bb..0x81ce  (19 bytes)
DATA_texto_81bb:
	defb 053h,020h,043h,06fh,06dh,065h,06eh,07ah,061h,072h,020h,070h,061h,072h,074h,069h,064h,06fh,000h	; 81bb  S Comenzar partido.

; ======================================================================
; CODIGO 0x81ce..0x8293  (197 bytes)
; ======================================================================


	ld a,028h		;81ce   ; la S
	call v_tecla_pulsada		;81d0
	or a			;81d3
	jp nz,L_81DA		;81d4   ; si no, a 0x81DA
	jp empieza		;81d7
L_81DA:
	ld a,03fh		;81da   ; o RETURN
	call v_tecla_pulsada		;81dc
	or a			;81df
	jp nz,mira_a		;81e0   ; si no, a mira_a
	jp empieza		;81e3
mira_a:		; La A cambia el control del primero
	ld a,016h		;81e6   ; si tecla(22) = 0...
	call v_tecla_pulsada		;81e8
	or a			;81eb
	jp nz,mira_b		;81ec   ; si no, a mira_b
	ld a,(0e2d2h)		;81ef   ; si quien_a <> 0...
	or a			;81f2
	jp z,mira_b		;81f3   ; si no, a mira_b
	jp cambia_control_a		;81f6
mira_b:		; Y la B el del segundo
	ld a,017h		;81f9   ; si tecla(23) = 0...
	call v_tecla_pulsada		;81fb
	or a			;81fe
	jp nz,sigue_esperando		;81ff   ; si no, a sigue_esperando
	ld a,(0e2d4h)		;8202   ; si quien_b <> 0...
	or a			;8205
	jp z,sigue_esperando		;8206   ; si no, a sigue_esperando
	jp cambia_control_b		;8209
sigue_esperando:
	jp espera_empezar		;820c
cambia_control_a:
	call pitido_de_eleccion		;820f
	ld a,(0e2a6h)		;8212   ; control_a = control_a + 1
	ld c,001h		;8215
	add a,c			;8217
	ld (0e2a6h),a		;8218   ; control a
	ld a,(0e2a6h)		;821b   ; si control_a > 4...
	ld e,a			;821e
	ld a,004h		;821f
	cp e			;8221
	jp nc,apunta_control_a		;8222   ; si no, a apunta_control_a
	ld a,000h		;8225   ; control_a = 0
	ld (0e2a6h),a		;8227   ; control a
apunta_control_a:
	ld hl,0b96bh		;822a   ; [0xB96B + quien_a - 1] = control_a
	ld bc,(0e2d2h)		;822d   ; quien a
	add hl,bc			;8231
	ld bc,00001h		;8232
	xor a			;8235
	sbc hl,bc		;8236
	ex de,hl			;8238
	ld a,(0e2a6h)		;8239   ; control a
	ld (de),a			;823c
	jp suelta_la_tecla		;823d
cambia_control_b:
	call pitido_de_eleccion		;8240
	ld a,(0e2a8h)		;8243   ; control_b = control_b + 1
	ld c,001h		;8246
	add a,c			;8248
	ld (0e2a8h),a		;8249   ; control b
	ld a,(0e2a8h)		;824c   ; si control_b > 4...
	ld e,a			;824f
	ld a,004h		;8250
	cp e			;8252
	jp nc,apunta_control_b		;8253   ; si no, a apunta_control_b
	ld a,000h		;8256   ; control_b = 0
	ld (0e2a8h),a		;8258   ; control b
apunta_control_b:
	ld hl,0b96bh		;825b   ; [0xB96B + quien_b - 1] = control_b
	ld bc,(0e2d4h)		;825e   ; quien b
	add hl,bc			;8262
	ld bc,00001h		;8263
	xor a			;8266
	sbc hl,bc		;8267
	ex de,hl			;8269
	ld a,(0e2a8h)		;826a   ; control b
	ld (de),a			;826d
suelta_la_tecla:
	ld hl,0b81dh		;826e   ; si [tecla_n] <> 255...
	ld a,(hl)			;8271
	ld e,a			;8272
	ld a,0ffh		;8273
	cp e			;8275
	jp z,vuelve_a_ofrecer		;8276   ; si no, a vuelve_a_ofrecer
	jp suelta_la_tecla		;8279
vuelve_a_ofrecer:
	jp escribe_controles		;827c
partido_automatico:		; Los dos del ordenador: se puede ver o no
	ld hl,0b822h		;827f   ; [0xB822] = 0
	ex de,hl			;8282
	ld a,000h		;8283
	ld (de),a			;8285
	ld a,005h		;8286   ; posicion = columna 6, fila 5
	ld e,a			;8288
	ld a,006h		;8289
	ld d,a			;828b
	ld (0b820h),de		;828c   ; posicion
	call v_escribe_texto		;8290   ; escribe "partido  automatico"

; ----------------------------------------------------------------------
; DATOS texto_8293: Texto: "partido  automatico"
;   0x8293..0x82a7  (20 bytes)
DATA_texto_8293:
	defb 070h,061h,072h,074h,069h,064h,06fh,020h,020h,061h,075h,074h,06fh,06dh,061h,074h,069h,063h,06fh,000h	; 8293  partido  automatico.

; ======================================================================
; CODIGO 0x82a7..0x82bb  (20 bytes)
; ======================================================================


	ld hl,0b822h		;82a7   ; [0xB822] = 1
	ex de,hl			;82aa
	ld a,001h		;82ab
	ld (de),a			;82ad
	ld a,013h		;82ae   ; posicion = columna 7, fila 19
	ld e,a			;82b0
	ld a,007h		;82b1
	ld d,a			;82b3
	ld (0b820h),de		;82b4   ; posicion
	call v_escribe_texto		;82b8   ; escribe "ver partido ?  s/n"

; ----------------------------------------------------------------------
; DATOS texto_82bb: Texto: "ver partido ?  s/n"
;   0x82bb..0x82ce  (19 bytes)
DATA_texto_82bb:
	defb 076h,065h,072h,020h,070h,061h,072h,074h,069h,064h,06fh,020h,03fh,020h,020h,073h,02fh,06eh,000h	; 82bb  ver partido ?  s/n.

; ======================================================================
; CODIGO 0x82ce..0x8432  (356 bytes)
; ======================================================================


	call v_baja_linea		;82ce
suelta_primero:
	ld hl,0b81dh		;82d1   ; si [tecla_n] <> 255...
	ld a,(hl)			;82d4
	ld e,a			;82d5
	ld a,0ffh		;82d6
	cp e			;82d8
	jp z,ver_o_no		;82d9   ; si no, a ver_o_no
	jp suelta_primero		;82dc
ver_o_no:
	ld a,028h		;82df   ; si tecla(40) = 0...
	call v_tecla_pulsada		;82e1
	or a			;82e4
	jp nz,L_82EB		;82e5   ; si no, a 0x82EB
	jp pone_teclas_1		;82e8   ; la S: se ve
L_82EB:
	ld a,02eh		;82eb   ; si tecla(46) = 0...
	call v_tecla_pulsada		;82ed
	or a			;82f0
	jp nz,y_la_n		;82f1   ; si no, a y_la_n
	jp pone_teclas_1		;82f4   ; la Y
y_la_n:
	ld a,023h		;82f7   ; si tecla(35) <> 0...
	call v_tecla_pulsada		;82f9
	or a			;82fc
	jp z,no_se_ve		;82fd   ; si no, a no_se_ve
nada_aun:
	jp ver_o_no		;8300
no_se_ve:		; Se queda con el resultado del sorteo
	jp partido_acabado		;8303
empieza:		; Con los dos controles en ordenador, pregunta si se quiere ver
	ld a,(0e2a6h)		;8306   ; si control_a | control_b = 0...
	ld hl,0e2a8h		;8309   ; control b
	ld c,(hl)			;830c
	or c			;830d
	or a			;830e
	jp nz,pone_teclas_1		;830f   ; si no, a pone_teclas_1
	jp partido_automatico		;8312
pone_teclas_1:		; Copia las cinco teclas del control elegido
	ld hl,(0e2a6h)		;8315   ; si control_a <> 0...
	ld a,h			;8318
	or l			;8319
	jp z,si_es_ordenador_1		;831a   ; si no, a si_es_ordenador_1
	ld hl,0b83ah		;831d   ; copia 5 bytes de (control_a - 1) * 5 + 0xB826 a 0xB83A
	ex de,hl			;8320
	ld hl,(0e2a6h)		;8321   ; control a
	ld bc,00001h		;8324
	xor a			;8327
	sbc hl,bc		;8328
	ld bc,00005h		;832a
	call v_multiplica		;832d
	ld bc,0b826h		;8330   ; teclas control
	add hl,bc			;8333
	ld bc,00005h		;8334
	ldir		;8337
si_es_ordenador_1:
	ld hl,(0e2a6h)		;8339   ; si control_a = 0...
	ld a,h			;833c
	or l			;833d
	jp nz,pone_teclas_2		;833e   ; si no, a pone_teclas_2
	ld a,(0e296h)		;8341   ; con_maquina = con_maquina | 1
	ld c,001h		;8344
	or c			;8346
	ld (0e296h),a		;8347   ; con maquina
pone_teclas_2:
	ld hl,(0e2a8h)		;834a   ; si control_b <> 0...
	ld a,h			;834d
	or l			;834e
	jp z,si_es_ordenador_2		;834f   ; si no, a si_es_ordenador_2
	ld hl,0b83fh		;8352   ; copia 5 bytes de (control_b - 1) * 5 + 0xB826 a 0xB83F
	ex de,hl			;8355
	ld hl,(0e2a8h)		;8356   ; control b
	ld bc,00001h		;8359
	xor a			;835c
	sbc hl,bc		;835d
	ld bc,00005h		;835f
	call v_multiplica		;8362
	ld bc,0b826h		;8365   ; teclas control
	add hl,bc			;8368
	ld bc,00005h		;8369
	ldir		;836c
si_es_ordenador_2:
	ld hl,(0e2a8h)		;836e   ; si control_b = 0...
	ld a,h			;8371
	or l			;8372
	jp nz,reparte_camisetas		;8373   ; si no, a reparte_camisetas
	ld a,(0e296h)		;8376   ; con_maquina = con_maquina | 2
	ld c,002h		;8379
	or c			;837b
	ld (0e296h),a		;837c   ; con maquina
reparte_camisetas:		; Si los dos la llevan igual, el segundo se pone la otra
	ld hl,(0e29eh)		;837f   ; camiseta_a = [equipo_a + 0xB9DB]
	ld bc,0b9dbh		;8382   ; camisetas paises
	add hl,bc			;8385
	ld a,(hl)			;8386
	ld (0e2d6h),a		;8387   ; camiseta a
	ld hl,(0e29eh)		;838a   ; color_a = [equipo_a + 0xB9DB + 8]
	ld bc,0b9dbh		;838d   ; camisetas paises
	add hl,bc			;8390
	ld bc,00008h		;8391
	add hl,bc			;8394
	ld a,(hl)			;8395
	ld (0e2d8h),a		;8396   ; color a
	ld hl,(0e2a0h)		;8399   ; camiseta_b = [equipo_b + 0xB9DB]
	ld bc,0b9dbh		;839c   ; camisetas paises
	add hl,bc			;839f
	ld a,(hl)			;83a0
	ld (0e2dah),a		;83a1   ; camiseta b
	ld hl,(0e2a0h)		;83a4   ; color_b = [equipo_b + 0xB9DB + 8]
	ld bc,0b9dbh		;83a7   ; camisetas paises
	add hl,bc			;83aa
	ld bc,00008h		;83ab
	add hl,bc			;83ae
	ld a,(hl)			;83af
	ld (0e2dch),a		;83b0   ; color b
	ld a,(0e2d6h)		;83b3   ; si camiseta_b = camiseta_a...
	ld e,a			;83b6
	ld a,(0e2dah)		;83b7   ; camiseta b
	cp e			;83ba
	jp nz,banderas_y_colores		;83bb   ; si no, a banderas_y_colores
	ld hl,(0e2a0h)		;83be   ; camiseta_b = [equipo_b + 0xB9DB + 16]
	ld bc,0b9dbh		;83c1   ; camisetas paises
	add hl,bc			;83c4
	ld bc,00010h		;83c5
	add hl,bc			;83c8
	ld a,(hl)			;83c9
	ld (0e2dah),a		;83ca   ; camiseta b
	ld hl,(0e2a0h)		;83cd   ; color_b = [equipo_b + 0xB9DB + 24]
	ld bc,0b9dbh		;83d0   ; camisetas paises
	add hl,bc			;83d3
	ld bc,00018h		;83d4
	add hl,bc			;83d7
	ld a,(hl)			;83d8
	ld (0e2dch),a		;83d9   ; color b
banderas_y_colores:		; Las piezas del marcador
	ld hl,0480bh		;83dc   ; [0x480B + 128] = color_a + 34
	ld bc,00080h		;83df
	add hl,bc			;83e2
	ex de,hl			;83e3
	ld a,(0e2d8h)		;83e4   ; color a
	ld c,022h		;83e7
	add a,c			;83e9
	ld (de),a			;83ea
	ld hl,0480bh		;83eb   ; [0x480B + 132] = color_b + 34
	ld bc,00084h		;83ee
	add hl,bc			;83f1
	ex de,hl			;83f2
	ld a,(0e2dch)		;83f3   ; color b
	ld c,022h		;83f6
	add a,c			;83f8
	ld (de),a			;83f9
	ld hl,0480bh		;83fa   ; [0x480B + 136] = equipo_a + 39
	ld bc,00088h		;83fd
	add hl,bc			;8400
	ex de,hl			;8401
	ld a,(0e29eh)		;8402   ; equipo a
	ld c,027h		;8405
	add a,c			;8407
	ld (de),a			;8408
	ld hl,0480bh		;8409   ; [0x480B + 140] = equipo_b + 39
	ld bc,0008ch		;840c
	add hl,bc			;840f
	ex de,hl			;8410
	ld a,(0e2a0h)		;8411   ; equipo b
	ld c,027h		;8414
	add a,c			;8416
	ld (de),a			;8417
	ld a,(0e29ah)		;8418   ; si demo = 0...
	or a			;841b
	jp nz,pantalla_del_partido		;841c   ; si no, a pantalla_del_partido
	call v_borra_pantalla		;841f   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call recuadro_con_dos_banderas		;8422
	ld a,005h		;8425   ; posicion = columna 7, fila 5
	ld e,a			;8427
	ld a,007h		;8428
	ld d,a			;842a
	ld (0b820h),de		;842b   ; posicion
	call v_escribe_texto		;842f   ; escribe " tiempo de juego "

; ----------------------------------------------------------------------
; DATOS texto_8432: Texto: " tiempo de juego "
;   0x8432..0x8444  (18 bytes)
DATA_texto_8432:
	defb 020h,074h,069h,065h,06dh,070h,06fh,020h,064h,065h,020h,06ah,075h,065h,067h,06fh,020h,000h	; 8432   tiempo de juego .

; ======================================================================
; CODIGO 0x8444..0x85b2  (366 bytes)
; ======================================================================


	ld hl,0b822h		;8444   ; [0xB822] = 1
	ex de,hl			;8447
	ld a,001h		;8448
	ld (de),a			;844a
	ld a,00ah		;844b   ; posicion = columna 12, fila 10
	ld e,a			;844d
	ld a,00ch		;844e
	ld d,a			;8450
	ld (0b820h),de		;8451   ; posicion
	ld a,(0e29eh)		;8455   ; p1 = equipo_a
	ld (0e204h),a		;8458   ; p1
	ld hl,0bc6bh		;845b   ; p2 = 0xBC6B
	ld (0e206h),hl		;845e   ; p2
	ld hl,0000ah		;8461   ; p3 = 10
	ld (0e208h),hl		;8464   ; p3
	call v_escribe_de_lista		;8467   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld a,00dh		;846a   ; posicion = columna 12, fila 13
	ld e,a			;846c
	ld a,00ch		;846d
	ld d,a			;846f
	ld (0b820h),de		;8470   ; posicion
	ld a,(0e2a0h)		;8474   ; p1 = equipo_b
	ld (0e204h),a		;8477   ; p1
	call v_escribe_de_lista		;847a   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,00000h		;847d   ; lista = 0
	ld (0e2aah),hl		;8480   ; lista
	ld a,(0e292h)		;8483   ; i = minutos + minutos
	ld hl,0e292h		;8486   ; minutos
	ld c,(hl)			;8489
	add a,c			;848a
	ld (0e21eh),a		;848b   ; i
	ld a,05ah		;848e   ; ultimo = 90
	ld (0e2ach),a		;8490   ; ultimo
	ld a,002h		;8493   ; primero = 2
	ld (0e2aeh),a		;8495   ; primero
	call elige_de_lista		;8498   ; con el espacio pasa al siguiente y con RETURN se queda
	ld a,(0e21eh)		;849b   ; minutos = i / 2
	ld c,002h		;849e
	call v_divide_8		;84a0
	ld (0e292h),a		;84a3   ; minutos
pantalla_del_partido:
	call v_borra_pantalla		;84a6   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,00004h		;84a9   ; cual_pantalla = 4
	ld (0e294h),hl		;84ac   ; cual pantalla
	call pinta_pantalla		;84af   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld a,001h		;84b2   ; p1 = 1
	ld (0e204h),a		;84b4   ; p1
	call vacia_fuerza		;84b7
	ld a,002h		;84ba   ; p1 = 2
	ld (0e204h),a		;84bc   ; p1
	call vacia_fuerza		;84bf
	ld a,001h		;84c2   ; dificultad_p = 1
	ld (0e2deh),a		;84c4   ; dificultad p
	ld a,002h		;84c7   ; velocidad_p = 2
	ld (0e2e0h),a		;84c9   ; velocidad p
	call repinta_campo		;84cc   ; borra el texto que hubiera en medio, de fuera adentro
	ld a,(0e296h)		;84cf   ; los parametros
	ld (0e204h),a		;84d2   ; p1
	ld a,(0e2deh)		;84d5   ; p2 = dificultad_p
	ld (0e206h),a		;84d8   ; p2
	ld a,(0e29ch)		;84db   ; p3 = dificultad
	ld (0e208h),a		;84de   ; p3
	ld a,(0e2d6h)		;84e1   ; p4 = camiseta_a
	ld (0e20ah),a		;84e4   ; p4
	ld a,(0e2dah)		;84e7   ; p5 = camiseta_b
	ld (0e20ch),a		;84ea   ; p5
	ld a,(0e2a2h)		;84ed   ; ficha_i = no_repite_mando
	ld (0e21ch),a		;84f0   ; ficha i
	ld a,(0e29ah)		;84f3   ; p_demo = demo
	ld (0e220h),a		;84f6   ; p demo
	ld a,(0e29eh)		;84f9   ; p_equipo_a = equipo_a
	ld (0e222h),a		;84fc   ; p equipo a
	ld a,(0e2a0h)		;84ff   ; p_equipo_b = equipo_b
	ld (0e224h),a		;8502   ; p equipo b
	ld a,(0e2e0h)		;8505   ; meta_y = velocidad_p
	ld (0e22eh),a		;8508   ; meta y
	ld a,(0e2c2h)		;850b   ; p_saca = eliminatoria | es_la_final
	ld hl,0e2d0h		;850e   ; es la final
	ld c,(hl)			;8511
	or c			;8512
	ld (0e228h),a		;8513   ; p saca
	ld a,(0e292h)		;8516   ; k = minutos
	ld (0e22ah),a		;8519   ; k
	ld hl,0b822h		;851c   ; [0xB822] = 1
	ex de,hl			;851f
	ld a,001h		;8520
	ld (de),a			;8522
	ld hl,0e290h		;8523   ; las variables del partido, a cero
	ld bc,000c8h		;8526
	add hl,bc			;8529
	ld bc,0012ch		;852a
	call v_borra_memoria		;852d
	ld hl,0e164h		;8530   ; y las diez fichas
	ld bc,000a0h		;8533
	call v_borra_memoria		;8536
	call v_nada_1		;8539
	call partido		;853c
	ld a,(0e210h)		;853f   ; goles_a = p7
	ld (0e2bch),a		;8542   ; goles a
	ld a,(0e212h)		;8545   ; goles_b = p8
	ld (0e2beh),a		;8548   ; goles b
	ld a,(0e204h)		;854b   ; resultado = p1
	ld (0e2e2h),a		;854e   ; resultado
	call v_nada_2		;8551
partido_acabado:		; En una eliminatoria empatada gana el primero: pasa cuando se ha sorteado
	ld a,(0e2c2h)		;8554   ; si eliminatoria | es_la_final <> 0...
	ld hl,0e2d0h		;8557   ; es la final
	ld c,(hl)			;855a
	or c			;855b
	or a			;855c
	jp z,partido_finalizado		;855d   ; si no, a partido_finalizado
	ld a,(0e2bch)		;8560   ; si goles_b = goles_a...
	ld e,a			;8563
	ld a,(0e2beh)		;8564   ; goles b
	cp e			;8567
	jp nz,partido_finalizado		;8568   ; si no, a partido_finalizado
	ld a,(0e2bch)		;856b   ; goles_a = goles_a + 1
	ld c,001h		;856e
	add a,c			;8570
	ld (0e2bch),a		;8571   ; goles a
partido_finalizado:
	call v_borra_pantalla		;8574   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld hl,04719h		;8577   ; [0x4719 + 157] = equipo_a + 39
	ld bc,0009dh		;857a
	add hl,bc			;857d
	ex de,hl			;857e
	ld a,(0e29eh)		;857f   ; equipo a
	ld c,027h		;8582
	add a,c			;8584
	ld (de),a			;8585
	ld hl,04719h		;8586   ; [0x4719 + 173] = equipo_b + 39
	ld bc,000adh		;8589
	add hl,bc			;858c
	ex de,hl			;858d
	ld a,(0e2a0h)		;858e   ; equipo b
	ld c,027h		;8591
	add a,c			;8593
	ld (de),a			;8594
	ld hl,00002h		;8595   ; cual_pantalla = 2
	ld (0e294h),hl		;8598   ; cual pantalla
	call pinta_pantalla		;859b   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;859e   ; [0xB822] = 0
	ex de,hl			;85a1
	ld a,000h		;85a2
	ld (de),a			;85a4
	ld a,005h		;85a5   ; posicion = columna 6, fila 5
	ld e,a			;85a7
	ld a,006h		;85a8
	ld d,a			;85aa
	ld (0b820h),de		;85ab   ; posicion
	call v_escribe_texto		;85af   ; escribe "partido  finalizado"

; ----------------------------------------------------------------------
; DATOS texto_85b2: Texto: "partido  finalizado"
;   0x85b2..0x85c6  (20 bytes)
DATA_texto_85b2:
	defb 070h,061h,072h,074h,069h,064h,06fh,020h,020h,066h,069h,06eh,061h,06ch,069h,07ah,061h,064h,06fh,000h	; 85b2  partido  finalizado.

; ======================================================================
; CODIGO 0x85c6..0x85da  (20 bytes)
; ======================================================================


	ld hl,0b822h		;85c6   ; [0xB822] = 1
	ex de,hl			;85c9
	ld a,001h		;85ca
	ld (de),a			;85cc
	ld a,013h		;85cd   ; posicion = columna 8, fila 19
	ld e,a			;85cf
	ld a,008h		;85d0
	ld d,a			;85d2
	ld (0b820h),de		;85d3   ; posicion
	call v_escribe_texto		;85d7   ; escribe "Pulsa una tecla"

; ----------------------------------------------------------------------
; DATOS texto_85da: Texto: "Pulsa una tecla"
;   0x85da..0x85ea  (16 bytes)
DATA_texto_85da:
	defb 050h,075h,06ch,073h,061h,020h,075h,06eh,061h,020h,074h,065h,063h,06ch,061h,000h	; 85da  Pulsa una tecla.

; ======================================================================
; CODIGO 0x85ea..0x8613  (41 bytes)
; ======================================================================


	ld hl,0b823h		;85ea   ; [0xB823] = 5
	ex de,hl			;85ed
	ld a,005h		;85ee
	ld (de),a			;85f0
	ld a,00ah		;85f1   ; posicion = columna 12, fila 10
	ld e,a			;85f3
	ld a,00ch		;85f4
	ld d,a			;85f6
	ld (0b820h),de		;85f7   ; posicion
	ld a,(0e29eh)		;85fb   ; p1 = equipo_a
	ld (0e204h),a		;85fe   ; p1
	ld hl,0bc6bh		;8601   ; p2 = 0xBC6B
	ld (0e206h),hl		;8604   ; p2
	ld hl,0000ah		;8607   ; p3 = 10
	ld (0e208h),hl		;860a   ; p3
	call v_escribe_de_lista		;860d   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	call v_escribe_texto		;8610   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_8613: 1 espacio, para borrar
;   0x8613..0x8615  (2 bytes)
DATA_texto_8613:
	defb 020h,000h	; 8613

; ======================================================================
; CODIGO 0x8615..0x8631  (28 bytes)
; ======================================================================


	ld a,(0e2bch)		;8615   ; escribe_byte(a=goles_a)
	call v_escribe_byte		;8618
	ld a,00dh		;861b   ; posicion = columna 12, fila 13
	ld e,a			;861d
	ld a,00ch		;861e
	ld d,a			;8620
	ld (0b820h),de		;8621   ; posicion
	ld a,(0e2a0h)		;8625   ; p1 = equipo_b
	ld (0e204h),a		;8628   ; p1
	call v_escribe_de_lista		;862b   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
	call v_escribe_texto		;862e   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_8631: 1 espacio, para borrar
;   0x8631..0x8633  (2 bytes)
DATA_texto_8631:
	defb 020h,000h	; 8631

; ======================================================================
; CODIGO 0x8633..0x8bd0  (1437 bytes)
; ======================================================================


	ld a,(0e2beh)		;8633   ; escribe_byte(a=goles_b)
	call v_escribe_byte		;8636
	call repone_banderas		;8639   ; los ocho huecos, con las ocho banderas
	ld a,(0e29ah)		;863c   ; si demo = 0...
	or a			;863f
	jp nz,espera_y_vuelve		;8640   ; si no, a espera_y_vuelve
	ld a,000h		;8643   ; espera(a=0)
	call v_espera		;8645
	ret			;8648
espera_y_vuelve:
	ld a,0ffh		;8649   ; espera(a=255)
	call v_espera		;864b
	ret			;864e
pinta_fuerza:		; p1 = el equipo, p3 = cuanta. La barra del lado izquierdo
	ld a,(0e208h)		;864f   ; si p3 = 0...
	or a			;8652
	jp nz,barra_llena		;8653   ; si no, a barra_llena
	jp vacia_fuerza		;8656
barra_llena:
	ld hl,(0e2d8h)		;8659   ; pieza = color_a + 48
	ld bc,00030h		;865c
	add hl,bc			;865f
	ld (0e2e4h),hl		;8660   ; pieza
	ld a,(0e22ah)		;8663   ; la del equipo que juega abajo al descanso
	ld hl,0e22ah		;8666   ; k
	ld c,(hl)			;8669
	add a,c			;866a
	ld hl,0e22ah		;866b   ; k
	ld c,(hl)			;866e
	add a,c			;866f
	ld hl,0e204h		;8670   ; p1
	ld c,(hl)			;8673
	xor c			;8674
	ld e,a			;8675
	ld a,002h		;8676
	cp e			;8678
	jp nz,alto_de_la_barra		;8679   ; si no, a alto_de_la_barra
	ld hl,(0e2dch)		;867c   ; pieza = color_b + 48
	ld bc,00030h		;867f
	add hl,bc			;8682
	ld (0e2e4h),hl		;8683   ; pieza
alto_de_la_barra:
	ld hl,00001h		;8686   ; repite = 1
	ld (0e2e6h),hl		;8689   ; repite
	ld hl,00048h		;868c   ; pieza_y = 72 - p3 - p3 - p3 - p3
	ld bc,(0e208h)		;868f   ; p3
	xor a			;8693
	sbc hl,bc		;8694
	ld bc,(0e208h)		;8696   ; p3
	xor a			;869a
	sbc hl,bc		;869b
	ld bc,(0e208h)		;869d   ; p3
	xor a			;86a1
	sbc hl,bc		;86a2
	ld bc,(0e208h)		;86a4   ; p3
	xor a			;86a8
	sbc hl,bc		;86a9
	ld (0e2e8h),hl		;86ab   ; pieza y
	jp barra_en_su_sitio		;86ae
vacia_fuerza:
	ld hl,00014h		;86b1   ; pieza = 20
	ld (0e2e4h),hl		;86b4   ; pieza
	ld hl,00007h		;86b7   ; repite = 7
	ld (0e2e6h),hl		;86ba   ; repite
	ld hl,00010h		;86bd   ; pieza_y = 16
	ld (0e2e8h),hl		;86c0   ; pieza y
barra_en_su_sitio:
	ld hl,00080h		;86c3   ; hacia_la_derecha = 128
	ld (0e2eah),hl		;86c6   ; hacia la derecha
	ld a,(0e204h)		;86c9   ; si p1 = 1...
	ld e,a			;86cc
	ld a,001h		;86cd
	cp e			;86cf
	jp nz,tablas_de_piezas		;86d0   ; si no, a tablas_de_piezas
	ld hl,(0e2e8h)		;86d3   ; la del segundo, mas abajo
	ld bc,00040h		;86d6
	add hl,bc			;86d9
	ld (0e2e8h),hl		;86da   ; pieza y
tablas_de_piezas:
	ld hl,04f8dh		;86dd   ; piezas_datos = 0x4F8D
	ld (0e2ech),hl		;86e0   ; piezas datos
	ld hl,04f23h		;86e3   ; piezas_tabla = 0x4F23
	ld (0e2eeh),hl		;86e6   ; piezas tabla
	ld hl,00002h		;86e9   ; pieza_x = 2
	ld (0e2f0h),hl		;86ec   ; pieza x
	jp repite_pieza		;86ef
pinta_pantalla:		; La de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	call v_apaga_pantalla		;86f2
	ld hl,04bd7h		;86f5   ; lista_piezas = [0x4BD7 + cual_pantalla] + 0x4719
	ld bc,(0e294h)		;86f8   ; cual pantalla
	add hl,bc			;86fc
	ld a,(hl)			;86fd
	inc hl			;86fe
	ld h,(hl)			;86ff
	ld l,a			;8700
	ld bc,04719h		;8701   ; pantalla portada
	add hl,bc			;8704
	ld (0e2f2h),hl		;8705   ; lista piezas
	ld hl,04f8dh		;8708   ; piezas_datos = 0x4F8D
	ld (0e2ech),hl		;870b   ; piezas datos
	ld hl,04f23h		;870e   ; piezas_tabla = 0x4F23
	ld (0e2eeh),hl		;8711   ; piezas tabla
	call siguiente_de_la_lista		;8714
	call v_enciende_pantalla		;8717
	ret			;871a
siguiente_de_la_lista:
	ld hl,(0e2f2h)		;871b   ; pieza = [lista_piezas].b
	ld l,(hl)			;871e
	ld h,000h		;871f
	ld (0e2e4h),hl		;8721   ; pieza
	ld hl,(0e2f2h)		;8724   ; pieza_y = [lista_piezas + 1].b
	ld bc,00001h		;8727
	add hl,bc			;872a
	ld l,(hl)			;872b
	ld h,000h		;872c
	ld (0e2e8h),hl		;872e   ; pieza y
	ld hl,(0e2f2h)		;8731   ; pieza_x = [lista_piezas + 2].b
	ld bc,00002h		;8734
	add hl,bc			;8737
	ld l,(hl)			;8738
	ld h,000h		;8739
	ld (0e2f0h),hl		;873b   ; pieza x
	ld hl,(0e2f2h)		;873e   ; hacia_la_derecha = [lista_piezas + 3].b
	ld bc,00003h		;8741
	add hl,bc			;8744
	ld l,(hl)			;8745
	ld h,000h		;8746
	ld (0e2eah),hl		;8748   ; hacia la derecha
	ld hl,(0e2e4h)		;874b   ; si pieza = 255...
	ex de,hl			;874e
	ld hl,000ffh		;874f
	xor a			;8752
	sbc hl,de		;8753
	jp nz,cuantas_veces		;8755   ; si no, a cuantas_veces
	ret			;8758
cuantas_veces:		; El bit 7 dice hacia donde se repite
	ld hl,(0e2eah)		;8759   ; repite = hacia_la_derecha
	ld (0e2e6h),hl		;875c   ; repite
	ld hl,(0e2eah)		;875f   ; si hacia_la_derecha > 128...
	ex de,hl			;8762
	ld hl,00080h		;8763
	xor a			;8766
	sbc hl,de		;8767
	jp nc,ya_esta_repite		;8769   ; si no, a ya_esta_repite
	ld hl,(0e2eah)		;876c   ; repite = hacia_la_derecha - 128
	ld bc,00080h		;876f
	xor a			;8772
	sbc hl,bc		;8773
	ld (0e2e6h),hl		;8775   ; repite
ya_esta_repite:
	ld hl,(0e2eah)		;8778   ; hacia_la_derecha = hacia_la_derecha - repite
	ld bc,(0e2e6h)		;877b   ; repite
	xor a			;877f
	sbc hl,bc		;8780
	ld (0e2eah),hl		;8782   ; hacia la derecha
	ld hl,(0e2e6h)		;8785   ; si repite > 0...
	ex de,hl			;8788
	ld hl,00000h		;8789
	xor a			;878c
	sbc hl,de		;878d
	jp nc,va_suelta		;878f   ; si no, a va_suelta
	call repite_pieza		;8792
	jp otra_de_la_lista		;8795
va_suelta:
	call pinta_pieza		;8798
otra_de_la_lista:
	ld hl,(0e2f2h)		;879b   ; lista_piezas = lista_piezas + 4
	ld bc,00004h		;879e
	add hl,bc			;87a1
	ld (0e2f2h),hl		;87a2   ; lista piezas
	jp siguiente_de_la_lista		;87a5
repite_pieza:
	ld hl,00001h		;87a8   ; p8 = 1
	ld (0e212h),hl		;87ab   ; p8
	ld hl,(0e2e6h)		;87ae   ; vE246 = repite + 1
	inc hl			;87b1
	ld (0e246h),hl		;87b2
otra_vez:
	call pinta_pieza		;87b5
	ld hl,(0e2eah)		;87b8   ; si hacia_la_derecha = 0...
	ex de,hl			;87bb
	ld hl,00000h		;87bc
	xor a			;87bf
	sbc hl,de		;87c0
	jp nz,o_hacia_abajo		;87c2   ; si no, a o_hacia_abajo
	ld hl,(0e2f0h)		;87c5   ; a la derecha: su ancho
	ld bc,(0e20eh)		;87c8   ; p6
	add hl,bc			;87cc
	ld (0e2f0h),hl		;87cd   ; pieza x
	ld a,003h		;87d0   ; otra comparacion fija que siempre se cumple: el ancho va en caracteres de ocho puntos y la columna de cuatro en cuatro
	ld e,a			;87d2
	ld a,001h		;87d3
	cp e			;87d5
	jp nc,o_hacia_abajo		;87d6   ; si no, a o_hacia_abajo
	ld hl,(0e2f0h)		;87d9   ; pieza_x = pieza_x + p6
	ld bc,(0e20eh)		;87dc   ; p6
	add hl,bc			;87e0
	ld (0e2f0h),hl		;87e1   ; pieza x
o_hacia_abajo:
	ld hl,(0e2eah)		;87e4   ; si hacia_la_derecha = 128...
	ex de,hl			;87e7
	ld hl,00080h		;87e8
	xor a			;87eb
	sbc hl,de		;87ec
	jp nz,cuenta_repeticion		;87ee   ; si no, a cuenta_repeticion
	ld hl,(0e2e8h)		;87f1   ; pieza_y = pieza_y + p5
	ld bc,(0e20ch)		;87f4   ; p5
	add hl,bc			;87f8
	ld (0e2e8h),hl		;87f9   ; pieza y
cuenta_repeticion:
	ld hl,(0e212h)		;87fc   ; p8 = p8 + 1
	inc hl			;87ff
	ld (0e212h),hl		;8800   ; p8
	ld de,(0e246h)		;8803   ; si p8 >= vE246...
	xor a			;8807
	sbc hl,de		;8808
	jp c,otra_vez		;880a   ; si no, a otra_vez
	ret			;880d
pinta_pieza:
	ld a,001h		;880e   ; se_pinta = 1
	ld (0e2f4h),a		;8810   ; se pinta
pinta_o_borra:		; Con se_pinta a 0, la borra
	ld hl,(0e2e4h)		;8813   ; pieza_dir = [pieza + pieza + piezas_tabla]
	ld bc,(0e2e4h)		;8816   ; pieza
	add hl,bc			;881a
	ld bc,(0e2eeh)		;881b   ; piezas tabla
	add hl,bc			;881f
	ld a,(hl)			;8820
	inc hl			;8821
	ld h,(hl)			;8822
	ld l,a			;8823
	ld (0e2f6h),hl		;8824   ; pieza dir
	ld hl,(0e2f6h)		;8827   ; pieza_dir = pieza_dir + piezas_datos
	ld bc,(0e2ech)		;882a   ; piezas datos
	add hl,bc			;882e
	ld (0e2f6h),hl		;882f   ; pieza dir
	ld hl,0e204h		;8832   ; [0xE204] = pieza_y
	ex de,hl			;8835
	ld a,(0e2e8h)		;8836   ; pieza y
	ld (de),a			;8839
	ld hl,0e204h		;883a   ; [0xE204 + 1] = pieza_x
	ld bc,00001h		;883d
	add hl,bc			;8840
	ex de,hl			;8841
	ld a,(0e2f0h)		;8842   ; pieza x
	ld (de),a			;8845
	ld hl,(0e2f6h)		;8846   ; p5 = [pieza_dir].b
	ld l,(hl)			;8849
	ld h,000h		;884a
	ld (0e20ch),hl		;884c   ; p5
	ld hl,(0e2f6h)		;884f   ; p6 = [pieza_dir + 1].b
	ld bc,00001h		;8852
	add hl,bc			;8855
	ld l,(hl)			;8856
	ld h,000h		;8857
	ld (0e20eh),hl		;8859   ; p6
	ld hl,(0e2f6h)		;885c   ; p2 = pieza_dir + 2
	ld bc,00002h		;885f
	add hl,bc			;8862
	ld (0e206h),hl		;8863   ; p2
	ld a,(0e2f4h)		;8866   ; si se_pinta <> 1...
	ld e,a			;8869
	ld a,001h		;886a
	cp e			;886c
	jp z,la_pinta		;886d   ; si no, a la_pinta
	ld hl,(0e20eh)		;8870   ; p6 = p6 & 31
	ld bc,0001fh		;8873
	ld a,b			;8876
	and h			;8877
	ld h,a			;8878
	ld a,c			;8879
	and l			;887a
	ld l,a			;887b
	ld (0e20eh),hl		;887c   ; p6
	call v_borra_pieza		;887f   ; p1 = linea y columna, p5 lineas, p6 bytes de ancho: llena de ceros
	ret			;8882
la_pinta:
	call v_pinta_puntos		;8883   ; p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
	ret			;8886
lee_mandos:		; p1 = donde estan sus cinco teclas. Vuelve con la accion en p1 y las direcciones en p2
	ld hl,(0e204h)		;8887   ; un 255 de primera tecla quiere decir otro mando:
	ld a,(hl)			;888a
	ld e,a			;888b
	ld a,0ffh		;888c
	cp e			;888e
	jp nz,lee_cinco_teclas		;888f   ; si no, a lee_cinco_teclas
	ld bc,000dfh		;8892   ; lee el puerto 0xDF y sus cinco bits, que es donde el Spectrum tiene el joystick Kempston. En el MSX no hay nada ahi y ningun control empieza por 255
	in a,(c)		;8895
	ld c,00fh		;8897
	and c			;8899
	ld (0e206h),a		;889a   ; p2
	ld bc,000dfh		;889d   ; p1 = (puerto(223) & 16) / 16
	in a,(c)		;88a0
	ld c,010h		;88a2
	and c			;88a4
	ld c,010h		;88a5
	call v_divide_8		;88a7
	ld (0e204h),a		;88aa   ; p1
	ret			;88ad
lee_cinco_teclas:
	ld hl,(0e204h)		;88ae   ; cinco_teclas = p1
	ld (0e2f8h),hl		;88b1   ; cinco teclas
	ld hl,00000h		;88b4   ; p1 = 0
	ld (0e204h),hl		;88b7   ; p1
	ld hl,00000h		;88ba   ; p2 = 0
	ld (0e206h),hl		;88bd   ; p2
	ld hl,(0e2f8h)		;88c0   ; t_accion = [cinco_teclas]
	ld a,(hl)			;88c3
	ld (0e2fah),a		;88c4   ; t accion
	ld hl,(0e2f8h)		;88c7   ; t_arriba = [cinco_teclas + 1]
	ld bc,00001h		;88ca
	add hl,bc			;88cd
	ld a,(hl)			;88ce
	ld (0e2fch),a		;88cf   ; t arriba
	ld hl,(0e2f8h)		;88d2   ; t_abajo = [cinco_teclas + 2]
	ld bc,00002h		;88d5
	add hl,bc			;88d8
	ld a,(hl)			;88d9
	ld (0e2feh),a		;88da   ; t abajo
	ld hl,(0e2f8h)		;88dd   ; t_izquierda = [cinco_teclas + 3]
	ld bc,00003h		;88e0
	add hl,bc			;88e3
	ld a,(hl)			;88e4
	ld (0e300h),a		;88e5   ; t izquierda
	ld hl,(0e2f8h)		;88e8   ; t_derecha = [cinco_teclas + 4]
	ld bc,00004h		;88eb
	add hl,bc			;88ee
	ld a,(hl)			;88ef
	ld (0e302h),a		;88f0   ; t derecha
	ld a,(0e2fah)		;88f3   ; si tecla(t_accion) = 0...
	call v_tecla_pulsada		;88f6
	or a			;88f9
	jp nz,mira_arriba		;88fa   ; si no, a mira_arriba
	ld a,001h		;88fd   ; p1 = 1
	ld (0e204h),a		;88ff   ; p1
mira_arriba:
	ld a,(0e2fch)		;8902   ; si tecla(t_arriba) = 0...
	call v_tecla_pulsada		;8905
	or a			;8908
	jp nz,mira_abajo		;8909   ; si no, a mira_abajo
	ld a,(0e206h)		;890c   ; p2 = p2 | 8
	ld c,008h		;890f
	or c			;8911
	ld (0e206h),a		;8912   ; p2
mira_abajo:
	ld a,(0e2feh)		;8915   ; si tecla(t_abajo) = 0...
	call v_tecla_pulsada		;8918
	or a			;891b
	jp nz,mira_izquierda		;891c   ; si no, a mira_izquierda
	ld a,(0e206h)		;891f   ; p2 = p2 | 4
	ld c,004h		;8922
	or c			;8924
	ld (0e206h),a		;8925   ; p2
mira_izquierda:
	ld a,(0e300h)		;8928   ; si tecla(t_izquierda) = 0...
	call v_tecla_pulsada		;892b
	or a			;892e
	jp nz,mira_derecha		;892f   ; si no, a mira_derecha
	ld a,(0e206h)		;8932   ; p2 = p2 | 2
	ld c,002h		;8935
	or c			;8937
	ld (0e206h),a		;8938   ; p2
mira_derecha:
	ld a,(0e302h)		;893b   ; si tecla(t_derecha) = 0...
	call v_tecla_pulsada		;893e
	or a			;8941
	jp nz,ya_leidas		;8942   ; si no, a ya_leidas
	ld a,(0e206h)		;8945   ; p2 = p2 | 1
	ld c,001h		;8948
	or c			;894a
	ld (0e206h),a		;894b   ; p2
ya_leidas:
	ret			;894e
coloca_saque:		; p6 = que saque. Pone a los diez en su sitio (0x4000: 32 bytes por saque) y dice donde va el balon
	ld a,(0e20eh)		;894f   ; saque_n = p6
	ld (0e304h),a		;8952   ; saque n
	ld hl,(0e20eh)		;8955   ; p2 = (p6 - 1) * 32 + 0x4000
	ld bc,00001h		;8958
	xor a			;895b
	sbc hl,bc		;895c
	ld bc,00020h		;895e
	call v_multiplica		;8961
	ld bc,04000h		;8964   ; formaciones
	add hl,bc			;8967
	ld (0e206h),hl		;8968   ; p2
	ld hl,(0e206h)		;896b   ; j = p2 + 30
	ld bc,0001eh		;896e
	add hl,bc			;8971
	ld (0e218h),hl		;8972   ; j
	ld hl,0e164h		;8975   ; p1 = 0xE164
	ld (0e204h),hl		;8978   ; p1
	ld a,00ch		;897b   ; p7 = 12
	ld (0e210h),a		;897d   ; p7
	ld a,008h		;8980   ; mira_a = 8
	ld (0e306h),a		;8982   ; mira a
	ld hl,00000h		;8985   ; i = 0
	ld (0e21eh),hl		;8988   ; i
	ld hl,00001h		;898b   ; fin_i = 1 + 1
	inc hl			;898e
	ld (0e252h),hl		;898f   ; fin i
coloca_equipo:
	ld hl,00001h		;8992   ; num = 1
	ld (0e216h),hl		;8995   ; num
	ld hl,00005h		;8998   ; fin_num = 5 + 1
	inc hl			;899b
	ld (0e24ah),hl		;899c   ; fin num
coloca_jugador:
	ld hl,00000h		;899f   ; p9 = 0
	ld (0e214h),hl		;89a2   ; p9
	ld hl,(0e218h)		;89a5   ; si num <> [j + i]...
	ld bc,(0e21eh)		;89a8   ; i
	add hl,bc			;89ac
	ld a,(hl)			;89ad
	ld e,a			;89ae
	ld a,(0e216h)		;89af   ; num
	cp e			;89b2
	jp z,en_su_sitio		;89b3   ; si no, a en_su_sitio
	ld hl,(0e216h)		;89b6   ; el que no saca se mueve un poco al azar
	ld bc,(0e216h)		;89b9   ; num
	add hl,bc			;89bd
	ld (0e214h),hl		;89be   ; p9
	call v_azar		;89c1   ; p9 = azar & p9 - num
	ld bc,(0e214h)		;89c4   ; p9
	ld a,b			;89c8
	and h			;89c9
	ld h,a			;89ca
	ld a,c			;89cb
	and l			;89cc
	ld l,a			;89cd
	ld bc,(0e216h)		;89ce   ; num
	xor a			;89d2
	sbc hl,bc		;89d3
	ld (0e214h),hl		;89d5   ; p9
en_su_sitio:
	ld hl,(0e204h)		;89d8   ; [p1].w = [p2] + p9
	ex de,hl			;89db
	ld hl,(0e206h)		;89dc   ; p2
	ld a,(hl)			;89df
	inc hl			;89e0
	ld h,(hl)			;89e1
	ld l,a			;89e2
	ld bc,(0e214h)		;89e3   ; p9
	add hl,bc			;89e7
	call v_guarda_palabra		;89e8
	ld hl,(0e204h)		;89eb   ; [p1 + 2] = [p2 + 2] + p9
	ld bc,00002h		;89ee
	add hl,bc			;89f1
	ex de,hl			;89f2
	ld hl,(0e206h)		;89f3   ; p2
	ld bc,00002h		;89f6
	add hl,bc			;89f9
	ld a,(hl)			;89fa
	ld hl,0e214h		;89fb   ; p9
	ld c,(hl)			;89fe
	add a,c			;89ff
	ld (de),a			;8a00
	inc de			;8a01   ; [p1 + 2+1] = 14
	ld a,00eh		;8a02
	ld (de),a			;8a04
	inc de			;8a05   ; [p1 + 2+1+1] = p4
	ld a,(0e20ah)		;8a06   ; p4
	ld (de),a			;8a09
	inc de			;8a0a   ; [p1 + 2+1+1+1] = mira_a
	ld a,(0e306h)		;8a0b   ; mira a
	ld (de),a			;8a0e
	inc de			;8a0f   ; [p1 + 2+1+1+1+1] = p7
	ld a,(0e210h)		;8a10   ; p7
	ld (de),a			;8a13
	ld hl,(0e204h)		;8a14   ; p1 = p1 + 16
	ld bc,00010h		;8a17
	add hl,bc			;8a1a
	ld (0e204h),hl		;8a1b   ; p1
	ld hl,(0e206h)		;8a1e   ; p2 = p2 + 3
	ld bc,00003h		;8a21
	add hl,bc			;8a24
	ld (0e206h),hl		;8a25   ; p2
	ld hl,(0e216h)		;8a28   ; num = num + 1
	inc hl			;8a2b
	ld (0e216h),hl		;8a2c   ; num
	ld de,(0e24ah)		;8a2f   ; si num >= fin_num...
	xor a			;8a33
	sbc hl,de		;8a34
	jp c,coloca_jugador		;8a36   ; si no, a coloca_jugador
	ld a,08ch		;8a39   ; p7 = 140
	ld (0e210h),a		;8a3b   ; p7
	ld a,004h		;8a3e   ; mira_a = 4
	ld (0e306h),a		;8a40   ; mira a
	ld a,080h		;8a43   ; p4 = 128 | p5
	ld hl,0e20ch		;8a45   ; p5
	ld c,(hl)			;8a48
	or c			;8a49
	ld (0e20ah),a		;8a4a   ; p4
	ld hl,(0e21eh)		;8a4d   ; i = i + 1
	inc hl			;8a50
	ld (0e21eh),hl		;8a51   ; i
	ld de,(0e252h)		;8a54   ; si i >= fin_i...
	xor a			;8a58
	sbc hl,de		;8a59
	jp c,coloca_equipo		;8a5b   ; si no, a coloca_equipo
	ld hl,0e164h		;8a5e   ; p1 = 0xE164
	ld (0e204h),hl		;8a61   ; p1
	ld a,001h		;8a64   ; num = 1
	ld (0e216h),a		;8a66   ; num
	ld a,00ah		;8a69   ; fin_num = 10
	ld (0e24ah),a		;8a6b   ; fin num
sin_accion:
	ld hl,(0e204h)		;8a6e   ; [p1 + 7] = 0
	ld bc,00007h		;8a71
	add hl,bc			;8a74
	ex de,hl			;8a75
	ld a,000h		;8a76
	ld (de),a			;8a78
	inc de			;8a79   ; [p1 + 7+1] = 0
	ld a,000h		;8a7a
	ld (de),a			;8a7c
	inc de			;8a7d   ; [p1 + 7+1+1] = 0
	ld a,000h		;8a7e
	ld (de),a			;8a80
	ld hl,(0e204h)		;8a81   ; p1 = p1 + 16
	ld bc,00010h		;8a84
	add hl,bc			;8a87
	ld (0e204h),hl		;8a88   ; p1
	ld hl,0e216h		;8a8b   ; num = num + 1
	inc (hl)			;8a8e
	ld a,(0e24ah)		;8a8f   ; si fin_num < num...
	cp (hl)			;8a92
	jp nc,sin_accion		;8a93   ; si no, a sin_accion
	ld a,000h		;8a96   ; p_puerta = 0
	ld (0e226h),a		;8a98   ; p puerta
	ld a,(0e304h)		;8a9b   ; si saque_n - 4 <= 1...
	ld c,004h		;8a9e
	sub c			;8aa0
	ld e,a			;8aa1
	ld a,001h		;8aa2
	cp e			;8aa4
	jp c,corner_del_otro		;8aa5   ; si no, a corner_del_otro
	ld a,001h		;8aa8   ; p_puerta = 1
	ld (0e226h),a		;8aaa   ; p puerta
corner_del_otro:
	ld a,(0e304h)		;8aad   ; si saque_n - 16 <= 1...
	ld c,010h		;8ab0
	sub c			;8ab2
	ld e,a			;8ab3
	ld a,001h		;8ab4
	cp e			;8ab6
	jp c,quien_saca		;8ab7   ; si no, a quien_saca
	ld a,001h		;8aba   ; p_puerta = 1
	ld (0e226h),a		;8abc   ; p puerta
quien_saca:		; Los 14 primeros saques son del equipo 2; los otros 14, del 1
	ld a,002h		;8abf   ; p_saca = 2
	ld (0e228h),a		;8ac1   ; p saca
	ld a,(0e304h)		;8ac4   ; si saque_n > 14...
	ld e,a			;8ac7
	ld a,00eh		;8ac8
	cp e			;8aca
	jp nc,que_clase_de_saque		;8acb   ; si no, a que_clase_de_saque
	ld a,(0e304h)		;8ace   ; saque_n = saque_n - 14
	ld c,00eh		;8ad1
	sub c			;8ad3
	ld (0e304h),a		;8ad4   ; saque n
	ld a,001h		;8ad7   ; p_saca = 1
	ld (0e228h),a		;8ad9   ; p saca
que_clase_de_saque:
	ld a,000h		;8adc   ; p7 = 0
	ld (0e210h),a		;8ade   ; p7
	ld a,(0e304h)		;8ae1   ; si saque_n = 1...
	ld e,a			;8ae4
	ld a,001h		;8ae5
	cp e			;8ae7
	jp nz,es_penalti_o_no		;8ae8   ; si no, a es_penalti_o_no
	ld a,003h		;8aeb   ; p7 = 3 - p_saca
	ld hl,0e228h		;8aed   ; p saca
	ld c,(hl)			;8af0
	sub c			;8af1
	ld (0e210h),a		;8af2   ; p7
es_penalti_o_no:
	ld a,000h		;8af5   ; p_penalti = 0
	ld (0e234h),a		;8af7   ; p penalti
	ld a,(0e304h)		;8afa   ; si saque_n = 10...
	ld e,a			;8afd
	ld a,00ah		;8afe
	cp e			;8b00
	jp nz,es_banda_o_no		;8b01   ; si no, a es_banda_o_no
	ld a,003h		;8b04   ; p_penalti = 3 - p_saca
	ld hl,0e228h		;8b06   ; p saca
	ld c,(hl)			;8b09
	sub c			;8b0a
	ld (0e234h),a		;8b0b   ; p penalti
es_banda_o_no:
	ld a,000h		;8b0e   ; p6 = 0
	ld (0e20eh),a		;8b10   ; p6
	ld a,(0e304h)		;8b13   ; si saque_n - 6 <= 3...
	ld c,006h		;8b16
	sub c			;8b18
	ld e,a			;8b19
	ld a,003h		;8b1a
	cp e			;8b1c
	jp c,pone_al_que_saca		;8b1d   ; si no, a pone_al_que_saca
	ld a,001h		;8b20   ; p6 = 1
	ld (0e20eh),a		;8b22   ; p6
	ld a,(0e304h)		;8b25   ; si saque_n & 1 <> 0...
	ld c,001h		;8b28
	and c			;8b2a
	or a			;8b2b
	jp z,pone_al_que_saca		;8b2c   ; si no, a pone_al_que_saca
	ld a,002h		;8b2f   ; p6 = 2
	ld (0e20eh),a		;8b31   ; p6
pone_al_que_saca:		; El balon, a los pies del que saca
	ld a,(0e20eh)		;8b34   ; si p6 = 0...
	or a			;8b37
	jp nz,busca_al_que_saca		;8b38   ; si no, a busca_al_que_saca
	ret			;8b3b
busca_al_que_saca:
	ld hl,0e164h		;8b3c   ; i = 0xE164
	ld (0e21eh),hl		;8b3f   ; i
	ld hl,(0e206h)		;8b42   ; num = [p2]
	ld a,(hl)			;8b45
	ld (0e216h),a		;8b46   ; num
	ld a,(0e228h)		;8b49   ; si p_saca = 2...
	ld e,a			;8b4c
	ld a,002h		;8b4d
	cp e			;8b4f
	jp nz,apunta_al_que_saca		;8b50   ; si no, a apunta_al_que_saca
	ld hl,0e1b4h		;8b53   ; i = 0xE1B4
	ld (0e21eh),hl		;8b56   ; i
	ld hl,(0e206h)		;8b59   ; num = [p2 + 1]
	ld bc,00001h		;8b5c
	add hl,bc			;8b5f
	ld a,(hl)			;8b60
	ld (0e216h),a		;8b61   ; num
apunta_al_que_saca:
	ld hl,(0e216h)		;8b64   ; p1 = (num - 1) * 16 + i
	ld bc,00001h		;8b67
	xor a			;8b6a
	sbc hl,bc		;8b6b
	ld bc,00010h		;8b6d
	call v_multiplica		;8b70
	ld bc,(0e21eh)		;8b73   ; i
	add hl,bc			;8b77
	ld (0e204h),hl		;8b78   ; p1
	ld hl,(0e204h)		;8b7b   ; [p1].w = meta_y
	ex de,hl			;8b7e
	ld hl,(0e22eh)		;8b7f   ; meta y
	call v_guarda_palabra		;8b82
	ld hl,(0e204h)		;8b85   ; p8 = [p1 + 2]
	ld bc,00002h		;8b88
	add hl,bc			;8b8b
	ld a,(hl)			;8b8c
	ld (0e212h),a		;8b8d   ; p8
	ret			;8b90
repinta_campo:		; Borra el texto que hubiera en medio, de fuera adentro
	ld a,001h		;8b91   ; p1 = 1
	ld (0e204h),a		;8b93   ; p1
	call vacia_fuerza		;8b96
	ld a,002h		;8b99   ; p1 = 2
	ld (0e204h),a		;8b9b   ; p1
	call vacia_fuerza		;8b9e
	ld hl,0b822h		;8ba1   ; [0xB822] = 1
	ex de,hl			;8ba4
	ld a,001h		;8ba5
	ld (de),a			;8ba7
	ld a,000h		;8ba8   ; i = 0
	ld (0e21eh),a		;8baa   ; i
	ld a,004h		;8bad   ; fin_i = 4
	ld (0e252h),a		;8baf   ; fin i
borra_dos_filas:
	ld hl,0b81fh		;8bb2   ; [0xB81F] = 32
	ex de,hl			;8bb5
	ld a,020h		;8bb6
	ld (de),a			;8bb8
	ld a,001h		;8bb9   ; posicion = columna 5, fila 1 + i + i
	ld hl,0e21eh		;8bbb   ; i
	ld c,(hl)			;8bbe
	add a,c			;8bbf
	ld hl,0e21eh		;8bc0   ; i
	ld c,(hl)			;8bc3
	add a,c			;8bc4
	ld e,a			;8bc5
	ld a,005h		;8bc6
	ld d,a			;8bc8
	ld (0b820h),de		;8bc9   ; posicion
	call v_escribe_texto		;8bcd   ; escribe "                  "

; ----------------------------------------------------------------------
; DATOS texto_8bd0: 18 espacios, para borrar
;   0x8bd0..0x8be3  (19 bytes)
DATA_texto_8bd0:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 8bd0                    .

; ======================================================================
; CODIGO 0x8be3..0x8bfa  (23 bytes)
; ======================================================================


	ld a,011h		;8be3   ; posicion = columna 5, fila 17 - i - i
	ld hl,0e21eh		;8be5   ; i
	ld c,(hl)			;8be8
	sub c			;8be9
	ld hl,0e21eh		;8bea   ; i
	ld c,(hl)			;8bed
	sub c			;8bee
	ld e,a			;8bef
	ld a,005h		;8bf0
	ld d,a			;8bf2
	ld (0b820h),de		;8bf3   ; posicion
	call v_escribe_texto		;8bf7   ; escribe "                  "

; ----------------------------------------------------------------------
; DATOS texto_8bfa: 18 espacios, para borrar
;   0x8bfa..0x8c0d  (19 bytes)
DATA_texto_8bfa:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 8bfa                    .

; ======================================================================
; CODIGO 0x8c0d..0x8c60  (83 bytes)
; ======================================================================


	ld a,005h		;8c0d   ; espera(a=5)
	call v_espera		;8c0f
	ld hl,0b81fh		;8c12   ; [0xB81F] = 240
	ex de,hl			;8c15
	ld a,0f0h		;8c16
	ld (de),a			;8c18
	call v_pinta_reloj		;8c19   ; los minutos y los segundos que quedan, en la fila 2, columna 25
	ld hl,0e21eh		;8c1c   ; i = i + 1
	inc (hl)			;8c1f
	ld a,(0e252h)		;8c20   ; si fin_i < i...
	cp (hl)			;8c23
	jp nc,borra_dos_filas		;8c24   ; si no, a borra_dos_filas
	ld hl,0b822h		;8c27   ; [0xB822] = 1
	ex de,hl			;8c2a
	ld a,001h		;8c2b
	ld (de),a			;8c2d
	ret			;8c2e
pitido_de_eleccion:
	ld a,000h		;8c2f   ; p1 = 0
	ld (0e204h),a		;8c31   ; p1
	ld hl,04708h		;8c34   ; p2 = 0x4708
	ld (0e206h),hl		;8c37   ; p2
	call v_efecto		;8c3a   ; p1 = lo que dura cada paso, p2 = los datos
	ret			;8c3d
elige_pais:		; El espacio pasa de bandera y RETURN la coge. num = el jugador
	ld a,001h		;8c3e   ; en_camino = 1
	ld (0e308h),a		;8c40   ; en camino
	ld hl,00002h		;8c43   ; cual_pantalla = 2
	ld (0e294h),hl		;8c46   ; cual pantalla
	call pinta_pantalla		;8c49   ; la de cual_pantalla: una lista de piezas de cuatro bytes acabada en 255
	ld hl,0b822h		;8c4c   ; [0xB822] = 0
	ex de,hl			;8c4f
	ld a,000h		;8c50
	ld (de),a			;8c52
	ld a,005h		;8c53   ; posicion = columna 7, fila 5
	ld e,a			;8c55
	ld a,007h		;8c56
	ld d,a			;8c58
	ld (0b820h),de		;8c59   ; posicion
	call v_escribe_texto		;8c5d   ; escribe "Selecciona pais "

; ----------------------------------------------------------------------
; DATOS texto_8c60: Texto: "Selecciona pais "
;   0x8c60..0x8c71  (17 bytes)
DATA_texto_8c60:
	defb 053h,065h,06ch,065h,063h,063h,069h,06fh,06eh,061h,020h,070h,061h,069h,073h,020h,000h	; 8c60  Selecciona pais .

; ======================================================================
; CODIGO 0x8c71..0x8df8  (391 bytes)
; ======================================================================


	ld a,(0e216h)		;8c71   ; escribe_byte(a=num)
	call v_escribe_byte		;8c74
	ld a,001h		;8c77   ; se_pinta = 1
	ld (0e2f4h),a		;8c79   ; se pinta
	ld a,00eh		;8c7c   ; cursor_x = 14
	ld (0e30ah),a		;8c7e   ; cursor x
	ld a,048h		;8c81   ; cursor_y = 72
	ld (0e30ch),a		;8c83   ; cursor y
	ld a,000h		;8c86   ; pais_marcado = 0
	ld (0e30eh),a		;8c88   ; pais marcado
	call donde_esta_su_bandera		;8c8b
mueve_y_mira:
	call pinta_cursor		;8c8e   ; cuatro esquinas: piezas 25 a 28
	ld a,040h		;8c91   ; si tecla(64) = 0...
	call v_tecla_pulsada		;8c93
	or a			;8c96
	jp nz,pisca_cursor		;8c97   ; si no, a pisca_cursor
	ld a,(0e308h)		;8c9a   ; si en_camino = 0...
	or a			;8c9d
	jp nz,pisca_cursor		;8c9e   ; si no, a pisca_cursor
	call pais_que_sigue		;8ca1
	ld a,001h		;8ca4   ; en_camino = 1
	ld (0e308h),a		;8ca6   ; en camino
	call pitido_de_eleccion		;8ca9
pisca_cursor:
	ld a,(0e2f4h)		;8cac   ; si se_pinta = 0...
	or a			;8caf
	jp nz,mira_return		;8cb0   ; si no, a mira_return
	call anda_el_cursor		;8cb3   ; va solo hasta la bandera marcada, de cuatro en cuatro puntos
	jp mira_return		;8cb6
mira_return:
	ld a,03fh		;8cb9   ; si tecla(63) = 0...
	call v_tecla_pulsada		;8cbb
	or a			;8cbe
	jp nz,parpadea		;8cbf   ; si no, a parpadea
	ld a,(0e308h)		;8cc2   ; si en_camino = 0...
	or a			;8cc5
	jp nz,parpadea		;8cc6   ; si no, a parpadea
	ld a,(0e2f4h)		;8cc9   ; si se_pinta <> 0...
	or a			;8ccc
	jp z,parpadea		;8ccd   ; si no, a parpadea
	ld hl,0b973h		;8cd0   ; [0xB973 + pais] = num
	ld bc,(0e2a4h)		;8cd3   ; pais
	add hl,bc			;8cd7
	ex de,hl			;8cd8
	ld a,(0e216h)		;8cd9   ; num
	ld (de),a			;8cdc
	ld hl,0b963h		;8cdd   ; [0xB963 + num - 1] = pais
	ld bc,(0e216h)		;8ce0   ; num
	add hl,bc			;8ce4
	ld bc,00001h		;8ce5
	xor a			;8ce8
	sbc hl,bc		;8ce9
	ex de,hl			;8ceb
	ld a,(0e2a4h)		;8cec   ; pais
	ld (de),a			;8cef
	call pitido_de_eleccion		;8cf0
	ld a,0c8h		;8cf3   ; espera(a=200)
	call v_espera		;8cf5
	ld a,000h		;8cf8   ; se_pinta = 0
	ld (0e2f4h),a		;8cfa   ; se pinta
	jp pinta_cursor		;8cfd
parpadea:
	ld a,(0e2f4h)		;8d00   ; se_pinta = se_pinta ^ 1
	ld c,001h		;8d03
	xor c			;8d05
	ld (0e2f4h),a		;8d06   ; se pinta
	ld a,002h		;8d09   ; espera(a=2)
	call v_espera		;8d0b
	jp mueve_y_mira		;8d0e
anda_el_cursor:		; Va solo hasta la bandera marcada, de cuatro en cuatro puntos
	ld a,(0e310h)		;8d11   ; si cursor_y < a_y...
	ld e,a			;8d14
	ld a,(0e30ch)		;8d15   ; cursor y
	cp e			;8d18
	jp nc,a_la_derecha		;8d19   ; si no, a a_la_derecha
	ld a,(0e30ch)		;8d1c   ; cursor_y = cursor_y + 3
	ld c,003h		;8d1f
	add a,c			;8d21
	ld (0e30ch),a		;8d22   ; cursor y
a_la_derecha:
	ld a,(0e312h)		;8d25   ; si cursor_x < a_x...
	ld e,a			;8d28
	ld a,(0e30ah)		;8d29   ; cursor x
	cp e			;8d2c
	jp nc,a_la_izquierda		;8d2d   ; si no, a a_la_izquierda
	ld a,(0e30ah)		;8d30   ; cursor_x = cursor_x + 1
	ld c,001h		;8d33
	add a,c			;8d35
	ld (0e30ah),a		;8d36   ; cursor x
a_la_izquierda:
	ld a,(0e30ah)		;8d39   ; si a_x < cursor_x...
	ld e,a			;8d3c
	ld a,(0e312h)		;8d3d   ; a x
	cp e			;8d40
	jp nc,hacia_arriba		;8d41   ; si no, a hacia_arriba
	ld a,(0e30ah)		;8d44   ; cursor_x = cursor_x - 1
	ld c,001h		;8d47
	sub c			;8d49
	ld (0e30ah),a		;8d4a   ; cursor x
hacia_arriba:
	ld a,(0e30ch)		;8d4d   ; si a_y < cursor_y...
	ld e,a			;8d50
	ld a,(0e310h)		;8d51   ; a y
	cp e			;8d54
	jp nc,ha_llegado		;8d55   ; si no, a ha_llegado
	ld a,(0e30ch)		;8d58   ; cursor_y = cursor_y - 3
	ld c,003h		;8d5b
	sub c			;8d5d
	ld (0e30ch),a		;8d5e   ; cursor y
ha_llegado:
	ld hl,00000h		;8d61   ; i = 0
	ld (0e21eh),hl		;8d64   ; i
	ld hl,00007h		;8d67   ; fin_i = 7 + 1
	inc hl			;8d6a
	ld (0e252h),hl		;8d6b   ; fin i
sobre_cual_esta:
	ld hl,(0e21eh)		;8d6e   ; p1 = i * 3 + 0xB94B
	ld bc,00003h		;8d71
	call v_multiplica		;8d74
	ld bc,0b94bh		;8d77   ; banderas en fila
	add hl,bc			;8d7a
	ld (0e204h),hl		;8d7b   ; p1
	ld hl,(0e204h)		;8d7e   ; si cursor_x = [p1 + 1]...
	ld bc,00001h		;8d81
	add hl,bc			;8d84
	ld a,(hl)			;8d85
	ld e,a			;8d86
	ld a,(0e30ah)		;8d87   ; cursor x
	cp e			;8d8a
	jp nz,no_es_esta		;8d8b   ; si no, a no_es_esta
	ld hl,(0e204h)		;8d8e   ; si cursor_y = [p1 + 2]...
	ld bc,00002h		;8d91
	add hl,bc			;8d94
	ld a,(hl)			;8d95
	ld e,a			;8d96
	ld a,(0e30ch)		;8d97   ; cursor y
	cp e			;8d9a
	jp nz,no_es_esta		;8d9b   ; si no, a no_es_esta
	ld hl,(0e204h)		;8d9e   ; pais = [p1]
	ld a,(hl)			;8da1
	ld (0e2a4h),a		;8da2   ; pais
	ld a,000h		;8da5   ; en_camino = 0
	ld (0e308h),a		;8da7   ; en camino
	jp esta_cogido		;8daa
no_es_esta:
	ld hl,(0e21eh)		;8dad   ; i = i + 1
	inc hl			;8db0
	ld (0e21eh),hl		;8db1   ; i
	ld de,(0e252h)		;8db4   ; si i >= fin_i...
	xor a			;8db8
	sbc hl,de		;8db9
	jp c,sobre_cual_esta		;8dbb   ; si no, a sobre_cual_esta
esta_cogido:		; Si ya es de otro jugador, pasa a la siguiente
	ld a,(0e308h)		;8dbe   ; si en_camino = 0...
	or a			;8dc1
	jp nz,escribe_pais		;8dc2   ; si no, a escribe_pais
	ld hl,0b973h		;8dc5   ; si [0xB973 + pais] <> 0...
	ld bc,(0e2a4h)		;8dc8   ; pais
	add hl,bc			;8dcc
	ld a,(hl)			;8dcd
	ld e,a			;8dce
	ld a,000h		;8dcf
	cp e			;8dd1
	jp z,escribe_pais		;8dd2   ; si no, a escribe_pais
	call pais_que_sigue		;8dd5
	ld a,001h		;8dd8   ; en_camino = 1
	ld (0e308h),a		;8dda   ; en camino
escribe_pais:
	ld a,(0e308h)		;8ddd   ; si en_camino = 0...
	or a			;8de0
	jp nz,fin_del_cursor		;8de1   ; si no, a fin_del_cursor
	ld hl,0b822h		;8de4   ; [0xB822] = 1
	ex de,hl			;8de7
	ld a,001h		;8de8
	ld (de),a			;8dea
	ld a,013h		;8deb   ; posicion = columna 10, fila 19
	ld e,a			;8ded
	ld a,00ah		;8dee
	ld d,a			;8df0
	ld (0b820h),de		;8df1   ; posicion
	call v_escribe_texto		;8df5   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_8df8: 1 espacio, para borrar
;   0x8df8..0x8dfa  (2 bytes)
DATA_texto_8df8:
	defb 020h,000h	; 8df8

; ======================================================================
; CODIGO 0x8dfa..0x8e9a  (160 bytes)
; ======================================================================


	ld a,(0e2a4h)		;8dfa   ; p1 = pais
	ld (0e204h),a		;8dfd   ; p1
	ld hl,0bc6bh		;8e00   ; p2 = 0xBC6B
	ld (0e206h),hl		;8e03   ; p2
	ld hl,0000ah		;8e06   ; p3 = 10
	ld (0e208h),hl		;8e09   ; p3
	call v_escribe_de_lista		;8e0c   ; p1 = cual, p2 = la lista, p3 = letras de cada uno
fin_del_cursor:
	ret			;8e0f
pais_que_sigue:
	ld a,(0e30eh)		;8e10   ; pais_marcado = pais_marcado + 1
	ld c,001h		;8e13
	add a,c			;8e15
	ld (0e30eh),a		;8e16   ; pais marcado
	ld a,(0e30eh)		;8e19   ; si pais_marcado = 8...
	ld e,a			;8e1c
	ld a,008h		;8e1d
	cp e			;8e1f
	jp nz,donde_esta_su_bandera		;8e20   ; si no, a donde_esta_su_bandera
	ld a,000h		;8e23   ; pais_marcado = 0
	ld (0e30eh),a		;8e25   ; pais marcado
donde_esta_su_bandera:
	ld hl,(0e30eh)		;8e28   ; p1 = pais_marcado * 3 + 0xB94B
	ld bc,00003h		;8e2b
	call v_multiplica		;8e2e
	ld bc,0b94bh		;8e31   ; banderas en fila
	add hl,bc			;8e34
	ld (0e204h),hl		;8e35   ; p1
	ld hl,(0e204h)		;8e38   ; a_x = [p1 + 1]
	ld bc,00001h		;8e3b
	add hl,bc			;8e3e
	ld a,(hl)			;8e3f
	ld (0e312h),a		;8e40   ; a x
	ld hl,(0e204h)		;8e43   ; a_y = [p1 + 2]
	ld bc,00002h		;8e46
	add hl,bc			;8e49
	ld a,(hl)			;8e4a
	ld (0e310h),a		;8e4b   ; a y
	ret			;8e4e
pinta_cursor:		; Cuatro esquinas: piezas 25 a 28
	ld hl,(0e30ah)		;8e4f   ; pieza_x = cursor_x
	ld (0e2f0h),hl		;8e52   ; pieza x
	ld hl,(0e30ch)		;8e55   ; pieza_y = cursor_y
	ld (0e2e8h),hl		;8e58   ; pieza y
	ld hl,00019h		;8e5b   ; pieza = 25
	ld (0e2e4h),hl		;8e5e   ; pieza
	call pinta_o_borra		;8e61   ; con se_pinta a 0, la borra
	ld hl,(0e30ah)		;8e64   ; pieza_x = cursor_x + 8
	ld bc,00008h		;8e67
	add hl,bc			;8e6a
	ld (0e2f0h),hl		;8e6b   ; pieza x
	ld hl,0001ah		;8e6e   ; pieza = 26
	ld (0e2e4h),hl		;8e71   ; pieza
	call pinta_o_borra		;8e74   ; con se_pinta a 0, la borra
	ld hl,(0e30ch)		;8e77   ; pieza_y = cursor_y + 24
	ld bc,00018h		;8e7a
	add hl,bc			;8e7d
	ld (0e2e8h),hl		;8e7e   ; pieza y
	ld hl,0001ch		;8e81   ; pieza = 28
	ld (0e2e4h),hl		;8e84   ; pieza
	call pinta_o_borra		;8e87   ; con se_pinta a 0, la borra
	ld hl,(0e30ah)		;8e8a   ; pieza_x = cursor_x
	ld (0e2f0h),hl		;8e8d   ; pieza x
	ld hl,0001bh		;8e90   ; pieza = 27
	ld (0e2e4h),hl		;8e93   ; pieza
	call pinta_o_borra		;8e96   ; con se_pinta a 0, la borra
	ret			;8e99

; ----------------------------------------------------------------------
; DATOS relleno_1: Un salto a la entrada de desarrollo y ceros: el final del
;   primer programa compilado. No pasa por el ningun camino
;   0x8e9a..0x8ec6  (44 bytes)
DATA_relleno_1:
	defb 0c3h,0a1h,0b7h	; 8e9a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ead  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ebd  .........

; ======================================================================
; CODIGO 0x8ec6..0x90cc  (518 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PARTIDO =====
; Seis contra seis: cinco jugadores por equipo, mas el portero, que se mueve solo por su linea. El campo mide 480 lineas por 190 pasos
; de dos puntos y se ve a trozos. El equipo 1 ataca hacia arriba (la porteria de la linea 30) y el 2 hacia abajo (la de la 450).
; A cada jugador le toca una ficha de 16 bytes en 0xE164 (el 1) o 0xE1B4 (el 2): linea, columna, dibujo, camiseta, mando, giro,
; cuadro, fuerza, accion y velocidad.
; ----------------------------------------------------------------------
partido:
	ld a,(0e204h)		;8ec6   ; los parametros pasan a sus variables
	ld (0e358h),a		;8ec9   ; maquinas
	ld a,(0e206h)		;8ecc   ; saca = p2
	ld (0e35ah),a		;8ecf   ; saca
	ld a,(0e208h)		;8ed2   ; nivel = p3
	ld (0e35ch),a		;8ed5   ; nivel
	ld a,(0e20ah)		;8ed8   ; camiseta_1 = p4
	ld (0e35eh),a		;8edb   ; camiseta 1
	ld a,(0e20ch)		;8ede   ; camiseta_2 = p5
	ld (0e360h),a		;8ee1   ; camiseta 2
	ld a,(0e21ch)		;8ee4   ; amistoso = ficha_i
	ld (0e362h),a		;8ee7   ; amistoso
	ld a,(0e220h)		;8eea   ; es_demo = p_demo
	ld (0e364h),a		;8eed   ; es demo
	ld a,(0e222h)		;8ef0   ; equipo_1 = p_equipo_a
	ld (0e366h),a		;8ef3   ; equipo 1
	ld a,(0e224h)		;8ef6   ; equipo_2 = p_equipo_b
	ld (0e368h),a		;8ef9   ; equipo 2
	ld a,(0e22eh)		;8efc   ; velocidad = meta_y
	ld (0e36ah),a		;8eff   ; velocidad
	ld a,(0e22ah)		;8f02   ; minutos_parte = k
	ld (0e36ch),a		;8f05   ; minutos parte
	ld a,(0e228h)		;8f08   ; hay_prorroga = p_saca
	ld (0e36eh),a		;8f0b   ; hay prorroga
	ld hl,0e204h		;8f0e   ; y los comunes, a cero
	ld bc,00068h		;8f11
	call v_borra_memoria		;8f14
	ld hl,00000h		;8f17   ; saque = 0
	ld (0e370h),hl		;8f1a   ; saque
	ld hl,00000h		;8f1d   ; en_vuelo = 0
	ld (0e372h),hl		;8f20   ; en vuelo
	ld hl,00000h		;8f23   ; activo_1 = 0
	ld (0e374h),hl		;8f26   ; activo 1
	ld hl,00000h		;8f29   ; activo_2 = 0
	ld (0e376h),hl		;8f2c   ; activo 2
	ld hl,00000h		;8f2f   ; boton = 0
	ld (0e378h),hl		;8f32   ; boton
	ld hl,0b824h		;8f35   ; tecla_pausa = [teclas_partido].b
	ld l,(hl)			;8f38
	ld h,000h		;8f39
	ld (0e37ah),hl		;8f3b   ; tecla pausa
	ld hl,0b824h		;8f3e   ; tecla_velocidad = [0xB824 + 1].b
	ld bc,00001h		;8f41
	add hl,bc			;8f44   ; 0xB824 + 1
	ld l,(hl)			;8f45
	ld h,000h		;8f46
	ld (0e37ch),hl		;8f48   ; tecla velocidad
	ld hl,0b83ah		;8f4b   ; mandos_1 = 0xB83A
	ld (0e37eh),hl		;8f4e   ; mandos 1
	ld hl,0b83fh		;8f51   ; mandos_2 = 0xB83F
	ld (0e380h),hl		;8f54   ; mandos 2
	ld hl,04380h		;8f57   ; el mapa del campo y las fichas de 16 x 16
	ld (0e204h),hl		;8f5a   ; p1
	ld hl,04be3h		;8f5d   ; p2 = 0x4BE3
	ld (0e206h),hl		;8f60   ; p2
	ld a,017h		;8f63   ; 23 fichas de ancho
	ld (0e208h),a		;8f65   ; p3
	ld a,001h		;8f68   ; p5 = 1
	ld (0e20ch),a		;8f6a   ; p5
	call v_prepara_campo		;8f6d   ; p1 el mapa, p2 las fichas y p3 el ancho: lo escribe dentro de la rutina que monta el campo
empieza_parte:		; Saca siempre el equipo 1, el que ataca hacia arriba: en la segunda parte es el otro
	ld a,00fh		;8f70   ; el saque 15: de centro, el equipo 1
	ld (0e370h),a		;8f72   ; saque
	ld a,(0e382h)		;8f75   ; goles_2 = goles_2 - 1
	ld c,001h		;8f78
	sub c			;8f7a
	ld (0e382h),a		;8f7b   ; goles 2
	ld a,(0e384h)		;8f7e   ; si en_prorroga = 0...
	or a			;8f81
	jp nz,coloca_el_balon		;8f82   ; si no, a coloca_el_balon
	ld hl,0be05h		;8f85   ; los minutos elegidos
	ex de,hl			;8f88
	ld a,(0e36ch)		;8f89   ; minutos parte
	ld (de),a			;8f8c
coloca_el_balon:
	ld hl,0be05h		;8f8d   ; un segundo de propina
	ld bc,00001h		;8f90
	add hl,bc			;8f93   ; 0xBE05 + 1
	ex de,hl			;8f94
	ld hl,00001h		;8f95
	call v_guarda_palabra		;8f98
	ld a,0f2h		;8f9b   ; antes_y = 242
	ld (0e386h),a		;8f9d   ; antes y
	ld a,058h		;8fa0   ; antes_x = 88
	ld (0e388h),a		;8fa2   ; antes x
prepara_saque:		; Tras un gol, una falta o un balon fuera
	ld hl,(0e386h)		;8fa5   ; meta_y = antes_y
	ld (0e22eh),hl		;8fa8   ; meta y
	ld a,(0e388h)		;8fab   ; p8 = antes_x
	ld (0e212h),a		;8fae   ; p8
	ld a,(0e370h)		;8fb1   ; p6 = saque
	ld (0e20eh),a		;8fb4   ; p6
	ld a,(0e35eh)		;8fb7   ; p4 = camiseta_1
	ld (0e20ah),a		;8fba   ; p4
	ld a,(0e360h)		;8fbd   ; p5 = camiseta_2
	ld (0e20ch),a		;8fc0   ; p5
	call v_coloca_saque		;8fc3
	ld hl,(0e218h)		;8fc6   ; la formacion dice a quien se maneja en cada equipo
	ld a,(hl)			;8fc9
	ld (0e374h),a		;8fca   ; activo 1
	ld hl,(0e218h)		;8fcd   ; activo_2 = [j + 1]
	ld bc,00001h		;8fd0
	add hl,bc			;8fd3
	ld a,(hl)			;8fd4
	ld (0e376h),a		;8fd5   ; activo 2
	ld a,(0e228h)		;8fd8   ; dueno = p_saca
	ld (0e38ah),a		;8fdb   ; dueno
	ld hl,00000h		;8fde   ; en_vuelo = 0
	ld (0e372h),hl		;8fe1   ; en vuelo
	ld a,000h		;8fe4   ; saque = 0
	ld (0e370h),a		;8fe6   ; saque
	ld a,000h		;8fe9   ; falta = 0
	ld (0e38ch),a		;8feb   ; falta
	ld a,058h		;8fee   ; portero_1 = 88
	ld (0e38eh),a		;8ff0   ; portero 1
	ld a,058h		;8ff3   ; portero_2 = 88
	ld (0e390h),a		;8ff5   ; portero 2
	ld a,080h		;8ff8   ; dibujo_portero = 128
	ld (0e392h),a		;8ffa   ; dibujo portero
	ld a,(0e228h)		;8ffd   ; saca = p_saca
	ld (0e35ah),a		;9000   ; saca
	ld a,(0e228h)		;9003   ; ultimo_equipo = p_saca
	ld (0e394h),a		;9006   ; ultimo equipo
	ld a,(0e20eh)		;9009   ; banda = p6
	ld (0e396h),a		;900c   ; banda
	ld a,(0e210h)		;900f   ; gol = p7
	ld (0e398h),a		;9012   ; gol
	ld a,(0e398h)		;9015   ; tras_gol = gol
	ld (0e39ah),a		;9018   ; tras gol
	ld a,(0e226h)		;901b   ; de_corner = p_puerta
	ld (0e39ch),a		;901e   ; de corner
	ld a,(0e226h)		;9021   ; de_corner_2 = p_puerta
	ld (0e39eh),a		;9024   ; de corner 2
	ld a,(0e234h)		;9027   ; penalti = p_penalti
	ld (0e3a0h),a		;902a   ; penalti
	ld hl,(0e22eh)		;902d   ; camara_y = meta_y
	ld (0e3a2h),hl		;9030   ; camara y
	ld a,(0e212h)		;9033   ; camara_x = p8
	ld (0e3a4h),a		;9036   ; camara x
	ld hl,(0e22eh)		;9039   ; balon_y = meta_y
	ld (0e3a6h),hl		;903c   ; balon y
	ld a,(0e212h)		;903f   ; balon_x = p8
	ld (0e3a8h),a		;9042   ; balon x
	ld hl,0be05h		;9045   ; el reloj anda
	ld bc,00003h		;9048
	add hl,bc			;904b   ; 0xBE05 + 3
	ex de,hl			;904c
	ld a,000h		;904d
	ld (de),a			;904f
	ld a,(0e398h)		;9050   ; si gol = 1...
	ld e,a			;9053
	ld a,001h		;9054
	cp e			;9056
	jp nz,o_del_otro		;9057   ; si no, a o_del_otro
	ld a,(0e3aah)		;905a   ; gol del equipo 1
	ld c,001h		;905d
	add a,c			;905f
	ld (0e3aah),a		;9060   ; goles 1
o_del_otro:
	ld a,(0e398h)		;9063   ; si gol = 2...
	ld e,a			;9066
	ld a,002h		;9067
	cp e			;9069
	jp nz,gol_de_oro		;906a   ; si no, a gol_de_oro
	ld a,(0e382h)		;906d   ; goles_2 = goles_2 + 1
	ld c,001h		;9070
	add a,c			;9072
	ld (0e382h),a		;9073   ; goles 2
gol_de_oro:		; En la prorroga, el primero que marca gana
	ld a,(0e384h)		;9076   ; si en_prorroga <> 0...
	or a			;9079
	jp z,escribe_marcador		;907a   ; si no, a escribe_marcador
	ld a,(0e3aah)		;907d   ; si goles_2 <> goles_1...
	ld e,a			;9080
	ld a,(0e382h)		;9081   ; goles 2
	cp e			;9084
	jp z,escribe_marcador		;9085   ; si no, a escribe_marcador
	jp fin_de_los_90		;9088
escribe_marcador:
	ld a,000h		;908b   ; gol = 0
	ld (0e398h),a		;908d   ; gol
	ld a,(0e3aah)		;9090   ; p1 = goles_1
	ld (0e204h),a		;9093   ; p1
	ld a,(0e382h)		;9096   ; p2 = goles_2
	ld (0e206h),a		;9099   ; p2
	ld a,(0e3ach)		;909c   ; si parte = 1...
	ld e,a			;909f
	ld a,001h		;90a0
	cp e			;90a2
	jp nz,pone_los_goles		;90a3   ; si no, a pone_los_goles
	ld a,(0e3aah)		;90a6   ; en la segunda parte los equipos han cambiado de sitio y el marcador no
	ld (0e206h),a		;90a9   ; p2
	ld a,(0e382h)		;90ac   ; p1 = goles_2
	ld (0e204h),a		;90af   ; p1
pone_los_goles:
	ld hl,0b823h		;90b2   ; [0xB823] = 5
	ex de,hl			;90b5
	ld a,005h		;90b6
	ld (de),a			;90b8
	ld a,00dh		;90b9   ; posicion = columna 25, fila 13
	ld e,a			;90bb
	ld a,019h		;90bc
	ld d,a			;90be
	ld (0b820h),de		;90bf   ; posicion
	ld a,(0e204h)		;90c3   ; escribe_byte(a=p1)
	call v_escribe_byte		;90c6
	call v_escribe_texto		;90c9   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_90cc: Texto: ":"
;   0x90cc..0x90ce  (2 bytes)
DATA_texto_90cc:
	defb 03ah,000h	; 90cc

; ======================================================================
; CODIGO 0x90ce..0x9ea6  (3544 bytes)
; ======================================================================


	ld a,(0e206h)		;90ce   ; escribe_byte(a=p2)
	call v_escribe_byte		;90d1
	ld hl,0b823h		;90d4   ; [0xB823] = 0
	ex de,hl			;90d7
	ld a,000h		;90d8
	ld (de),a			;90da
	ld hl,0be05h		;90db   ; fin del tiempo: se cambia de campo
	ld a,(hl)			;90de
	inc hl			;90df
	ld h,(hl)			;90e0
	ld l,a			;90e1
	ld bc,(0e384h)		;90e2   ; en prorroga
	ld a,b			;90e6
	or h			;90e7
	ld h,a			;90e8
	ld a,c			;90e9
	or l			;90ea
	ld l,a			;90eb
	ld a,h			;90ec
	or l			;90ed
	jp nz,sigue_la_parte		;90ee   ; si no, a sigue_la_parte
	ld a,000h		;90f1   ; avisado_tiempo = 0
	ld (0e3aeh),a		;90f3   ; avisado tiempo
	ld a,0c8h		;90f6   ; espera(a=200)
	call v_espera		;90f8
	jp cambia_de_campo		;90fb
sigue_la_parte:
	call cuadro_de_juego		;90fe   ; el bucle del partido
	call v_repinta_campo		;9101
	ld hl,00001h		;9104   ; i = 1
	ld (0e21eh),hl		;9107   ; i
	ld hl,0000ah		;910a   ; fin_i = 10 + 1
	inc hl			;910d
	ld (0e252h),hl		;910e   ; fin i
espera_un_poco:
	ld a,014h		;9111   ; espera(a=20)
	call v_espera		;9113
	call v_pinta_reloj		;9116   ; los minutos y los segundos que quedan, en la fila 2, columna 25
	ld hl,(0e21eh)		;9119   ; i = i + 1
	inc hl			;911c
	ld (0e21eh),hl		;911d   ; i
	ld de,(0e252h)		;9120   ; si i >= fin_i...
	xor a			;9124
	sbc hl,de		;9125
	jp c,espera_un_poco		;9127   ; si no, a espera_un_poco
	jp prepara_saque		;912a
cambia_de_campo:		; Los goles, los equipos, las camisetas y los mandos, del uno al otro
	ld a,(0e3aah)		;912d   ; p1 = goles_1
	ld (0e204h),a		;9130   ; p1
	ld a,(0e382h)		;9133   ; goles_1 = goles_2
	ld (0e3aah),a		;9136   ; goles 1
	ld a,(0e204h)		;9139   ; goles_2 = p1
	ld (0e382h),a		;913c   ; goles 2
	ld a,(0e366h)		;913f   ; p1 = equipo_1
	ld (0e204h),a		;9142   ; p1
	ld a,(0e368h)		;9145   ; equipo_1 = equipo_2
	ld (0e366h),a		;9148   ; equipo 1
	ld a,(0e204h)		;914b   ; equipo_2 = p1
	ld (0e368h),a		;914e   ; equipo 2
	ld a,(0e35eh)		;9151   ; p1 = camiseta_1
	ld (0e204h),a		;9154   ; p1
	ld a,(0e360h)		;9157   ; camiseta_1 = camiseta_2
	ld (0e35eh),a		;915a   ; camiseta 1
	ld a,(0e204h)		;915d   ; camiseta_2 = p1
	ld (0e360h),a		;9160   ; camiseta 2
	ld hl,(0e37eh)		;9163   ; p1 = mandos_1
	ld (0e204h),hl		;9166   ; p1
	ld hl,(0e380h)		;9169   ; mandos_1 = mandos_2
	ld (0e37eh),hl		;916c   ; mandos 1
	ld hl,(0e204h)		;916f   ; mandos_2 = p1
	ld (0e380h),hl		;9172   ; mandos 2
	ld a,(0e3ach)		;9175   ; parte = parte + 1
	ld c,001h		;9178
	add a,c			;917a
	ld (0e3ach),a		;917b   ; parte
	ld a,(0e358h)		;917e   ; si maquinas - 1 <= 1...
	ld c,001h		;9181
	sub c			;9183   ; maquinas - 1
	ld e,a			;9184
	ld a,001h		;9185
	cp e			;9187
	jp c,y_la_otra_parte		;9188   ; si no, a y_la_otra_parte
	ld a,(0e358h)		;918b   ; y quien lleva cada uno
	ld c,003h		;918e
	xor c			;9190
	ld (0e358h),a		;9191   ; maquinas
y_la_otra_parte:
	ld a,(0e3ach)		;9194   ; si parte <= 1...
	ld e,a			;9197
	ld a,001h		;9198
	cp e			;919a
	jp c,fin_de_los_90		;919b   ; si no, a fin_de_los_90
	jp limpia_paradas		;919e
fin_de_los_90:
	ld a,(0e3aah)		;91a1   ; p7 = goles_1
	ld (0e210h),a		;91a4   ; p7
	ld a,(0e382h)		;91a7   ; p8 = goles_2
	ld (0e212h),a		;91aa   ; p8
	ld a,(0e36eh)		;91ad   ; si hay_prorroga = 0...
	or a			;91b0
	jp nz,hay_empate		;91b1   ; si no, a hay_empate
	jp acaba_el_partido		;91b4
hay_empate:
	ld a,(0e36eh)		;91b7   ; si hay_prorroga <> 0...
	or a			;91ba
	jp z,a_la_prorroga		;91bb   ; si no, a a_la_prorroga
	ld a,(0e210h)		;91be   ; si p8 <> p7...
	ld e,a			;91c1
	ld a,(0e212h)		;91c2   ; p8
	cp e			;91c5
	jp z,a_la_prorroga		;91c6   ; si no, a a_la_prorroga
	jp acaba_el_partido		;91c9
a_la_prorroga:		; Sin reloj: hasta que alguien marque
	ld a,006h		;91cc   ; p1 = 6
	ld (0e204h),a		;91ce   ; p1
	call v_escribe_aviso		;91d1   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld a,0c8h		;91d4   ; espera(a=200)
	call v_espera		;91d6
	ld a,001h		;91d9   ; en_prorroga = 1
	ld (0e384h),a		;91db   ; en prorroga
limpia_paradas:
	ld a,000h		;91de   ; parada = 0
	ld (0e3b0h),a		;91e0   ; parada
	ld a,000h		;91e3   ; cuadro_parada = 0
	ld (0e3b2h),a		;91e5   ; cuadro parada
	ld a,000h		;91e8   ; lo_tiene_portero = 0
	ld (0e3b4h),a		;91ea   ; lo tiene portero
	jp empieza_parte		;91ed
acaba_el_partido:
	ld a,(0e3b6h)		;91f0   ; p1 = devuelve
	ld (0e204h),a		;91f3   ; p1
	ret			;91f6
cuadro_de_juego:		; El bucle del partido
	call mueve_camara		;91f7   ; sigue al balon, un cuarto de lo que le falta por cuadro
	ld a,(0e37ah)		;91fa   ; si tecla(tecla_pausa) = 0...
	call v_tecla_pulsada		;91fd   ; tecla(tecla_pausa)
	or a			;9200
	jp nz,suelta_pausa		;9201   ; si no, a suelta_pausa
	ld a,(0e3b8h)		;9204   ; la pausa
	ld c,001h		;9207
	xor c			;9209
	ld (0e3b8h),a		;920a   ; pausa
	ld hl,0be05h		;920d   ; [0xBE05 + 3] = 0
	ld bc,00003h		;9210
	add hl,bc			;9213   ; 0xBE05 + 3
	ex de,hl			;9214
	ld a,000h		;9215
	ld (de),a			;9217
suelta_pausa:
	ld a,(0e37ah)		;9218   ; si tecla(tecla_pausa) = 0...
	call v_tecla_pulsada		;921b   ; tecla(tecla_pausa)
	or a			;921e
	jp nz,L_9225		;921f   ; si no, a 0x9225
	jp suelta_pausa		;9222
L_9225:
	ld a,(0e37ch)		;9225   ; si tecla(tecla_velocidad) = 0...
	call v_tecla_pulsada		;9228   ; tecla(tecla_velocidad)
	or a			;922b
	jp nz,suelta_velocidad		;922c   ; si no, a suelta_velocidad
	ld a,003h		;922f   ; de 1 a 2 y al reves
	ld hl,0e36ah		;9231   ; velocidad
	ld c,(hl)			;9234
	sub c			;9235
	ld (0e36ah),a		;9236   ; velocidad
	ld a,007h		;9239   ; p1 = 7
	ld (0e204h),a		;923b   ; p1
	call v_escribe_aviso		;923e   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld hl,0b823h		;9241   ; [0xB823] = 0
	ex de,hl			;9244
	ld a,000h		;9245
	ld (de),a			;9247
	ld a,014h		;9248   ; posicion = columna 20, fila 20
	ld e,a			;924a
	ld a,014h		;924b
	ld d,a			;924d
	ld (0b820h),de		;924e   ; posicion
	ld a,(0e36ah)		;9252   ; escribe_byte(a=velocidad)
	call v_escribe_byte		;9255
	ld hl,00000h		;9258   ; p1 = 0
	ld (0e204h),hl		;925b   ; p1
	ld hl,04708h		;925e   ; p2 = 0x4708
	ld (0e206h),hl		;9261   ; p2
	call v_efecto		;9264   ; p1 = lo que dura cada paso, p2 = los datos
	ld a,0c8h		;9267   ; espera(a=200)
	call v_espera		;9269
suelta_velocidad:
	ld a,(0e37ch)		;926c   ; si tecla(tecla_velocidad) = 0...
	call v_tecla_pulsada		;926f   ; tecla(tecla_velocidad)
	or a			;9272
	jp nz,esta_en_pausa		;9273   ; si no, a esta_en_pausa
	jp suelta_velocidad		;9276
esta_en_pausa:		; Con la pausa se puede mirar el campo: los mandos mueven la camara
	ld a,(0e3b8h)		;9279   ; si pausa <> 0...
	or a			;927c
	jp z,si_se_saca		;927d   ; si no, a si_se_saca
	ld hl,0be05h		;9280   ; [0xBE05 + 3] = 201
	ld bc,00003h		;9283
	add hl,bc			;9286   ; 0xBE05 + 3
	ex de,hl			;9287
	ld a,0c9h		;9288
	ld (de),a			;928a
	jp compone		;928b
si_se_saca:
	ld a,(0e35ah)		;928e   ; si saca <> 0...
	or a			;9291
	jp z,balon_suelto		;9292   ; si no, a balon_suelto
	ld a,(0e3bah)		;9295   ; vueltas_saque = vueltas_saque + 1
	ld c,001h		;9298   ; el que saca lleva el balon
	add a,c			;929a
	ld (0e3bah),a		;929b   ; vueltas saque
	ld a,(0e35ah)		;929e   ; dueno = saca
	ld (0e38ah),a		;92a1   ; dueno
	ld a,000h		;92a4   ; altura = 0
	ld (0e3bch),a		;92a6   ; altura
	ld a,068h		;92a9   ; dibujo_balon = 104
	ld (0e3beh),a		;92ab   ; dibujo balon
balon_suelto:
	ld a,(0e38ah)		;92ae   ; si dueno = 0...
	or a			;92b1
	jp nz,mueve_al_1		;92b2   ; si no, a mueve_al_1
	call vuela_el_balon		;92b5   ; un cuadro del chut: la altura sale de la lista de 0xB8E8
mueve_al_1:
	ld hl,0e164h		;92b8   ; fichas = 0xE164
	ld (0e3c0h),hl		;92bb   ; fichas
	ld hl,0e1b4h		;92be   ; fichas_rival = 0xE1B4
	ld (0e3c2h),hl		;92c1   ; fichas rival
	ld hl,(0e37eh)		;92c4   ; mandos = mandos_1
	ld (0e3c4h),hl		;92c7   ; mandos
	ld a,001h		;92ca   ; equipo = 1
	ld (0e3c6h),a		;92cc   ; equipo
	ld a,008h		;92cf   ; hacia arriba
	ld (0e3c8h),a		;92d1   ; ataca
	ld hl,001c2h		;92d4   ; portero_y = 450
	ld (0e3cah),hl		;92d7   ; portero y
	ld hl,0001eh		;92da   ; gol_y = 30 - 5
	ld bc,00005h		;92dd
	xor a			;92e0
	sbc hl,bc		;92e1
	ld (0e3cch),hl		;92e3   ; gol y
	ld a,(0e38eh)		;92e6   ; portero_x = portero_1
	ld (0e3ceh),a		;92e9   ; portero x
	ld a,(0e390h)		;92ec   ; portero_rival_x = portero_2
	ld (0e3d0h),a		;92ef   ; portero rival x
	ld a,(0e35eh)		;92f2   ; camiseta = camiseta_1
	ld (0e3d2h),a		;92f5   ; camiseta
	ld a,(0e374h)		;92f8   ; activo = activo_1
	ld (0e3d4h),a		;92fb   ; activo
	ld a,(0e376h)		;92fe   ; activo_rival = activo_2
	ld (0e3d6h),a		;9301   ; activo rival
	call mueve_equipo		;9304   ; los cinco jugadores y el portero
	ld a,(0e3d4h)		;9307   ; activo_1 = activo
	ld (0e374h),a		;930a   ; activo 1
	ld a,(0e3ceh)		;930d   ; portero_1 = portero_x
	ld (0e38eh),a		;9310   ; portero 1
	ld a,(0e392h)		;9313   ; pose_portero_1 = dibujo_portero
	ld (0e3d8h),a		;9316   ; pose portero 1
mueve_al_2:
	ld hl,0e1b4h		;9319   ; fichas = 0xE1B4
	ld (0e3c0h),hl		;931c   ; fichas
	ld hl,0e164h		;931f   ; fichas_rival = 0xE164
	ld (0e3c2h),hl		;9322   ; fichas rival
	ld hl,(0e380h)		;9325   ; mandos = mandos_2
	ld (0e3c4h),hl		;9328   ; mandos
	ld a,002h		;932b   ; equipo = 2
	ld (0e3c6h),a		;932d   ; equipo
	ld a,004h		;9330   ; ataca = 4
	ld (0e3c8h),a		;9332   ; ataca
	ld hl,0001eh		;9335   ; portero_y = 30
	ld (0e3cah),hl		;9338   ; portero y
	ld hl,001c2h		;933b   ; gol_y = 450 + 5
	ld bc,00005h		;933e
	add hl,bc			;9341
	ld (0e3cch),hl		;9342   ; gol y
	ld a,(0e390h)		;9345   ; portero_x = portero_2
	ld (0e3ceh),a		;9348   ; portero x
	ld a,(0e38eh)		;934b   ; portero_rival_x = portero_1
	ld (0e3d0h),a		;934e   ; portero rival x
	ld a,(0e360h)		;9351   ; camiseta = camiseta_2
	ld (0e3d2h),a		;9354   ; camiseta
	ld a,(0e376h)		;9357   ; activo = activo_2
	ld (0e3d4h),a		;935a   ; activo
	ld a,(0e374h)		;935d   ; activo_rival = activo_1
	ld (0e3d6h),a		;9360   ; activo rival
	call mueve_equipo		;9363   ; los cinco jugadores y el portero
	ld a,(0e3d4h)		;9366   ; activo_2 = activo
	ld (0e376h),a		;9369   ; activo 2
	ld a,(0e3ceh)		;936c   ; portero_2 = portero_x
	ld (0e390h),a		;936f   ; portero 2
	ld a,(0e392h)		;9372   ; pose_portero_2 = dibujo_portero
	ld (0e3dah),a		;9375   ; pose portero 2
quien_lo_lleva:		; Su nombre va abajo a la derecha
	ld a,0ffh		;9378   ; p_equipo_a = 255
	ld (0e222h),a		;937a   ; p equipo a
	ld hl,(0e38ah)		;937d   ; si dueno <> 0...
	ld a,h			;9380
	or l			;9381
	jp z,L_939B		;9382   ; si no, a 0x939B
	ld a,(0e366h)		;9385   ; p_equipo_a = equipo_1
	ld (0e222h),a		;9388   ; p equipo a
	ld a,(0e38ah)		;938b   ; si dueno = 2...
	ld e,a			;938e
	ld a,002h		;938f
	cp e			;9391
	jp nz,L_939B		;9392   ; si no, a 0x939B
	ld a,(0e368h)		;9395   ; p_equipo_a = equipo_2
	ld (0e222h),a		;9398   ; p equipo a
L_939B:
	ld a,(0e374h)		;939b   ; num = activo_1
	ld (0e216h),a		;939e   ; num
	ld a,(0e38ah)		;93a1   ; si dueno = 2...
	ld e,a			;93a4
	ld a,002h		;93a5
	cp e			;93a7
	jp nz,escribe_nombre_y_reloj		;93a8   ; si no, a escribe_nombre_y_reloj
	ld a,(0e376h)		;93ab   ; num = activo_2
	ld (0e216h),a		;93ae   ; num
escribe_nombre_y_reloj:
	ld a,(0e370h)		;93b1   ; p6 = saque
	ld (0e20eh),a		;93b4   ; p6
	call v_escribe_nombre		;93b7   ; num = el jugador y p_equipo_a = el pais: el nombre del que lleva el balon, en la fila 20 y la columna 8
	call v_pinta_reloj		;93ba   ; los minutos y los segundos que quedan, en la fila 2, columna 25
compone:		; El campo, los porteros, los jugadores y el balon, en el bufer; y el bufer, a la pantalla
	ld a,(0e3beh)		;93bd   ; si dibujo_balon <= 110...
	ld e,a			;93c0
	ld a,06eh		;93c1
	cp e			;93c3
	jp c,y_los_jugadores		;93c4   ; si no, a y_los_jugadores
	call pinta_balon		;93c7
y_los_jugadores:
	call pinta_jugadores		;93ca   ; primero el equipo que lleva el balon, para que quede debajo
	ld hl,(0e206h)		;93cd   ; p1 = p2 & 2 + 450 - 4
	ld bc,00002h		;93d0
	ld a,b			;93d3
	and h			;93d4
	ld h,a			;93d5
	ld a,c			;93d6
	and l			;93d7   ; p2 & 2
	ld l,a			;93d8
	ld bc,001c2h		;93d9
	add hl,bc			;93dc   ; p2 & 2 + 450
	ld bc,00004h		;93dd
	xor a			;93e0
	sbc hl,bc		;93e1
	ld (0e204h),hl		;93e3   ; p1
	ld hl,(0e38eh)		;93e6   ; p2 = portero_1
	ld (0e206h),hl		;93e9   ; p2
	ld hl,00000h		;93ec   ; p4 = 0
	ld (0e20ah),hl		;93ef   ; p4
	ld a,(0e3d8h)		;93f2   ; dibujo = pose_portero_1
	ld (0e3dch),a		;93f5   ; dibujo
	call pinta_de_tabla		;93f8   ; el numero dibujo de la tabla 0x55E8
	ld hl,0001eh		;93fb   ; p1 = 30 + 4
	ld bc,00004h		;93fe
	add hl,bc			;9401
	ld (0e204h),hl		;9402   ; p1
	ld hl,(0e390h)		;9405   ; p2 = portero_2
	ld (0e206h),hl		;9408   ; p2
	ld hl,00080h		;940b   ; p4 = 128
	ld (0e20ah),hl		;940e   ; p4
	ld a,(0e3dah)		;9411   ; dibujo = pose_portero_2
	ld (0e3dch),a		;9414   ; dibujo
	call pinta_de_tabla		;9417   ; el numero dibujo de la tabla 0x55E8
	ld a,(0e3beh)		;941a   ; si dibujo_balon > 110...
	ld e,a			;941d
	ld a,06eh		;941e
	cp e			;9420
	jp nc,la_porteria_de_arriba		;9421   ; si no, a la_porteria_de_arriba
	call pinta_balon		;9424
la_porteria_de_arriba:		; La red tapa a los jugadores
	ld hl,(0e3a2h)		;9427   ; si camara_y <= 50...
	ex de,hl			;942a
	ld hl,00032h		;942b
	xor a			;942e
	sbc hl,de		;942f
	jp c,la_porteria_de_abajo		;9431   ; si no, a la_porteria_de_abajo
	ld hl,00078h		;9434   ; dibujo = 120
	ld (0e3dch),hl		;9437   ; dibujo
	ld hl,00008h		;943a   ; p1 = 8
	ld (0e204h),hl		;943d   ; p1
	ld hl,00044h		;9440   ; p2 = 68
	ld (0e206h),hl		;9443   ; p2
	ld hl,00000h		;9446   ; p4 = 0
	ld (0e20ah),hl		;9449   ; p4
	call pinta_de_tabla		;944c   ; el numero dibujo de la tabla 0x55E8
la_porteria_de_abajo:
	ld hl,(0e3a2h)		;944f   ; si camara_y > 320...
	ex de,hl			;9452
	ld hl,00140h		;9453
	xor a			;9456
	sbc hl,de		;9457
	jp nc,vuelca		;9459   ; si no, a vuelca
	ld hl,00078h		;945c   ; dibujo = 120
	ld (0e3dch),hl		;945f   ; dibujo
	ld hl,001d0h		;9462   ; p1 = 464
	ld (0e204h),hl		;9465   ; p1
	ld hl,00044h		;9468   ; p2 = 68
	ld (0e206h),hl		;946b   ; p2
	ld hl,00080h		;946e   ; p4 = 128
	ld (0e20ah),hl		;9471   ; p4
	call pinta_de_tabla		;9474   ; el numero dibujo de la tabla 0x55E8
vuelca:
	call v_vuelca_campo		;9477   ; 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, desde la fila 1 y la columna 5
	ld hl,0be05h		;947a   ; si [reloj_minutos] | avisado_tiempo = 0...
	ld a,(hl)			;947d
	inc hl			;947e
	ld h,(hl)			;947f
	ld l,a			;9480
	ld bc,(0e3aeh)		;9481   ; avisado tiempo
	ld a,b			;9485
	or h			;9486
	ld h,a			;9487
	ld a,c			;9488
	or l			;9489
	ld l,a			;948a
	ld a,h			;948b
	or l			;948c
	jp nz,se_acabo_el_tiempo		;948d   ; si no, a se_acabo_el_tiempo
	ld a,000h		;9490   ; se avisa una vez
	ld (0e204h),a		;9492   ; p1
	call v_escribe_aviso		;9495   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld a,001h		;9498   ; avisado_tiempo = 1
	ld (0e3aeh),a		;949a   ; avisado tiempo
se_acabo_el_tiempo:		; Mientras hay saque o penalti, no acaba
	ld hl,0be05h		;949d   ; si [reloj_minutos] = 0...
	ld a,(hl)			;94a0
	inc hl			;94a1
	ld h,(hl)			;94a2
	ld l,a			;94a3
	ld a,h			;94a4
	or l			;94a5
	jp nz,hay_que_sacar		;94a6   ; si no, a hay_que_sacar
	ld a,(0e3a0h)		;94a9   ; ni en la prorroga
	ld hl,0e370h		;94ac   ; saque
	ld c,(hl)			;94af
	or c			;94b0   ; penalti | saque
	ld hl,0e384h		;94b1   ; en prorroga
	ld c,(hl)			;94b4
	or c			;94b5   ; penalti | saque | en_prorroga
	or a			;94b6
	jp nz,hay_que_sacar		;94b7   ; si no, a hay_que_sacar
	ld a,0ffh		;94ba   ; saque = 255
	ld (0e370h),a		;94bc   ; saque
hay_que_sacar:		; Diez cuadros y se prepara
	ld a,(0e370h)		;94bf   ; si saque <> 0...
	or a			;94c2
	jp z,otro_cuadro		;94c3   ; si no, a otro_cuadro
	ld a,(0e3deh)		;94c6   ; cuadros_fuera = cuadros_fuera + 1
	ld c,001h		;94c9
	add a,c			;94cb
	ld (0e3deh),a		;94cc   ; cuadros fuera
	ld a,(0e3deh)		;94cf   ; si cuadros_fuera = 10...
	ld e,a			;94d2
	ld a,00ah		;94d3
	cp e			;94d5
	jp nz,otro_cuadro		;94d6   ; si no, a otro_cuadro
	ld a,000h		;94d9   ; cuadros_fuera = 0
	ld (0e3deh),a		;94db   ; cuadros fuera
	ret			;94de
otro_cuadro:
	jp cuadro_de_juego		;94df
pinta_jugadores:		; Primero el equipo que lleva el balon, para que quede debajo
	ld hl,0e164h		;94e2   ; detras = 0xE164
	ld (0e3e0h),hl		;94e5   ; detras
	ld hl,0e1b4h		;94e8   ; delante = 0xE1B4
	ld (0e3e2h),hl		;94eb   ; delante
	ld a,(0e38ah)		;94ee   ; si dueno = 1...
	ld e,a			;94f1
	ld a,001h		;94f2
	cp e			;94f4
	jp nz,los_dos_equipos		;94f5   ; si no, a los_dos_equipos
	ld hl,0e1b4h		;94f8   ; detras = 0xE1B4
	ld (0e3e0h),hl		;94fb   ; detras
	ld hl,0e164h		;94fe   ; delante = 0xE164
	ld (0e3e2h),hl		;9501   ; delante
los_dos_equipos:
	ld hl,(0e3e0h)		;9504   ; ficha_i = detras
	ld (0e21ch),hl		;9507   ; ficha i
	ld a,001h		;950a   ; i = 1
	ld (0e21eh),a		;950c   ; i
	ld a,002h		;950f   ; fin_i = 2
	ld (0e252h),a		;9511   ; fin i
uno_a_uno:
	ld a,001h		;9514   ; num = 1
	ld (0e216h),a		;9516   ; num
	ld a,005h		;9519   ; fin_num = 5
	ld (0e24ah),a		;951b   ; fin num
pinta_uno:
	ld hl,(0e21ch)		;951e   ; p1 = [ficha_i]
	ld a,(hl)			;9521
	inc hl			;9522
	ld h,(hl)			;9523
	ld l,a			;9524
	ld (0e204h),hl		;9525   ; p1
	ld hl,(0e21ch)		;9528   ; p2 = [ficha_i + 2].b
	ld bc,00002h		;952b
	add hl,bc			;952e   ; ficha_i + 2
	ld l,(hl)			;952f
	ld h,000h		;9530
	ld (0e206h),hl		;9532   ; p2
	ld hl,(0e21ch)		;9535   ; dibujo = [ficha_i + 3].b
	ld bc,00003h		;9538
	add hl,bc			;953b   ; ficha_i + 3
	ld l,(hl)			;953c
	ld h,000h		;953d
	ld (0e3dch),hl		;953f   ; dibujo
	ld hl,(0e21ch)		;9542   ; p4 = [ficha_i + 4]
	ld bc,00004h		;9545
	add hl,bc			;9548   ; ficha_i + 4
	ld a,(hl)			;9549
	ld (0e20ah),a		;954a   ; p4
	ld hl,(0e204h)		;954d   ; si camara_y >= p1 + 16...
	ld bc,00010h		;9550
	add hl,bc			;9553
	ex de,hl			;9554   ; los que no se ven: una flecha en el borde
	ld hl,(0e3a2h)		;9555   ; camara y
	xor a			;9558
	sbc hl,de		;9559
	jp c,por_abajo		;955b   ; si no, a por_abajo
	ld hl,(0e3a2h)		;955e   ; p1 = camara_y - 4
	ld bc,00004h		;9561
	xor a			;9564
	sbc hl,bc		;9565
	ld (0e204h),hl		;9567   ; p1
	ld hl,00084h		;956a   ; dibujo = 132
	ld (0e3dch),hl		;956d   ; dibujo
	ld hl,00003h		;9570   ; si 1 = 3...
	ex de,hl			;9573
	ld hl,00001h		;9574
	xor a			;9577
	sbc hl,de		;9578
	jp nz,por_abajo		;957a   ; si no, a por_abajo
	ld hl,(0e3a2h)		;957d   ; p1 = camara_y
	ld (0e204h),hl		;9580   ; p1
por_abajo:
	ld hl,(0e204h)		;9583   ; si camara_y + 136 < p1...
	ex de,hl			;9586
	ld hl,(0e3a2h)		;9587   ; camara y
	ld bc,00088h		;958a
	add hl,bc			;958d   ; camara_y + 136
	xor a			;958e
	sbc hl,de		;958f
	jp nc,por_la_izquierda		;9591   ; si no, a por_la_izquierda
	ld hl,(0e3a2h)		;9594   ; p1 = camara_y + 140
	ld bc,0008ch		;9597
	add hl,bc			;959a
	ld (0e204h),hl		;959b   ; p1
	ld hl,00084h		;959e   ; dibujo = 132
	ld (0e3dch),hl		;95a1   ; dibujo
	ld hl,00003h		;95a4   ; si 1 = 3...
	ex de,hl			;95a7
	ld hl,00001h		;95a8
	xor a			;95ab
	sbc hl,de		;95ac
	jp nz,por_la_izquierda		;95ae   ; si no, a por_la_izquierda
	ld hl,(0e3a2h)		;95b1   ; p1 = camara_y + 141
	ld bc,0008dh		;95b4
	add hl,bc			;95b7
	ld (0e204h),hl		;95b8   ; p1
por_la_izquierda:
	ld hl,(0e206h)		;95bb   ; si camara_x >= p2 + 8...
	ld bc,00008h		;95be
	add hl,bc			;95c1   ; p2 + 8
	ex de,hl			;95c2
	ld hl,(0e3a4h)		;95c3   ; camara x
	xor a			;95c6
	sbc hl,de		;95c7
	jp c,por_la_derecha		;95c9   ; si no, a por_la_derecha
	ld hl,00084h		;95cc   ; dibujo = 132
	ld (0e3dch),hl		;95cf   ; dibujo
	ld hl,(0e3a4h)		;95d2   ; p2 = (camara_x + 0xFFFE) & 0xFFFF + 1
	ld bc,0fffeh		;95d5
	add hl,bc			;95d8   ; camara_x + 0xFFFE
	ld bc,0ffffh		;95d9
	ld a,b			;95dc
	and h			;95dd
	ld h,a			;95de
	ld a,c			;95df
	and l			;95e0   ; (camara_x + 0xFFFE) & 0xFFFF
	ld l,a			;95e1
	ld bc,00001h		;95e2
	add hl,bc			;95e5
	ld (0e206h),hl		;95e6   ; p2
por_la_derecha:
	ld hl,(0e206h)		;95e9   ; si camara_x + 68 < p2...
	ex de,hl			;95ec
	ld hl,(0e3a4h)		;95ed   ; camara x
	ld bc,00044h		;95f0
	add hl,bc			;95f3   ; camara_x + 68
	xor a			;95f4
	sbc hl,de		;95f5
	jp nc,pintalo		;95f7   ; si no, a pintalo
	ld hl,00084h		;95fa   ; dibujo = 132
	ld (0e3dch),hl		;95fd   ; dibujo
	ld hl,(0e3a4h)		;9600   ; p2 = (camara_x + 70) & 0xFFFF + 0
	ld bc,00046h		;9603
	add hl,bc			;9606   ; camara_x + 70
	ld bc,0ffffh		;9607
	ld a,b			;960a
	and h			;960b
	ld h,a			;960c
	ld a,c			;960d
	and l			;960e   ; (camara_x + 70) & 0xFFFF
	ld l,a			;960f
	ld bc,00000h		;9610
	add hl,bc			;9613
	ld (0e206h),hl		;9614   ; p2
pintalo:
	call pinta_de_tabla		;9617   ; el numero dibujo de la tabla 0x55E8
	ld hl,(0e21ch)		;961a   ; ficha_i = ficha_i + 16
	ld bc,00010h		;961d
	add hl,bc			;9620
	ld (0e21ch),hl		;9621   ; ficha i
	ld hl,0e216h		;9624   ; num = num + 1
	inc (hl)			;9627
	ld a,(0e24ah)		;9628   ; si fin_num < num...
	cp (hl)			;962b
	jp nc,pinta_uno		;962c   ; si no, a pinta_uno
	ld hl,(0e3e2h)		;962f   ; ficha_i = delante
	ld (0e21ch),hl		;9632   ; ficha i
	ld hl,0e21eh		;9635   ; i = i + 1
	inc (hl)			;9638
	ld a,(0e252h)		;9639   ; si fin_i < i...
	cp (hl)			;963c
	jp nc,uno_a_uno		;963d   ; si no, a uno_a_uno
	ld a,(0e372h)		;9640   ; si en_vuelo = 0...
	or a			;9643
	jp nz,marca_donde_cae		;9644   ; si no, a marca_donde_cae
	ret			;9647
marca_donde_cae:		; Una cruz donde va a caer el balon
	ld hl,(0e3e4h)		;9648   ; p1 = cae_y + 8
	ld bc,00008h		;964b
	add hl,bc			;964e
	ld (0e204h),hl		;964f   ; p1
	ld hl,(0e3e6h)		;9652   ; p2 = cae_x + 4
	ld bc,00004h		;9655
	add hl,bc			;9658
	ld (0e206h),hl		;9659   ; p2
	ld hl,00084h		;965c   ; dibujo = 132
	ld (0e3dch),hl		;965f   ; dibujo
	ld a,044h		;9662   ; p4 = 68
	ld (0e20ah),a		;9664   ; p4
	ld a,003h		;9667   ; si 1 < 3...
	ld e,a			;9669
	ld a,001h		;966a
	cp e			;966c
	jp nc,pinta_cruz		;966d   ; si no, a pinta_cruz
	ld hl,00086h		;9670   ; dibujo = 134
	ld (0e3dch),hl		;9673   ; dibujo
	ld a,000h		;9676   ; p4 = 0
	ld (0e20ah),a		;9678   ; p4
pinta_cruz:
	jp pinta_de_tabla		;967b
dibujo_por_giro:		; Segun el mando que lleva; 255 es el de antes. El bit 7 lo pone del reves
	ld hl,(0e3eah)		;967e   ; dibujo_giro = [mando + tabla_giro]
	ld bc,(0e3ech)		;9681   ; tabla giro
	add hl,bc			;9685   ; mando + tabla_giro
	ld a,(hl)			;9686
	ld (0e3e8h),a		;9687   ; dibujo giro
	ld a,(0e3e8h)		;968a   ; si dibujo_giro = 255...
	ld e,a			;968d
	ld a,0ffh		;968e
	cp e			;9690
	jp nz,giro_bueno		;9691   ; si no, a giro_bueno
	ld a,(0e3eeh)		;9694   ; dibujo_giro = giro_antes
	ld (0e3e8h),a		;9697   ; dibujo giro
giro_bueno:
	ld a,(0e3e8h)		;969a   ; giro_antes = dibujo_giro
	ld (0e3eeh),a		;969d   ; giro antes
	ld a,(0e3e8h)		;96a0   ; espejo = dibujo_giro & 128
	ld c,080h		;96a3
	and c			;96a5
	ld (0e3f0h),a		;96a6   ; espejo
	ld a,(0e3e8h)		;96a9   ; dibujo_giro = dibujo_giro & 127
	ld c,07fh		;96ac
	and c			;96ae
	ld (0e3e8h),a		;96af   ; dibujo giro
	ld a,(0e3d2h)		;96b2   ; p4 = camiseta + espejo
	ld hl,0e3f0h		;96b5   ; espejo
	ld c,(hl)			;96b8
	add a,c			;96b9
	ld (0e20ah),a		;96ba   ; p4
	ret			;96bd
pinta_de_tabla:		; El numero dibujo de la tabla 0x55E8
	ld hl,055e8h		;96be   ; p3 = [0x55E8 + dibujo] + 0x5670
	ld bc,(0e3dch)		;96c1   ; dibujo
	add hl,bc			;96c5   ; 0x55E8 + dibujo
	ld a,(hl)			;96c6
	inc hl			;96c7
	ld h,(hl)			;96c8
	ld l,a			;96c9
	ld bc,05670h		;96ca   ; dibujos
	add hl,bc			;96cd
	ld (0e208h),hl		;96ce   ; p3
	call v_pinta_dibujo		;96d1   ; p1 = linea, p2 = columna, p3 = el dibujo (lineas, bytes y datos: cada byte de mascara lleva detras el suyo), p4 bit 7: de abajo arriba; bits 0 y 6: camiseta del color del campo
	ret			;96d4
pinta_balon:
	ld hl,(0e3a6h)		;96d5   ; si balon_y - 1 > 480...
	ld bc,00001h		;96d8
	xor a			;96db
	sbc hl,bc		;96dc   ; balon_y - 1
	ex de,hl			;96de
	ld hl,001e0h		;96df
	xor a			;96e2
	sbc hl,de		;96e3
	jp nc,dentro_a_lo_ancho		;96e5   ; si no, a dentro_a_lo_ancho
	ret			;96e8
dentro_a_lo_ancho:
	ld a,(0e3a8h)		;96e9   ; si balon_x - 1 > 188...
	ld c,001h		;96ec
	sub c			;96ee   ; balon_x - 1
	ld e,a			;96ef
	ld a,0bch		;96f0
	cp e			;96f2
	jp nc,esta_en_el_aire		;96f3   ; si no, a esta_en_el_aire
	ret			;96f6
esta_en_el_aire:
	ld a,(0e396h)		;96f7   ; si banda | lo_tiene_portero <> 0...
	ld hl,0e3b4h		;96fa   ; lo tiene portero
	ld c,(hl)			;96fd
	or c			;96fe   ; banda | lo_tiene_portero
	or a			;96ff
	jp z,con_sombra		;9700   ; si no, a con_sombra
	ret			;9703
con_sombra:		; Alto, el balon se separa de su sombra
	ld a,(0e3beh)		;9704   ; si dibujo_balon > 110...
	ld e,a			;9707
	ld a,06eh		;9708
	cp e			;970a
	jp nc,el_balon		;970b   ; si no, a el_balon
	ld hl,(0e3beh)		;970e   ; p1 = dibujo_balon - 110 + balon_y
	ld bc,0006eh		;9711
	xor a			;9714
	sbc hl,bc		;9715   ; dibujo_balon - 110
	ld bc,(0e3a6h)		;9717   ; balon y
	add hl,bc			;971b
	ld (0e204h),hl		;971c   ; p1
	ld hl,(0e3beh)		;971f   ; p2 = dibujo_balon - 110 + balon_x
	ld bc,0006eh		;9722
	xor a			;9725
	sbc hl,bc		;9726   ; dibujo_balon - 110
	ld bc,(0e3a8h)		;9728   ; balon x
	add hl,bc			;972c
	ld (0e206h),hl		;972d   ; p2
	ld a,076h		;9730   ; dibujo = 118
	ld (0e3dch),a		;9732   ; dibujo
	ld hl,00000h		;9735   ; p4 = 0
	ld (0e20ah),hl		;9738   ; p4
	call pinta_de_tabla		;973b   ; el numero dibujo de la tabla 0x55E8
	ld a,(0e3beh)		;973e   ; si dibujo_balon > 116...
	ld e,a			;9741
	ld a,074h		;9742
	cp e			;9744
	jp nc,el_balon		;9745   ; si no, a el_balon
	ld a,074h		;9748   ; dibujo_balon = 116
	ld (0e3beh),a		;974a   ; dibujo balon
el_balon:
	ld hl,(0e3a6h)		;974d   ; p1 = balon_y
	ld (0e204h),hl		;9750   ; p1
	ld hl,(0e3a8h)		;9753   ; p2 = balon_x
	ld (0e206h),hl		;9756   ; p2
	ld a,(0e3beh)		;9759   ; dibujo = dibujo_balon
	ld (0e3dch),a		;975c   ; dibujo
	ld hl,00000h		;975f   ; p4 = 0
	ld (0e20ah),hl		;9762   ; p4
	call pinta_de_tabla		;9765   ; el numero dibujo de la tabla 0x55E8
	ret			;9768
vuela_el_balon:		; Un cuadro del chut: la altura sale de la lista de 0xB8E8
	ld hl,(0e3f2h)		;9769   ; altura = [vuelo]
	ld a,(hl)			;976c
	ld (0e3bch),a		;976d   ; altura
	ld a,(0e3bch)		;9770   ; si altura = 0...
	ld e,a			;9773
	ld a,000h		;9774
	cp e			;9776
	jp nz,sigue_volando		;9777   ; si no, a sigue_volando
	ld a,000h		;977a   ; en_vuelo = 0
	ld (0e372h),a		;977c   ; en vuelo
	ret			;977f
sigue_volando:
	ld hl,(0e3f2h)		;9780   ; vuelo = vuelo + 1
	ld bc,00001h		;9783
	add hl,bc			;9786
	ld (0e3f2h),hl		;9787   ; vuelo
	ld a,068h		;978a   ; dibujo_balon = 104 + altura
	ld hl,0e3bch		;978c   ; altura
	ld c,(hl)			;978f
	add a,c			;9790
	ld (0e3beh),a		;9791   ; dibujo balon
	ld a,(0e398h)		;9794   ; si gol <> 0...
	or a			;9797
	jp z,cuanto_avanza		;9798   ; si no, a cuanto_avanza
	call rebota_en_la_red		;979b   ; con un gol, el balon se queda dentro de la porteria
cuanto_avanza:		; Raso o muy alto, cuatro lineas y dos pasos; a media altura, ocho; por encima de 6, dieciseis
	ld a,(0e3f4h)		;979e   ; mando = rumbo_balon
	ld (0e3eah),a		;97a1   ; mando
	ld hl,00008h		;97a4   ; paso_y = 8
	ld (0e3f6h),hl		;97a7   ; paso y
	ld hl,00004h		;97aa   ; paso_x = 4
	ld (0e3f8h),hl		;97ad   ; paso x
	ld hl,(0e3bch)		;97b0   ; si altura <= 2...
	ex de,hl			;97b3
	ld hl,00002h		;97b4
	xor a			;97b7
	sbc hl,de		;97b8
	jp c,va_alto		;97ba   ; si no, a va_alto
	ld hl,00004h		;97bd   ; paso_y = 4
	ld (0e3f6h),hl		;97c0   ; paso y
	ld hl,00002h		;97c3   ; paso_x = 2
	ld (0e3f8h),hl		;97c6   ; paso x
va_alto:
	ld a,(0e3bch)		;97c9   ; si altura > 6...
	ld e,a			;97cc
	ld a,006h		;97cd
	cp e			;97cf
	jp nc,primer_cuadro		;97d0   ; si no, a primer_cuadro
	ld hl,00010h		;97d3   ; paso_y = 16
	ld (0e3f6h),hl		;97d6   ; paso y
	ld a,008h		;97d9   ; paso_x = 8
	ld (0e3f8h),a		;97db   ; paso x
primer_cuadro:
	ld a,(0e372h)		;97de   ; si en_vuelo = 2...
	ld e,a			;97e1
	ld a,002h		;97e2   ; 2: recien chutado
	cp e			;97e4
	jp nz,si_cae_fuera_frena		;97e5   ; si no, a si_cae_fuera_frena
	ld a,001h		;97e8   ; en_vuelo = 1
	ld (0e372h),a		;97ea   ; en vuelo
	ld hl,00010h		;97ed   ; paso_y = 16
	ld (0e3f6h),hl		;97f0   ; paso y
	ld a,008h		;97f3   ; paso_x = 8
	ld (0e3f8h),a		;97f5   ; paso x
si_cae_fuera_frena:
	ld hl,(0e3a6h)		;97f8   ; si balon_y - 40 > 392...
	ld bc,00028h		;97fb
	xor a			;97fe
	sbc hl,bc		;97ff   ; balon_y - 40
	ex de,hl			;9801
	ld hl,00188h		;9802
	xor a			;9805
	sbc hl,de		;9806
	jp nc,y_a_lo_ancho		;9808   ; si no, a y_a_lo_ancho
	ld hl,(0e3e4h)		;980b   ; si cae_y - 24 > 432...
	ld bc,00018h		;980e
	xor a			;9811
	sbc hl,bc		;9812   ; cae_y - 24
	ex de,hl			;9814
	ld hl,001b0h		;9815
	xor a			;9818
	sbc hl,de		;9819
	jp nc,y_a_lo_ancho		;981b   ; si no, a y_a_lo_ancho
	ld hl,00004h		;981e   ; paso_y = 4
	ld (0e3f6h),hl		;9821   ; paso y
	ld hl,00002h		;9824   ; paso_x = 2
	ld (0e3f8h),hl		;9827   ; paso x
y_a_lo_ancho:
	ld hl,(0e3a8h)		;982a   ; si balon_x - 15 > 227...
	ld bc,0000fh		;982d
	xor a			;9830
	sbc hl,bc		;9831   ; balon_x - 15
	ex de,hl			;9833
	ld hl,000e3h		;9834
	xor a			;9837
	sbc hl,de		;9838
	jp nc,cae_dentro		;983a   ; si no, a cae_dentro
	ld a,(0e3e6h)		;983d   ; si cae_x - 12 > 230...
	ld c,00ch		;9840
	sub c			;9842   ; cae_x - 12
	ld e,a			;9843
	ld a,0e6h		;9844
	cp e			;9846
	jp nc,cae_dentro		;9847   ; si no, a cae_dentro
	ld hl,00004h		;984a   ; paso_y = 4
	ld (0e3f6h),hl		;984d   ; paso y
	ld hl,00002h		;9850   ; paso_x = 2
	ld (0e3f8h),hl		;9853   ; paso x
cae_dentro:
	ld hl,(0e3e4h)		;9856   ; si cae_y - 24 > 432...
	ld bc,00018h		;9859
	xor a			;985c
	sbc hl,bc		;985d   ; cae_y - 24
	ex de,hl			;985f
	ld hl,001b0h		;9860
	xor a			;9863
	sbc hl,de		;9864
	jp nc,en_corner		;9866   ; si no, a en_corner
	ld a,(0e3e6h)		;9869   ; si cae_x - 60 <= 56...
	ld c,03ch		;986c
	sub c			;986e   ; cae_x - 60
	ld e,a			;986f
	ld a,038h		;9870
	cp e			;9872
	jp c,en_corner		;9873   ; si no, a en_corner
	ld a,(0e3bch)		;9876   ; si altura > 10...
	ld e,a			;9879
	ld a,00ah		;987a
	cp e			;987c
	jp nc,en_corner		;987d   ; si no, a en_corner
	ld a,(0e3bch)		;9880   ; altura = altura & 2 + 8
	ld c,002h		;9883
	and c			;9885   ; altura & 2
	ld c,008h		;9886
	add a,c			;9888
	ld (0e3bch),a		;9889   ; altura
en_corner:
	ld a,(0e39eh)		;988c   ; si de_corner_2 <> 0...
	or a			;988f
	jp z,en_penalti		;9890   ; si no, a en_penalti
	ld hl,(0e3f8h)		;9893   ; paso_y = paso_x
	ld (0e3f6h),hl		;9896   ; paso y
en_penalti:
	ld hl,(0e3a0h)		;9899   ; si penalti <> 0...
	ld a,h			;989c
	or l			;989d
	jp z,lo_mueve		;989e   ; si no, a lo_mueve
	ld a,(0e3f8h)		;98a1   ; paso_x = paso_x / 2
	ld c,002h		;98a4
	call v_divide_8		;98a6
	ld (0e3f8h),a		;98a9   ; paso x
lo_mueve:
	call velocidad_del_mando		;98ac
	ld hl,(0e3a6h)		;98af   ; balon_y = balon_y + vel_y
	ld bc,(0e3fah)		;98b2   ; vel y
	add hl,bc			;98b6
	ld (0e3a6h),hl		;98b7   ; balon y
	ld hl,(0e3a6h)		;98ba   ; si balon_y > 480...
	ex de,hl			;98bd
	ld hl,001e0h		;98be
	xor a			;98c1
	sbc hl,de		;98c2
	jp nc,y_de_lado		;98c4   ; si no, a y_de_lado
	ld hl,001e0h		;98c7   ; balon_y = 480
	ld (0e3a6h),hl		;98ca   ; balon y
	ld hl,(0e3fah)		;98cd   ; si vel_y es negativo...
	ex de,hl			;98d0
	ld hl,08000h		;98d1
	xor a			;98d4
	sbc hl,de		;98d5
	jp nc,y_de_lado		;98d7   ; si no, a y_de_lado
	ld hl,00000h		;98da   ; balon_y = 0
	ld (0e3a6h),hl		;98dd   ; balon y
y_de_lado:
	ld a,(0e3a8h)		;98e0   ; balon_x = balon_x + vel_x
	ld hl,0e3fch		;98e3   ; vel x
	ld c,(hl)			;98e6
	add a,c			;98e7
	ld (0e3a8h),a		;98e8   ; balon x
	ld a,(0e3a8h)		;98eb   ; si balon_x > 190...
	ld e,a			;98ee
	ld a,0beh		;98ef
	cp e			;98f1
	jp nc,mira_si_sale		;98f2   ; si no, a mira_si_sale
	ld a,0beh		;98f5   ; balon_x = 190
	ld (0e3a8h),a		;98f7   ; balon x
	ld a,(0e3fch)		;98fa   ; si vel_x > 128...
	ld e,a			;98fd
	ld a,080h		;98fe
	cp e			;9900
	jp nc,mira_si_sale		;9901   ; si no, a mira_si_sale
	ld a,000h		;9904   ; balon_x = 0
	ld (0e3a8h),a		;9906   ; balon x
mira_si_sale:
	jp mira_fuera		;9909
rebota_en_la_red:		; Con un gol, el balon se queda dentro de la porteria
	ld hl,(0e3a6h)		;990c   ; si balon_y - 10 > 460...
	ld bc,0000ah		;990f
	xor a			;9912
	sbc hl,bc		;9913   ; balon_y - 10
	ex de,hl			;9915
	ld hl,001cch		;9916
	xor a			;9919
	sbc hl,de		;991a
	jp nc,y_en_los_lados		;991c   ; si no, a y_en_los_lados
	ld a,(0e3f4h)		;991f   ; rumbo_balon = rumbo_balon ^ 12
	ld c,00ch		;9922
	xor c			;9924
	ld (0e3f4h),a		;9925   ; rumbo balon
y_en_los_lados:
	ld a,(0e3a8h)		;9928   ; si balon_x - 71 > 34...
	ld c,047h		;992b
	sub c			;992d   ; balon_x - 71
	ld e,a			;992e
	ld a,022h		;992f
	cp e			;9931
	jp nc,fin_del_rebote		;9932   ; si no, a fin_del_rebote
	ld a,(0e3f4h)		;9935   ; rumbo_balon = rumbo_balon ^ 3
	ld c,003h		;9938
	xor c			;993a
	ld (0e3f4h),a		;993b   ; rumbo balon
fin_del_rebote:
	ret			;993e
lleva_el_balon:		; Va por delante de los pies del que lo tiene
	ld a,(0e396h)		;993f   ; si banda <> 0...
	or a			;9942
	jp z,a_los_pies_del_jugador		;9943   ; si no, a a_los_pies_del_jugador
	ld hl,(0e3feh)		;9946   ; balon_y = y
	ld (0e3a6h),hl		;9949   ; balon y
	ld a,(0e400h)		;994c   ; balon_x = x
	ld (0e3a8h),a		;994f   ; balon x
	ret			;9952
a_los_pies_del_jugador:
	ld a,000h		;9953   ; en_vuelo = 0
	ld (0e372h),a		;9955   ; en vuelo
	ld a,(0e35ah)		;9958   ; si saca <> 0...
	or a			;995b
	jp z,limpia_marcas		;995c   ; si no, a limpia_marcas
	ld a,000h		;995f   ; altura = 0
	ld (0e3bch),a		;9961   ; altura
limpia_marcas:
	ld a,(0e35ah)		;9964   ; si saca = 0...
	or a			;9967
	jp nz,que_lado		;9968   ; si no, a que_lado
	ld a,000h		;996b   ; de_corner_2 = 0
	ld (0e39eh),a		;996d   ; de corner 2
	ld a,(0e3deh)		;9970   ; si cuadros_fuera = 0...
	or a			;9973
	jp nz,que_lado		;9974   ; si no, a que_lado
	ld a,000h		;9977   ; penalti = 0
	ld (0e3a0h),a		;9979   ; penalti
que_lado:
	ld a,(0e3eah)		;997c   ; giro = mando + mando
	ld hl,0e3eah		;997f   ; mando
	ld c,(hl)			;9982
	add a,c			;9983
	ld (0e402h),a		;9984   ; giro
	ld hl,(0e35ah)		;9987   ; si saca <> 0...
	ld a,h			;998a
	or l			;998b
	jp z,sitio_segun_giro		;998c   ; si no, a sitio_segun_giro
	ld a,(0e3c8h)		;998f   ; giro = ataca + ataca
	ld hl,0e3c8h		;9992   ; ataca
	ld c,(hl)			;9995
	add a,c			;9996
	ld (0e402h),a		;9997   ; giro
	ld hl,(0e39ch)		;999a   ; si de_corner <> 0...
	ld a,h			;999d
	or l			;999e
	jp z,sitio_segun_giro		;999f   ; si no, a sitio_segun_giro
	ld a,(0e3eah)		;99a2   ; giro = (mando + mando) & 6
	ld hl,0e3eah		;99a5   ; mando
	ld c,(hl)			;99a8
	add a,c			;99a9
	ld c,006h		;99aa
	and c			;99ac
	ld (0e402h),a		;99ad   ; giro
sitio_segun_giro:
	ld a,(0e402h)		;99b0   ; a_los_pies = giro - 2
	ld c,002h		;99b3
	sub c			;99b5
	ld (0e404h),a		;99b6   ; a los pies
	ld hl,(0e406h)		;99b9   ; si accion = 3...
	ex de,hl			;99bc
	ld hl,00003h		;99bd   ; 3: entra al suelo
	xor a			;99c0
	sbc hl,de		;99c1
	jp nz,segun_la_accion		;99c3   ; si no, a segun_la_accion
	ld a,(0e402h)		;99c6   ; a_los_pies = giro + 78
	ld c,04eh		;99c9
	add a,c			;99cb
	ld (0e404h),a		;99cc   ; a los pies
segun_la_accion:
	ld a,(0e406h)		;99cf   ; si accion = 1...
	ld e,a			;99d2
	ld a,001h		;99d3   ; 1: se para
	cp e			;99d5
	jp nz,pone_el_balon		;99d6   ; si no, a pone_el_balon
	ld a,(0e408h)		;99d9   ; a_los_pies = cuadro * 20 + giro - 2
	ld c,014h		;99dc
	call v_multiplica_8		;99de   ; cuadro * 20
	ld hl,0e402h		;99e1   ; giro
	ld c,(hl)			;99e4
	add a,c			;99e5   ; cuadro * 20 + giro
	ld c,002h		;99e6
	sub c			;99e8
	ld (0e404h),a		;99e9   ; a los pies
	ld hl,(0e406h)		;99ec   ; si accion = 3...
	ex de,hl			;99ef
	ld hl,00003h		;99f0   ; 3: entra al suelo
	xor a			;99f3
	sbc hl,de		;99f4
	jp nz,pone_el_balon		;99f6   ; si no, a pone_el_balon
	ld a,(0e402h)		;99f9   ; a_los_pies = giro + 78
	ld c,04eh		;99fc
	add a,c			;99fe
	ld (0e404h),a		;99ff   ; a los pies
pone_el_balon:
	ld hl,0b8e7h		;9a02   ; balon_x = [0xB8E7 + a_los_pies] + x - 16
	ld bc,(0e404h)		;9a05   ; a los pies
	add hl,bc			;9a09   ; 0xB8E7 + a_los_pies
	ld a,(hl)			;9a0a
	ld hl,0e400h		;9a0b   ; x
	ld c,(hl)			;9a0e
	add a,c			;9a0f   ; [0xB8E7 + a_los_pies] + x
	ld c,010h		;9a10
	sub c			;9a12
	ld (0e3a8h),a		;9a13   ; balon x
	ld hl,0b8e7h		;9a16   ; balon_y = [0xB8E7 + a_los_pies + 1].b + y - 16
	ld bc,(0e404h)		;9a19   ; a los pies
	add hl,bc			;9a1d   ; 0xB8E7 + a_los_pies
	ld bc,00001h		;9a1e
	add hl,bc			;9a21   ; 0xB8E7 + a_los_pies + 1
	ld l,(hl)			;9a22
	ld h,000h		;9a23
	ld bc,(0e3feh)		;9a25   ; y
	add hl,bc			;9a29   ; [0xB8E7 + a_los_pies + 1].b + y
	ld bc,00010h		;9a2a
	xor a			;9a2d
	sbc hl,bc		;9a2e
	ld (0e3a6h),hl		;9a30   ; balon y
	ld a,000h		;9a33   ; conduce = 0
	ld (0e40ah),a		;9a35   ; conduce
	ld hl,(0e3fah)		;9a38   ; si vel_y + vel_x <> 0...
	ld bc,(0e3fch)		;9a3b   ; vel x
	add hl,bc			;9a3f   ; vel_y + vel_x
	ld a,h			;9a40
	or l			;9a41
	jp z,mira_fuera		;9a42   ; si no, a mira_fuera
	ld a,(0e3bch)		;9a45   ; da un botecito
	ld c,002h		;9a48
	add a,c			;9a4a   ; altura + 2
	ld c,002h		;9a4b
	and c			;9a4d
	ld (0e3bch),a		;9a4e   ; altura
	ld a,001h		;9a51   ; conduce = 1
	ld (0e40ah),a		;9a53   ; conduce
mira_fuera:
	ld a,(0e3b2h)		;9a56   ; si cuadro_parada > 10...
	ld e,a			;9a59
	ld a,00ah		;9a5a
	cp e			;9a5c
	jp nc,nadie_lo_saca		;9a5d   ; si no, a nadie_lo_saca
	jp sigue_en_juego		;9a60
nadie_lo_saca:
	ld a,(0e396h)		;9a63   ; si banda | parada <> 0...
	ld hl,0e3b0h		;9a66   ; parada
	ld c,(hl)			;9a69
	or c			;9a6a   ; banda | parada
	or a			;9a6b
	jp z,sigue_en_juego		;9a6c   ; si no, a sigue_en_juego
	ret			;9a6f
sigue_en_juego:
	ld a,068h		;9a70   ; dibujo_balon = 104 + altura
	ld hl,0e3bch		;9a72   ; altura
	ld c,(hl)			;9a75
	add a,c			;9a76
	ld (0e3beh),a		;9a77   ; dibujo balon
	ld a,(0e3fch)		;9a7a   ; balon_vx = vel_x
	ld (0e40ch),a		;9a7d   ; balon vx
	ld hl,(0e3fah)		;9a80   ; balon_vy = vel_y
	ld (0e40eh),hl		;9a83   ; balon vy
	ld a,(0e38ch)		;9a86   ; si falta <> 0...
	or a			;9a89
	jp z,si_no_hay_saque		;9a8a   ; si no, a si_no_hay_saque
	jp pita_falta		;9a8d
si_no_hay_saque:
	ld a,(0e370h)		;9a90   ; si saque <> 0...
	or a			;9a93
	jp z,linea_de_gol		;9a94   ; si no, a linea_de_gol
	ret			;9a97
linea_de_gol:		; La 22 y la 457
	ld hl,(0e3a6h)		;9a98   ; si balon_y - 22 > 435...
	ld bc,00016h		;9a9b
	xor a			;9a9e
	sbc hl,bc		;9a9f   ; balon_y - 22
	ex de,hl			;9aa1
	ld hl,001b3h		;9aa2
	xor a			;9aa5
	sbc hl,de		;9aa6
	jp nc,linea_de_banda		;9aa8   ; si no, a linea_de_banda
	call por_el_fondo		;9aab
	jp recuerda_donde		;9aae
linea_de_banda:		; Las columnas 11 y 165
	ld hl,(0e3a8h)		;9ab1   ; si balon_x - 11 > 154...
	ld bc,0000bh		;9ab4
	xor a			;9ab7
	sbc hl,bc		;9ab8   ; balon_x - 11
	ex de,hl			;9aba
	ld hl,0009ah		;9abb
	xor a			;9abe
	sbc hl,de		;9abf
	jp nc,recuerda_donde		;9ac1   ; si no, a recuerda_donde
	ld hl,00001h		;9ac4   ; FUERA
	ld (0e204h),hl		;9ac7   ; p1
	call v_escribe_aviso		;9aca   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	call de_banda		;9acd
recuerda_donde:
	ld hl,(0e3a8h)		;9ad0   ; antes_x = balon_x
	ld (0e388h),hl		;9ad3   ; antes x
	ld hl,(0e3a6h)		;9ad6   ; antes_y = balon_y
	ld (0e386h),hl		;9ad9   ; antes y
	ret			;9adc
de_banda:
	ld a,006h		;9add   ; saque = 6
	ld (0e370h),a		;9adf   ; saque
	ld hl,(0e3a6h)		;9ae2   ; si balon_y > 242...
	ex de,hl			;9ae5
	ld hl,000f2h		;9ae6
	xor a			;9ae9
	sbc hl,de		;9aea
	jp nc,de_que_lado		;9aec   ; si no, a de_que_lado
	ld a,008h		;9aef   ; saque = 8
	ld (0e370h),a		;9af1   ; saque
de_que_lado:
	ld a,(0e3a8h)		;9af4   ; si balon_x > 88...
	ld e,a			;9af7
	ld a,058h		;9af8
	cp e			;9afa
	jp nc,saca_de_banda		;9afb   ; si no, a saca_de_banda
	ld a,(0e370h)		;9afe   ; saque = saque + 1
	ld c,001h		;9b01
	add a,c			;9b03
	ld (0e370h),a		;9b04   ; saque
saca_de_banda:
	jp para_el_1		;9b07
por_el_fondo:
	ld hl,(0e3a8h)		;9b0a   ; si balon_x - 62 > 52...
	ld bc,0003eh		;9b0d
	xor a			;9b10
	sbc hl,bc		;9b11   ; balon_x - 62
	ex de,hl			;9b13
	ld hl,00034h		;9b14
	xor a			;9b17
	sbc hl,de		;9b18
	jp nc,a_la_altura_de_la_porteria		;9b1a   ; si no, a a_la_altura_de_la_porteria
	jp corner_o_puerta		;9b1d
a_la_altura_de_la_porteria:
	ld a,(0e38ah)		;9b20   ; p2 = dueno
	ld (0e206h),a		;9b23   ; p2
	ld a,000h		;9b26   ; dueno = 0
	ld (0e38ah),a		;9b28   ; dueno
	ld hl,(0e388h)		;9b2b   ; si antes_x - 70 > 36...
	ld bc,00046h		;9b2e
	xor a			;9b31
	sbc hl,bc		;9b32   ; antes_x - 70
	ex de,hl			;9b34
	ld hl,00024h		;9b35
	xor a			;9b38
	sbc hl,de		;9b39
	jp nc,es_gol		;9b3b   ; si no, a es_gol
	jp da_en_el_poste		;9b3e
es_gol:		; Entra si en el cuadro de antes venia por entre los palos
	ld hl,(0e3a6h)		;9b41   ; gol = (balon_y + 1) / 256 + 1
	ld bc,00001h		;9b44
	add hl,bc			;9b47   ; balon_y + 1
	ld bc,00100h		;9b48
	call v_divide		;9b4b   ; (balon_y + 1) / 256
	ld bc,00001h		;9b4e
	add hl,bc			;9b51
	ld (0e398h),hl		;9b52   ; gol
	ld a,002h		;9b55   ; p1 = 2
	ld (0e204h),a		;9b57   ; p1
	call v_escribe_aviso		;9b5a   ; G O O O L
	ld hl,(0e3a6h)		;9b5d   ; saque = (balon_y / 242) * 14 + 1
	ld bc,000f2h		;9b60
	call v_divide		;9b63   ; balon_y / 242
	ld bc,0000eh		;9b66
	call v_multiplica		;9b69   ; (balon_y / 242) * 14
	ld bc,00001h		;9b6c
	add hl,bc			;9b6f
	ld (0e370h),hl		;9b70   ; saque
	ld a,003h		;9b73   ; el rugido
	ld (0e204h),a		;9b75   ; p1
	ld hl,04658h		;9b78   ; p2 = 0x4658
	ld (0e206h),hl		;9b7b   ; p2
	call v_efecto		;9b7e   ; p1 = lo que dura cada paso, p2 = los datos
	ld a,(0e3f4h)		;9b81   ; si rumbo_balon & 3 = 0...
	ld c,003h		;9b84
	and c			;9b86   ; rumbo_balon & 3
	or a			;9b87
	jp nz,fin_del_gol		;9b88   ; si no, a fin_del_gol
	ld a,(0e3f4h)		;9b8b   ; se para en la red
	ld c,00ch		;9b8e
	xor c			;9b90
	ld (0e3f4h),a		;9b91   ; rumbo balon
fin_del_gol:
	ret			;9b94
da_en_el_poste:		; Vuelve hacia atras
	ld a,(0e206h)		;9b95   ; si equipo = p2...
	ld e,a			;9b98
	ld a,(0e3c6h)		;9b99   ; equipo
	cp e			;9b9c
	jp nz,rebota		;9b9d   ; si no, a rebota
	ld hl,(0e410h)		;9ba0   ; al que lo ha tirado se le quita el susto
	ld bc,00007h		;9ba3
	add hl,bc			;9ba6   ; ficha + 7
	ex de,hl			;9ba7
	ld a,000h		;9ba8
	ld (de),a			;9baa
	inc de			;9bab   ; [ficha + 7+1] = 0
	ld a,000h		;9bac
	ld (de),a			;9bae
	inc de			;9baf   ; [ficha + 7+1+1] = 5
	ld a,005h		;9bb0
	ld (de),a			;9bb2
rebota:
	ld a,(0e3f4h)		;9bb3   ; rumbo_balon = rumbo_balon ^ 12
	ld c,00ch		;9bb6
	xor c			;9bb8
	ld (0e3f4h),a		;9bb9   ; rumbo balon
	ld hl,(0e386h)		;9bbc   ; balon_y = antes_y - balon_vy
	ld bc,(0e40eh)		;9bbf   ; balon vy
	xor a			;9bc3
	sbc hl,bc		;9bc4
	ld (0e3a6h),hl		;9bc6   ; balon y
	ld a,(0e35ch)		;9bc9   ; si nivel > 4...
	ld e,a			;9bcc
	ld a,004h		;9bcd
	cp e			;9bcf
	jp nc,suena_el_poste		;9bd0   ; si no, a suena_el_poste
	ld a,(0e394h)		;9bd3   ; con dificultad 5 o mas, los tiros del ordenador al palo entran un poco mas hacia dentro
	ld hl,0e358h		;9bd6   ; maquinas
	ld c,(hl)			;9bd9
	and c			;9bda   ; ultimo_equipo & maquinas
	or a			;9bdb
	jp z,suena_el_poste		;9bdc   ; si no, a suena_el_poste
	ld a,(0e3f4h)		;9bdf   ; rumbo_balon = rumbo_balon ^ 15
	ld c,00fh		;9be2
	xor c			;9be4
	ld (0e3f4h),a		;9be5   ; rumbo balon
	ld hl,(0e386h)		;9be8   ; balon_y = antes_y + balon_vy + balon_vy
	ld bc,(0e40eh)		;9beb   ; balon vy
	add hl,bc			;9bef   ; antes_y + balon_vy
	ld bc,(0e40eh)		;9bf0   ; balon vy
	add hl,bc			;9bf4
	ld (0e3a6h),hl		;9bf5   ; balon y
	ld a,(0e388h)		;9bf8   ; balon_x = antes_x - balon_vx - balon_vx - balon_vx
	ld hl,0e40ch		;9bfb   ; balon vx
	ld c,(hl)			;9bfe
	sub c			;9bff   ; antes_x - balon_vx
	ld hl,0e40ch		;9c00   ; balon vx
	ld c,(hl)			;9c03
	sub c			;9c04   ; antes_x - balon_vx - balon_vx
	ld hl,0e40ch		;9c05   ; balon vx
	ld c,(hl)			;9c08
	sub c			;9c09
	ld (0e3a8h),a		;9c0a   ; balon x
suena_el_poste:
	ld hl,00000h		;9c0d   ; p1 = 0
	ld (0e204h),hl		;9c10   ; p1
	ld hl,04649h		;9c13   ; p2 = 0x4649
	ld (0e206h),hl		;9c16   ; p2
	call v_efecto		;9c19   ; p1 = lo que dura cada paso, p2 = los datos
	ret			;9c1c
corner_o_puerta:		; Segun quien lo haya tocado el ultimo
	ld hl,(0e3a6h)		;9c1d   ; si balon_y > 242...
	ex de,hl			;9c20
	ld hl,000f2h		;9c21
	xor a			;9c24
	sbc hl,de		;9c25
	jp nc,arriba_igual		;9c27   ; si no, a arriba_igual
	ld a,(0e394h)		;9c2a   ; si ultimo_equipo = 1...
	ld e,a			;9c2d
	ld a,001h		;9c2e
	cp e			;9c30
	jp nz,arriba_igual		;9c31   ; si no, a arriba_igual
	jp es_corner		;9c34
arriba_igual:
	ld hl,(0e3a6h)		;9c37   ; si balon_y <= 242...
	ex de,hl			;9c3a
	ld hl,000f2h		;9c3b
	xor a			;9c3e
	sbc hl,de		;9c3f
	jp c,a_puerta		;9c41   ; si no, a a_puerta
	ld a,(0e394h)		;9c44   ; si ultimo_equipo = 2...
	ld e,a			;9c47
	ld a,002h		;9c48
	cp e			;9c4a
	jp nz,a_puerta		;9c4b   ; si no, a a_puerta
	jp es_corner		;9c4e
a_puerta:
	jp saque_de_puerta		;9c51
pita_falta:
	ld a,(0e388h)		;9c54   ; si antes_x - 36 > 100...
	ld c,024h		;9c57
	sub c			;9c59   ; antes_x - 36
	ld e,a			;9c5a
	ld a,064h		;9c5b
	cp e			;9c5d
	jp nc,en_el_centro		;9c5e   ; si no, a en_el_centro
	jp es_falta		;9c61
en_el_centro:		; Cerca de la porteria propia y centrada: penalti
	ld a,(0e38ch)		;9c64   ; si falta = 1...
	ld e,a			;9c67
	ld a,001h		;9c68
	cp e			;9c6a
	jp nz,o_en_la_otra		;9c6b   ; si no, a o_en_la_otra
	ld hl,(0e386h)		;9c6e   ; si antes_y > 380...
	ex de,hl			;9c71
	ld hl,0017ch		;9c72
	xor a			;9c75
	sbc hl,de		;9c76
	jp nc,o_en_la_otra		;9c78   ; si no, a o_en_la_otra
	jp es_penalti		;9c7b
o_en_la_otra:
	ld a,(0e38ch)		;9c7e   ; si falta = 2...
	ld e,a			;9c81
	ld a,002h		;9c82
	cp e			;9c84
	jp nz,es_falta		;9c85   ; si no, a es_falta
	ld hl,(0e386h)		;9c88   ; si antes_y <= 104...
	ex de,hl			;9c8b
	ld hl,00068h		;9c8c
	xor a			;9c8f
	sbc hl,de		;9c90
	jp c,es_falta		;9c92   ; si no, a es_falta
	jp es_penalti		;9c95
es_falta:		; F A L T A
	ld a,000h		;9c98   ; falta = 0
	ld (0e38ch),a		;9c9a   ; falta
	ld hl,00003h		;9c9d   ; p1 = 3
	ld (0e204h),hl		;9ca0   ; p1
	call v_escribe_aviso		;9ca3   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld hl,(0e386h)		;9ca6   ; saque = (antes_y / 242) * 2 + 11
	ld bc,000f2h		;9ca9
	call v_divide		;9cac   ; antes_y / 242
	ld bc,00002h		;9caf
	call v_multiplica		;9cb2   ; (antes_y / 242) * 2
	ld bc,0000bh		;9cb5
	add hl,bc			;9cb8
	ld (0e370h),hl		;9cb9   ; saque
	jp lado_del_saque		;9cbc
es_penalti:		; P E N A L T Y
	ld a,000h		;9cbf   ; falta = 0
	ld (0e38ch),a		;9cc1   ; falta
	ld hl,00004h		;9cc4   ; p1 = 4
	ld (0e204h),hl		;9cc7   ; p1
	call v_escribe_aviso		;9cca   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld hl,0000ah		;9ccd   ; saque = 10
	ld (0e370h),hl		;9cd0   ; saque
	ld hl,0be05h		;9cd3   ; el reloj se para
	ld bc,00003h		;9cd6
	add hl,bc			;9cd9   ; 0xBE05 + 3
	ex de,hl			;9cda
	ld a,0c9h		;9cdb
	ld (de),a			;9cdd
	jp para_el_1		;9cde
saque_de_puerta:		; F U E R A
	ld hl,00001h		;9ce1   ; p1 = 1
	ld (0e204h),hl		;9ce4   ; p1
	call v_escribe_aviso		;9ce7   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld a,(0e394h)		;9cea   ; saque = ultimo_equipo + ultimo_equipo
	ld hl,0e394h		;9ced   ; ultimo equipo
	ld c,(hl)			;9cf0
	add a,c			;9cf1
	ld (0e370h),a		;9cf2   ; saque
lado_del_saque:
	ld a,(0e3a8h)		;9cf5   ; si balon_x > 88...
	ld e,a			;9cf8
	ld a,058h		;9cf9
	cp e			;9cfb
	jp nc,y_es_de_quien		;9cfc   ; si no, a y_es_de_quien
	ld a,(0e370h)		;9cff   ; saque = saque + 1
	ld c,001h		;9d02
	add a,c			;9d04
	ld (0e370h),a		;9d05   ; saque
y_es_de_quien:
	jp para_el_1		;9d08
es_corner:		; C O R N E R
	ld a,004h		;9d0b   ; saque = 4
	ld (0e370h),a		;9d0d   ; saque
	ld hl,00005h		;9d10   ; p1 = 5
	ld (0e204h),hl		;9d13   ; p1
	call v_escribe_aviso		;9d16   ; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD
	ld a,(0e3a8h)		;9d19   ; si balon_x > 88...
	ld e,a			;9d1c
	ld a,058h		;9d1d
	cp e			;9d1f
	jp nc,corner_para_el_1		;9d20   ; si no, a corner_para_el_1
	ld a,(0e370h)		;9d23   ; saque = saque + 1
	ld c,001h		;9d26
	add a,c			;9d28
	ld (0e370h),a		;9d29   ; saque
corner_para_el_1:
	ld a,(0e394h)		;9d2c   ; si ultimo_equipo = 2...
	ld e,a			;9d2f
	ld a,002h		;9d30
	cp e			;9d32
	jp nz,fin_del_corner		;9d33   ; si no, a fin_del_corner
	ld a,(0e370h)		;9d36   ; saque = saque + 12
	ld c,00ch		;9d39
	add a,c			;9d3b
	ld (0e370h),a		;9d3c   ; saque
fin_del_corner:
	ret			;9d3f
para_el_1:		; Si lo ha tocado el 2 el ultimo, saca el 1: el saque, 14 mas alla. En los suyos, los dos corners van antes que los dos de puerta
	ld a,(0e394h)		;9d40   ; si ultimo_equipo = 2...
	ld e,a			;9d43
	ld a,002h		;9d44
	cp e			;9d46
	jp nz,fin_del_saque		;9d47   ; si no, a fin_del_saque
	ld a,(0e370h)		;9d4a   ; saque = saque + 14
	ld c,00eh		;9d4d
	add a,c			;9d4f
	ld (0e370h),a		;9d50   ; saque
fin_del_saque:
	ret			;9d53
mueve_equipo:		; Los cinco jugadores y el portero
	call busca_el_cercano		;9d54   ; el jugador mas cerca del balon, o de donde va a caer
	call ultimo_defensa		;9d57   ; la linea del rival mas adelantado, para no pasarse
	ld hl,(0e3c0h)		;9d5a   ; ficha = fichas
	ld (0e410h),hl		;9d5d   ; ficha
	ld a,001h		;9d60   ; num = 1
	ld (0e216h),a		;9d62   ; num
	ld a,005h		;9d65   ; fin_num = 5
	ld (0e24ah),a		;9d67   ; fin num
mueve_jugador:
	ld hl,(0e364h)		;9d6a   ; si es_demo <> 0...
	ld a,h			;9d6d
	or l			;9d6e
	jp z,mira_abandonar		;9d6f   ; si no, a mira_abandonar
	ld a,040h		;9d72   ; en la demostracion, el espacio vuelve al menu
	call v_tecla_pulsada		;9d74   ; tecla(64)
	or a			;9d77
	jp nz,mira_abandonar		;9d78   ; si no, a mira_abandonar
	call v_principal		;9d7b   ; tabla de saltos de esta mitad
mira_abandonar:		; Con 0 y RETURN a la vez
	ld a,000h		;9d7e   ; si tecla(0) = 0...
	call v_tecla_pulsada		;9d80   ; tecla(0)
	or a			;9d83
	jp nz,mira_pausa		;9d84   ; si no, a mira_pausa
	ld a,03fh		;9d87   ; si tecla(63) = 0...
	call v_tecla_pulsada		;9d89   ; tecla(63)
	or a			;9d8c
	jp nz,mira_pausa		;9d8d   ; si no, a mira_pausa
	ld hl,0be05h		;9d90   ; [0xBE05 + 3] = 201
	ld bc,00003h		;9d93
	add hl,bc			;9d96   ; 0xBE05 + 3
	ex de,hl			;9d97
	ld a,0c9h		;9d98
	ld (de),a			;9d9a
	call menu_abandonar		;9d9b
	ld hl,0be05h		;9d9e   ; [0xBE05 + 3] = 0
	ld bc,00003h		;9da1
	add hl,bc			;9da4   ; 0xBE05 + 3
	ex de,hl			;9da5
	ld a,000h		;9da6
	ld (de),a			;9da8
mira_pausa:
	ld a,(0e37ah)		;9da9   ; si tecla(tecla_pausa) = 0...
	call v_tecla_pulsada		;9dac   ; tecla(tecla_pausa)
	or a			;9daf
	jp nz,suelta_la_pausa		;9db0   ; si no, a suelta_la_pausa
	ld a,(0e3b8h)		;9db3   ; pausa = pausa ^ 1
	ld c,001h		;9db6
	xor c			;9db8
	ld (0e3b8h),a		;9db9   ; pausa
suelta_la_pausa:
	ld a,(0e37ah)		;9dbc   ; si tecla(tecla_pausa) = 0...
	call v_tecla_pulsada		;9dbf   ; tecla(tecla_pausa)
	or a			;9dc2
	jp nz,saca_su_ficha		;9dc3   ; si no, a saca_su_ficha
	jp suelta_la_pausa		;9dc6
saca_su_ficha:
	ld hl,(0e410h)		;9dc9   ; ficha_y = [ficha]
	ld a,(hl)			;9dcc
	inc hl			;9dcd
	ld h,(hl)			;9dce
	ld l,a			;9dcf
	ld (0e412h),hl		;9dd0   ; ficha y
	ld hl,(0e410h)		;9dd3   ; ficha_x = [ficha + 2]
	ld bc,00002h		;9dd6
	add hl,bc			;9dd9   ; ficha + 2
	ld a,(hl)			;9dda
	ld (0e414h),a		;9ddb   ; ficha x
	ld hl,(0e410h)		;9dde   ; ficha_mando = [ficha + 5]
	ld bc,00005h		;9de1
	add hl,bc			;9de4   ; ficha + 5
	ld a,(hl)			;9de5
	ld (0e416h),a		;9de6   ; ficha mando
	ld hl,(0e410h)		;9de9   ; giro_antes = [ficha + 6]
	ld bc,00006h		;9dec
	add hl,bc			;9def   ; ficha + 6
	ld a,(hl)			;9df0
	ld (0e3eeh),a		;9df1   ; giro antes
	ld hl,(0e410h)		;9df4   ; cuadro = [ficha + 7]
	ld bc,00007h		;9df7
	add hl,bc			;9dfa   ; ficha + 7
	ld a,(hl)			;9dfb
	ld (0e408h),a		;9dfc   ; cuadro
	ld hl,(0e410h)		;9dff   ; fuerza = [ficha + 8]
	ld bc,00008h		;9e02
	add hl,bc			;9e05   ; ficha + 8
	ld a,(hl)			;9e06
	ld (0e418h),a		;9e07   ; fuerza
	ld hl,(0e410h)		;9e0a   ; accion = [ficha + 9]
	ld bc,00009h		;9e0d
	add hl,bc			;9e10   ; ficha + 9
	ld a,(hl)			;9e11
	ld (0e406h),a		;9e12   ; accion
	ld hl,(0e410h)		;9e15   ; ficha_vx = [ficha + 10]
	ld bc,0000ah		;9e18
	add hl,bc			;9e1b   ; ficha + 10
	ld a,(hl)			;9e1c
	ld (0e41ah),a		;9e1d   ; ficha vx
	ld hl,(0e410h)		;9e20   ; ficha_vy = [ficha + 11]
	ld bc,0000bh		;9e23
	add hl,bc			;9e26   ; ficha + 11
	ld a,(hl)			;9e27
	inc hl			;9e28
	ld h,(hl)			;9e29
	ld l,a			;9e2a
	ld (0e41ch),hl		;9e2b   ; ficha vy
	ld hl,(0e412h)		;9e2e   ; y = ficha_y
	ld (0e3feh),hl		;9e31   ; y
	ld a,(0e414h)		;9e34   ; x = ficha_x
	ld (0e400h),a		;9e37   ; x
	ld a,(0e416h)		;9e3a   ; mando = ficha_mando
	ld (0e3eah),a		;9e3d   ; mando
	ld hl,(0e41ch)		;9e40   ; vel_y = ficha_vy
	ld (0e3fah),hl		;9e43   ; vel y
	ld a,(0e41ah)		;9e46   ; vel_x = ficha_vx
	ld (0e3fch),a		;9e49   ; vel x
	ld a,000h		;9e4c   ; boton = 0
	ld (0e378h),a		;9e4e   ; boton
	ld a,(0e35ah)		;9e51   ; si equipo <> saca...
	ld e,a			;9e54
	ld a,(0e3c6h)		;9e55   ; equipo
	cp e			;9e58
	jp z,no_saca		;9e59   ; si no, a no_saca
	jp prepara_paso		;9e5c
no_saca:
	ld a,(0e216h)		;9e5f   ; si activo <> num...
	ld e,a			;9e62
	ld a,(0e3d4h)		;9e63   ; activo
	cp e			;9e66
	jp z,es_el_que_saca		;9e67   ; si no, a es_el_que_saca
	jp prepara_paso		;9e6a
es_el_que_saca:
	ld a,007h		;9e6d   ; accion = 7
	ld (0e406h),a		;9e6f   ; accion
	ld a,000h		;9e72   ; altura = 0
	ld (0e3bch),a		;9e74   ; altura
	ld a,(0e39ch)		;9e77   ; si de_corner <> 0...
	or a			;9e7a
	jp z,saca_con_la_mano		;9e7b   ; si no, a saca_con_la_mano
	ld a,006h		;9e7e   ; accion = 6
	ld (0e406h),a		;9e80   ; accion
saca_con_la_mano:
	ld a,(0e396h)		;9e83   ; si banda <> 0...
	or a			;9e86
	jp z,ya_se_sabe		;9e87   ; si no, a ya_se_sabe
	ld a,(0e396h)		;9e8a   ; accion = banda + 7
	ld c,007h		;9e8d
	add a,c			;9e8f
	ld (0e406h),a		;9e90   ; accion
ya_se_sabe:
	jp prepara_paso		;9e93
menu_abandonar:
	call v_repinta_campo		;9e96
	ld a,006h		;9e99   ; posicion = columna 7, fila 6
	ld e,a			;9e9b
	ld a,007h		;9e9c
	ld d,a			;9e9e
	ld (0b820h),de		;9e9f   ; posicion
	call v_escribe_texto		;9ea3   ; escribe " a abandonar"

; ----------------------------------------------------------------------
; DATOS texto_9ea6: Texto: " a abandonar"
;   0x9ea6..0x9eb3  (13 bytes)
DATA_texto_9ea6:
	defb 020h,061h,020h,061h,062h,061h,06eh,064h,06fh,06eh,061h,072h,000h	; 9ea6   a abandonar.

; ======================================================================
; CODIGO 0x9eb3..0x9ec0  (13 bytes)
; ======================================================================


	ld a,00ch		;9eb3   ; posicion = columna 7, fila 12
	ld e,a			;9eb5
	ld a,007h		;9eb6
	ld d,a			;9eb8
	ld (0b820h),de		;9eb9   ; posicion
	call v_escribe_texto		;9ebd   ; escribe " c Continuar "

; ----------------------------------------------------------------------
; DATOS texto_9ec0: Texto: " c Continuar "
;   0x9ec0..0x9ece  (14 bytes)
DATA_texto_9ec0:
	defb 020h,063h,020h,043h,06fh,06eh,074h,069h,06eh,075h,061h,072h,020h,000h	; 9ec0   c Continuar .

; ======================================================================
; CODIGO 0x9ece..0xb777  (6313 bytes)
; ======================================================================


	call v_baja_linea		;9ece
espera_a_o_c:
	ld a,016h		;9ed1   ; si tecla(22) = 0...
	call v_tecla_pulsada		;9ed3   ; tecla(22)
	or a			;9ed6
	jp nz,mira_c		;9ed7   ; si no, a mira_c
	call v_principal		;9eda   ; A: al menu principal
mira_c:
	ld a,018h		;9edd   ; si tecla(24) = 0...
	call v_tecla_pulsada		;9edf   ; tecla(24)
	or a			;9ee2
	jp nz,ninguna_de_las_dos		;9ee3   ; si no, a ninguna_de_las_dos
	call v_repinta_campo		;9ee6
	ret			;9ee9
ninguna_de_las_dos:
	jp espera_a_o_c		;9eea
prepara_paso:		; Anda 4 lineas y 2 pasos por cuadro con velocidad 1, y el doble con la 2
	ld a,(0e36ah)		;9eed   ; paso_y = velocidad + velocidad + velocidad + velocidad
	ld hl,0e36ah		;9ef0   ; velocidad
	ld c,(hl)			;9ef3
	add a,c			;9ef4
	ld hl,0e36ah		;9ef5   ; velocidad
	ld c,(hl)			;9ef8
	add a,c			;9ef9   ; velocidad + velocidad + velocidad
	ld hl,0e36ah		;9efa   ; velocidad
	ld c,(hl)			;9efd
	add a,c			;9efe
	ld (0e3f6h),a		;9eff   ; paso y
	ld a,(0e36ah)		;9f02   ; paso_x = velocidad + velocidad
	ld hl,0e36ah		;9f05   ; velocidad
	ld c,(hl)			;9f08
	add a,c			;9f09
	ld (0e3f8h),a		;9f0a   ; paso x
	ld a,(0e35ah)		;9f0d   ; si equipo = saca...
	ld e,a			;9f10
	ld a,(0e3c6h)		;9f11   ; equipo
	cp e			;9f14
	jp nz,si_no_juega		;9f15   ; si no, a si_no_juega
	ld a,(0e3c6h)		;9f18   ; dueno = equipo
	ld (0e38ah),a		;9f1b   ; dueno
	ld a,000h		;9f1e   ; paso_y = 0
	ld (0e3f6h),a		;9f20   ; paso y
	ld a,000h		;9f23   ; paso_x = 0
	ld (0e3f8h),a		;9f25   ; paso x
si_no_juega:
	ld a,(0e3b0h)		;9f28   ; si parada | gol <> 0...
	ld hl,0e398h		;9f2b   ; gol
	ld c,(hl)			;9f2e
	or c			;9f2f   ; parada | gol
	or a			;9f30
	jp z,segun_lo_que_hace		;9f31   ; si no, a segun_lo_que_hace
	jp vuelve_a_su_sitio		;9f34
segun_lo_que_hace:
	ld a,(0e406h)		;9f37   ; si accion > 0...
	ld e,a			;9f3a
	ld a,000h		;9f3b   ; 0: corre
	cp e			;9f3d
	jp nc,saca_el_otro		;9f3e   ; si no, a saca_el_otro
	jp se_para		;9f41
saca_el_otro:		; Quieto mientras saca el contrario
	ld a,(0e35ah)		;9f44   ; si 3 - equipo = saca...
	ld e,a			;9f47
	ld a,003h		;9f48
	ld hl,0e3c6h		;9f4a   ; equipo
	ld c,(hl)			;9f4d
	sub c			;9f4e   ; 3 - equipo
	cp e			;9f4f
	jp nz,esperan_al_saque		;9f50   ; si no, a esperan_al_saque
	ld hl,(0e3d2h)		;9f53   ; p4 = camiseta
	ld (0e20ah),hl		;9f56   ; p4
	jp el_que_se_maneja		;9f59
esperan_al_saque:
	ld a,(0e35ah)		;9f5c   ; si saca | cuadros_fuera <> 0...
	ld hl,0e3deh		;9f5f   ; cuadros fuera
	ld c,(hl)			;9f62
	or c			;9f63   ; saca | cuadros_fuera
	or a			;9f64
	jp z,corre		;9f65   ; si no, a corre
	ld a,(0e216h)		;9f68   ; si activo <> num...
	ld e,a			;9f6b
	ld a,(0e3d4h)		;9f6c   ; activo
	cp e			;9f6f
	jp z,corre		;9f70   ; si no, a corre
	jp el_que_se_maneja		;9f73
corre:
	call decide_jugador		;9f76   ; que mando lleva, segun quien ha tocado el balon el ultimo
	ld hl,(0e3fah)		;9f79   ; si vel_y | vel_x <> 0...
	ld bc,(0e3fch)		;9f7c   ; vel x
	ld a,b			;9f80
	or h			;9f81
	ld h,a			;9f82
	ld a,c			;9f83
	or l			;9f84
	ld l,a			;9f85
	ld a,h			;9f86
	or l			;9f87
	jp z,se_ha_parado		;9f88   ; si no, a se_ha_parado
	ld a,(0e406h)		;9f8b   ; si accion = 0...
	or a			;9f8e
	jp nz,se_ha_parado		;9f8f   ; si no, a se_ha_parado
	ld a,001h		;9f92   ; accion = 1
	ld (0e406h),a		;9f94   ; accion
se_ha_parado:
	ld a,(0e406h)		;9f97   ; si accion <> 0...
	or a			;9f9a
	jp z,quieto		;9f9b   ; si no, a quieto
	ld a,000h		;9f9e   ; cuadro = 0
	ld (0e408h),a		;9fa0   ; cuadro
	jp se_para		;9fa3
quieto:
	ld a,000h		;9fa6   ; vel_x = 0
	ld (0e3fch),a		;9fa8   ; vel x
	ld hl,00000h		;9fab   ; vel_y = 0
	ld (0e3fah),hl		;9fae   ; vel y
	ld a,(0e416h)		;9fb1   ; mando = ficha_mando
	ld (0e3eah),a		;9fb4   ; mando
	ld hl,0b864h		;9fb7   ; tabla_giro = 0xB864
	ld (0e3ech),hl		;9fba   ; tabla giro
	ld hl,0b89fh		;9fbd   ; dibujo = [0xB89F + 1]
	ld bc,00001h		;9fc0
	add hl,bc			;9fc3   ; 0xB89F + 1
	ld a,(hl)			;9fc4
	ld (0e3dch),a		;9fc5   ; dibujo
	jp elige_dibujo		;9fc8
vuelve_a_su_sitio:		; Tras un gol o con el balon en manos de un portero, todos hacia su campo
	ld a,(0e406h)		;9fcb   ; si accion <> 1...
	ld e,a			;9fce
	ld a,001h		;9fcf   ; 1: se para
	cp e			;9fd1
	jp z,a_medio_camino		;9fd2   ; si no, a a_medio_camino
	ld a,001h		;9fd5   ; accion = 1
	ld (0e406h),a		;9fd7   ; accion
	ld a,000h		;9fda   ; cuadro = 0
	ld (0e408h),a		;9fdc   ; cuadro
a_medio_camino:
	ld hl,001e0h		;9fdf   ; meta_y = 480 - balon_y
	ld bc,(0e3a6h)		;9fe2   ; balon y
	xor a			;9fe6
	sbc hl,bc		;9fe7
	ld (0e22eh),hl		;9fe9   ; meta y
	ld a,(0e400h)		;9fec   ; p8 = x
	ld (0e212h),a		;9fef   ; p8
	ld hl,(0e3c6h)		;9ff2   ; p1 = equipo - dueno
	ld bc,(0e38ah)		;9ff5   ; dueno
	xor a			;9ff9
	sbc hl,bc		;9ffa
	ld (0e204h),hl		;9ffc   ; p1
	call v_sin_signo		;9fff   ; hL sin signo, en p1
	ld hl,(0e204h)		;a002   ; p1 = p1 + 1
	ld bc,00001h		;a005
	add hl,bc			;a008
	ld (0e204h),hl		;a009   ; p1
	ld hl,(0e204h)		;a00c   ; paso_y = (p1 + p1 + p1 + p1) * velocidad
	ld bc,(0e204h)		;a00f   ; p1
	add hl,bc			;a013
	ld bc,(0e204h)		;a014   ; p1
	add hl,bc			;a018   ; p1 + p1 + p1
	ld bc,(0e204h)		;a019   ; p1
	add hl,bc			;a01d   ; p1 + p1 + p1 + p1
	ld bc,(0e36ah)		;a01e   ; velocidad
	call v_multiplica		;a022
	ld (0e3f6h),hl		;a025   ; paso y
	call ve_hacia		;a028   ; el mando que acerca a meta_y, p8
	call mando_a_velocidades		;a02b
	jp se_para		;a02e
decide_jugador:		; Que mando lleva, segun quien ha tocado el balon el ultimo
	ld a,(0e3b0h)		;a031   ; si parada | gol <> 0...
	ld hl,0e398h		;a034   ; gol
	ld c,(hl)			;a037
	or c			;a038   ; parada | gol
	or a			;a039
	jp z,de_que_equipo		;a03a   ; si no, a de_que_equipo
	ret			;a03d
de_que_equipo:
	ld a,(0e3c6h)		;a03e   ; si ultimo_equipo <> equipo...
	ld e,a			;a041
	ld a,(0e394h)		;a042   ; ultimo equipo
	cp e			;a045
	jp z,ataca_su_equipo		;a046   ; si no, a ataca_su_equipo
	call piensa_defendiendo		;a049
	jp una_de_ocho		;a04c
ataca_su_equipo:
	call piensa_atacando		;a04f
una_de_ocho:		; El ordenador aprieta el boton una de cada ocho veces
	ld a,(0e3eah)		;a052   ; mando_antes = mando
	ld (0e41eh),a		;a055   ; mando antes
	call v_azar		;a058   ; si azar() & 7 = 0...
	ld bc,00007h		;a05b
	ld a,b			;a05e
	and h			;a05f
	ld h,a			;a060
	ld a,c			;a061
	and l			;a062   ; azar & 7
	ld l,a			;a063
	ld a,h			;a064
	or l			;a065
	jp nz,prueba_a_chutar		;a066   ; si no, a prueba_a_chutar
	ld a,(0e358h)		;a069   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a06c   ; equipo
	ld c,(hl)			;a06f
	and c			;a070   ; maquinas & equipo
	or a			;a071
	jp z,prueba_a_chutar		;a072   ; si no, a prueba_a_chutar
	ld a,001h		;a075   ; boton = 1
	ld (0e378h),a		;a077   ; boton
prueba_a_chutar:
	call prueba_el_balon		;a07a   ; mira si llega al balon y que hace con el
	ld a,(0e420h)		;a07d   ; si chuta <> 0...
	or a			;a080
	jp z,suelta_el_boton		;a081   ; si no, a suelta_el_boton
	ld a,002h		;a084   ; accion = 2
	ld (0e406h),a		;a086   ; accion
	ld a,000h		;a089   ; cuadro = 0
	ld (0e408h),a		;a08b   ; cuadro
suelta_el_boton:
	ld a,(0e358h)		;a08e   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a091   ; equipo
	ld c,(hl)			;a094
	and c			;a095   ; maquinas & equipo
	or a			;a096
	jp z,mando_a_velocidades		;a097   ; si no, a mando_a_velocidades
	ld a,000h		;a09a   ; boton = 0
	ld (0e378h),a		;a09c   ; boton
mando_a_velocidades:
	ld hl,0b844h		;a09f   ; mando = [0xB844 + mando]
	ld bc,(0e3eah)		;a0a2   ; mando
	add hl,bc			;a0a6   ; 0xB844 + mando
	ld a,(hl)			;a0a7
	ld (0e3eah),a		;a0a8   ; mando
	call velocidad_del_mando		;a0ab
	ret			;a0ae
se_para:		; El dibujo de pararse dura tres cuadros
	ld a,(0e406h)		;a0af   ; si accion > 1...
	ld e,a			;a0b2
	ld a,001h		;a0b3   ; 1: se para
	cp e			;a0b5
	jp nc,aun_se_mueve		;a0b6   ; si no, a aun_se_mueve
	jp chuta_o_controla		;a0b9
aun_se_mueve:
	ld a,(0e216h)		;a0bc   ; si activo = num...
	ld e,a			;a0bf
	ld a,(0e3d4h)		;a0c0   ; activo
	cp e			;a0c3
	jp nz,o_el_mas_cercano		;a0c4   ; si no, a o_el_mas_cercano
	call decide_jugador		;a0c7   ; que mando lleva, segun quien ha tocado el balon el ultimo
	jp sigue_andando		;a0ca
o_el_mas_cercano:
	ld a,(0e216h)		;a0cd   ; si cercano = num...
	ld e,a			;a0d0
	ld a,(0e422h)		;a0d1   ; cercano
	cp e			;a0d4
	jp nz,sigue_andando		;a0d5   ; si no, a sigue_andando
	call decide_jugador		;a0d8   ; que mando lleva, segun quien ha tocado el balon el ultimo
sigue_andando:
	ld hl,(0e3feh)		;a0db   ; y = y + vel_y
	ld bc,(0e3fah)		;a0de   ; vel y
	add hl,bc			;a0e2
	ld (0e3feh),hl		;a0e3   ; y
	ld a,(0e400h)		;a0e6   ; x = x + vel_x
	ld hl,0e3fch		;a0e9   ; vel x
	ld c,(hl)			;a0ec
	add a,c			;a0ed
	ld (0e400h),a		;a0ee   ; x
	ld a,(0e216h)		;a0f1   ; si activo = num...
	ld e,a			;a0f4
	ld a,(0e3d4h)		;a0f5   ; activo
	cp e			;a0f8
	jp nz,dibujo_parado		;a0f9   ; si no, a dibujo_parado
	ld a,(0e3c6h)		;a0fc   ; si equipo & maquinas = 0...
	ld hl,0e358h		;a0ff   ; maquinas
	ld c,(hl)			;a102
	and c			;a103   ; equipo & maquinas
	or a			;a104
	jp nz,dibujo_parado		;a105   ; si no, a dibujo_parado
	ld a,(0e3b4h)		;a108   ; si lo_tiene_portero = 0...
	or a			;a10b
	jp nz,dibujo_parado		;a10c   ; si no, a dibujo_parado
	call lee_sus_teclas		;a10f
	call velocidad_del_mando		;a112
dibujo_parado:
	ld hl,0b864h		;a115   ; tabla_giro = 0xB864
	ld (0e3ech),hl		;a118   ; tabla giro
	ld hl,0b89fh		;a11b   ; dibujo = [0xB89F + cuadro]
	ld bc,(0e408h)		;a11e   ; cuadro
	add hl,bc			;a122   ; 0xB89F + cuadro
	ld a,(hl)			;a123
	ld (0e3dch),a		;a124   ; dibujo
	ld a,(0e408h)		;a127   ; si cuadro > 2...
	ld e,a			;a12a
	ld a,002h		;a12b
	cp e			;a12d
	jp nc,lo_puede_parar		;a12e   ; si no, a lo_puede_parar
	ld a,000h		;a131   ; accion = 0
	ld (0e406h),a		;a133   ; accion
lo_puede_parar:		; Si el balon va suelto y le pasa cerca, lo controla
	ld a,(0e38ah)		;a136   ; si dueno <> 0...
	or a			;a139
	jp z,L_A140		;a13a   ; si no, a 0xA140
	jp elige_dibujo		;a13d
L_A140:
	ld a,002h		;a140   ; alcance = 2
	ld (0e424h),a		;a142   ; alcance
	ld a,(0e3c6h)		;a145   ; si ultimo_equipo = equipo...
	ld e,a			;a148
	ld a,(0e394h)		;a149   ; ultimo equipo
	cp e			;a14c
	jp nz,alcance_normal		;a14d   ; si no, a alcance_normal
	ld a,(0e216h)		;a150   ; si ultimo_jugador <> num...
	ld e,a			;a153
	ld a,(0e426h)		;a154   ; ultimo jugador
	cp e			;a157
	jp z,alcance_normal		;a158   ; si no, a alcance_normal
	ld a,006h		;a15b   ; alcance = 6
	ld (0e424h),a		;a15d   ; alcance
alcance_normal:
	ld a,(0e372h)		;a160   ; si en_vuelo = 0...
	or a			;a163
	jp nz,lo_intenta		;a164   ; si no, a lo_intenta
	ld a,008h		;a167   ; alcance = 8
	ld (0e424h),a		;a169   ; alcance
lo_intenta:
	call prueba_el_balon		;a16c   ; mira si llega al balon y que hace con el
	ld a,(0e420h)		;a16f   ; si chuta <> 0...
	or a			;a172
	jp z,no_llega		;a173   ; si no, a no_llega
	ld a,002h		;a176   ; accion = 2
	ld (0e406h),a		;a178   ; accion
	ld a,000h		;a17b   ; cuadro = 0
	ld (0e408h),a		;a17d   ; cuadro
	jp chuta_o_controla		;a180
no_llega:
	jp elige_dibujo		;a183
chuta_o_controla:		; Cuatro cuadros
	ld a,(0e406h)		;a186   ; si accion > 2...
	ld e,a			;a189
	ld a,002h		;a18a   ; 2: chuta
	cp e			;a18c
	jp nc,dibujo_de_chut		;a18d   ; si no, a dibujo_de_chut
	jp entra_al_suelo		;a190
dibujo_de_chut:
	ld hl,0b874h		;a193   ; tabla_giro = 0xB874
	ld (0e3ech),hl		;a196   ; tabla giro
	ld a,01eh		;a199   ; dibujo = 30
	ld (0e3dch),a		;a19b   ; dibujo
	ld a,(0e408h)		;a19e   ; si cuadro > 3...
	ld e,a			;a1a1
	ld a,003h		;a1a2
	cp e			;a1a4
	jp nc,sigue_en_ello		;a1a5   ; si no, a sigue_en_ello
	ld a,000h		;a1a8   ; accion = 0
	ld (0e406h),a		;a1aa   ; accion
sigue_en_ello:
	jp elige_dibujo		;a1ad
entra_al_suelo:
	ld a,(0e406h)		;a1b0   ; si accion > 3...
	ld e,a			;a1b3
	ld a,003h		;a1b4   ; 3: entra al suelo
	cp e			;a1b6
	jp nc,la_entrada		;a1b7   ; si no, a la_entrada
	jp de_cabeza		;a1ba
la_entrada:		; Avanza el doble y, si toca el balon, se lo queda
	ld a,(0e38ah)		;a1bd   ; si equipo = dueno...
	ld e,a			;a1c0
	ld a,(0e3c6h)		;a1c1   ; equipo
	cp e			;a1c4
	jp nz,hasta_donde_llega		;a1c5   ; si no, a hasta_donde_llega
	jp resbala		;a1c8
hasta_donde_llega:		; Un jugador, 10 menos la dificultad; el ordenador, la mitad de 7 mas la dificultad
	ld a,002h		;a1cb   ; p1 = 2
	ld (0e204h),a		;a1cd   ; p1
	ld hl,0000ah		;a1d0   ; alcance = 10 - nivel
	ld bc,(0e35ch)		;a1d3   ; nivel
	xor a			;a1d7
	sbc hl,bc		;a1d8
	ld (0e424h),hl		;a1da   ; alcance
	ld a,(0e358h)		;a1dd   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a1e0   ; equipo
	ld c,(hl)			;a1e3
	and c			;a1e4   ; maquinas & equipo
	or a			;a1e5
	jp z,con_el_balon_parado		;a1e6   ; si no, a con_el_balon_parado
	ld a,007h		;a1e9   ; p1 = 7 + nivel
	ld hl,0e35ch		;a1eb   ; nivel
	ld c,(hl)			;a1ee
	add a,c			;a1ef
	ld (0e204h),a		;a1f0   ; p1
	call v_mitad_8		;a1f3   ; a / 2, con signo, en p1
	ld a,(0e204h)		;a1f6   ; alcance = p1
	ld (0e424h),a		;a1f9   ; alcance
con_el_balon_parado:
	ld a,(0e40ah)		;a1fc   ; si conduce = 0...
	or a			;a1ff
	jp nz,ha_tocado		;a200   ; si no, a ha_tocado
	ld a,004h		;a203   ; alcance = 4
	ld (0e424h),a		;a205   ; alcance
	ld a,(0e358h)		;a208   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a20b   ; equipo
	ld c,(hl)			;a20e
	and c			;a20f   ; maquinas & equipo
	or a			;a210
	jp z,ha_tocado		;a211   ; si no, a ha_tocado
	ld a,014h		;a214   ; alcance = 20
	ld (0e424h),a		;a216   ; alcance
ha_tocado:
	ld a,(0e38ah)		;a219   ; dueno_antes = dueno
	ld (0e428h),a		;a21c   ; dueno antes
	call mira_si_llega		;a21f
	ld a,(0e42ah)		;a222   ; si lo_toca <> 0...
	or a			;a225
	jp z,resbala		;a226   ; si no, a resbala
	ld a,000h		;a229   ; p1 = 0
	ld (0e204h),a		;a22b   ; p1
	ld hl,04649h		;a22e   ; p2 = 0x4649
	ld (0e206h),hl		;a231   ; p2
	call v_efecto		;a234   ; p1 = lo que dura cada paso, p2 = los datos
	ld a,(0e3c6h)		;a237   ; dueno = equipo
	ld (0e38ah),a		;a23a   ; dueno
	ld a,000h		;a23d   ; altura = 0
	ld (0e3bch),a		;a23f   ; altura
	ld a,(0e216h)		;a242   ; activo = num
	ld (0e3d4h),a		;a245   ; activo
	ld a,(0e428h)		;a248   ; si 3 - equipo = dueno_antes...
	ld e,a			;a24b
	ld a,003h		;a24c
	ld hl,0e3c6h		;a24e   ; equipo
	ld c,(hl)			;a251
	sub c			;a252   ; 3 - equipo
	cp e			;a253
	jp nz,resbala		;a254   ; si no, a resbala
	call mira_la_falta		;a257   ; por detras o de frente, falta; de lado, no
resbala:
	call velocidad_del_mando		;a25a
	ld hl,(0e412h)		;a25d   ; y = ficha_y + vel_y + vel_y
	ld bc,(0e3fah)		;a260   ; vel y
	add hl,bc			;a264   ; ficha_y + vel_y
	ld bc,(0e3fah)		;a265   ; vel y
	add hl,bc			;a269
	ld (0e3feh),hl		;a26a   ; y
	ld a,(0e414h)		;a26d   ; x = ficha_x + vel_x + vel_x
	ld hl,0e3fch		;a270   ; vel x
	ld c,(hl)			;a273
	add a,c			;a274   ; ficha_x + vel_x
	ld hl,0e3fch		;a275   ; vel x
	ld c,(hl)			;a278
	add a,c			;a279
	ld (0e400h),a		;a27a   ; x
	ld a,(0e358h)		;a27d   ; el ordenador se levanta si se sale del campo
	ld hl,0e3c6h		;a280   ; equipo
	ld c,(hl)			;a283
	and c			;a284   ; maquinas & equipo
	or a			;a285
	jp z,dibujo_de_entrada		;a286   ; si no, a dibujo_de_entrada
	ld hl,(0e3feh)		;a289   ; si y - 22 > 422...
	ld bc,00016h		;a28c
	xor a			;a28f
	sbc hl,bc		;a290   ; y - 22
	ex de,hl			;a292
	ld hl,001a6h		;a293
	xor a			;a296
	sbc hl,de		;a297
	jp nc,dibujo_de_entrada		;a299   ; si no, a dibujo_de_entrada
	ld hl,(0e412h)		;a29c   ; y = ficha_y
	ld (0e3feh),hl		;a29f   ; y
	ld a,000h		;a2a2   ; accion = 0
	ld (0e406h),a		;a2a4   ; accion
dibujo_de_entrada:
	ld hl,0b874h		;a2a7   ; tabla_giro = 0xB874
	ld (0e3ech),hl		;a2aa   ; tabla giro
	ld a,028h		;a2ad   ; dibujo = 40
	ld (0e3dch),a		;a2af   ; dibujo
	ld a,(0e408h)		;a2b2   ; si cuadro > 3...
	ld e,a			;a2b5
	ld a,003h		;a2b6
	cp e			;a2b8
	jp nc,sigue_en_el_suelo		;a2b9   ; si no, a sigue_en_el_suelo
	ld a,000h		;a2bc   ; accion = 0
	ld (0e406h),a		;a2be   ; accion
sigue_en_el_suelo:
	jp elige_dibujo		;a2c1
mira_la_falta:		; Por detras o de frente, falta; de lado, no
	ld hl,(0e3d6h)		;a2c4   ; p1 = (activo_rival - 1) * 16 + fichas_rival
	ld bc,00001h		;a2c7
	xor a			;a2ca
	sbc hl,bc		;a2cb   ; activo_rival - 1
	ld bc,00010h		;a2cd
	call v_multiplica		;a2d0   ; (activo_rival - 1) * 16
	ld bc,(0e3c2h)		;a2d3   ; fichas rival
	add hl,bc			;a2d7
	ld (0e204h),hl		;a2d8   ; p1
	ld hl,(0e204h)		;a2db   ; si mando = [p1 + 5]...
	ld bc,00005h		;a2de
	add hl,bc			;a2e1
	ld a,(hl)			;a2e2
	ld e,a			;a2e3
	ld a,(0e3eah)		;a2e4   ; mando
	cp e			;a2e7
	jp nz,de_frente		;a2e8   ; si no, a de_frente
	ld a,(0e408h)		;a2eb   ; si cuadro <= 2...
	ld e,a			;a2ee
	ld a,002h		;a2ef
	cp e			;a2f1
	jp c,de_frente		;a2f2   ; si no, a de_frente
	jp la_pita		;a2f5
de_frente:
	ld hl,(0e204h)		;a2f8   ; si [0xB854 + mando] <> [p1 + 5]...
	ld bc,00005h		;a2fb
	add hl,bc			;a2fe
	ld a,(hl)			;a2ff
	ld e,a			;a300
	ld hl,0b854h		;a301   ; mando contrario
	ld bc,(0e3eah)		;a304   ; mando
	add hl,bc			;a308   ; 0xB854 + mando
	ld a,(hl)			;a309
	cp e			;a30a
	jp z,la_pita		;a30b   ; si no, a la_pita
	ret			;a30e
la_pita:		; Con el ordenador, cuanta mas dificultad menos faltas hace: se queda sin el balon y ya esta
	ld a,(0e358h)		;a30f   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a312   ; equipo
	ld c,(hl)			;a315
	and c			;a316   ; maquinas & equipo
	or a			;a317
	jp z,cae_el_rival		;a318   ; si no, a cae_el_rival
	call v_azar		;a31b   ; si nivel >= azar() & 7...
	ld bc,00007h		;a31e
	ld a,b			;a321
	and h			;a322
	ld h,a			;a323
	ld a,c			;a324
	and l			;a325   ; azar & 7
	ld l,a			;a326
	ex de,hl			;a327
	ld hl,(0e35ch)		;a328   ; nivel
	xor a			;a32b
	sbc hl,de		;a32c
	jp c,cae_el_rival		;a32e   ; si no, a cae_el_rival
	ld a,(0e428h)		;a331   ; dueno = dueno_antes
	ld (0e38ah),a		;a334   ; dueno
	ret			;a337
cae_el_rival:
	ld hl,(0e204h)		;a338   ; [p1 + 7] = 0
	ld bc,00007h		;a33b
	add hl,bc			;a33e   ; p1 + 7
	ex de,hl			;a33f
	ld a,000h		;a340
	ld (de),a			;a342
	inc de			;a343   ; [p1 + 7+1] = 0
	ld a,000h		;a344
	ld (de),a			;a346
	inc de			;a347   ; [p1 + 7+1+1] = 5
	ld a,005h		;a348
	ld (de),a			;a34a
	ld a,(0e3c6h)		;a34b   ; falta = equipo
	ld (0e38ch),a		;a34e   ; falta
	ret			;a351
de_cabeza:
	ld a,(0e406h)		;a352   ; si accion > 4...
	ld e,a			;a355
	ld a,004h		;a356   ; 4: salta a rematar de cabeza
	cp e			;a358
	jp nc,salta		;a359   ; si no, a salta
	jp en_el_suelo		;a35c
salta:
	ld a,(0e3bch)		;a35f   ; si altura > 4...
	ld e,a			;a362
	ld a,004h		;a363
	cp e			;a365
	jp nc,dibujo_del_salto		;a366   ; si no, a dibujo_del_salto
	ld a,001h		;a369   ; boton = 1
	ld (0e378h),a		;a36b   ; boton
	call prueba_el_balon		;a36e   ; con el balon alto y cerca, lo remata
	ld a,(0e42ah)		;a371   ; si lo_toca <> 0...
	or a			;a374
	jp z,dibujo_del_salto		;a375   ; si no, a dibujo_del_salto
	ld hl,(0e3cch)		;a378   ; meta_y = gol_y
	ld (0e22eh),hl		;a37b   ; meta y
	ld hl,(0e42ch)		;a37e   ; p8 = sin_uso_E42C
	ld (0e212h),hl		;a381   ; p8
	call ve_hacia		;a384   ; hacia la porteria
	ld a,008h		;a387   ; fuerza = 8
	ld (0e418h),a		;a389   ; fuerza
dibujo_del_salto:		; En la mitad izquierda del campo, el salto hacia un lado; en la derecha, el mismo en un espejo
	ld a,04ah		;a38c   ; dibujo = 74
	ld (0e3dch),a		;a38e   ; dibujo
	ld a,008h		;a391   ; dibujo_salto = 8
	ld (0e42eh),a		;a393   ; dibujo salto
	ld hl,(0e3a8h)		;a396   ; si balon_x <= 88...
	ex de,hl			;a399
	ld hl,00058h		;a39a
	xor a			;a39d
	sbc hl,de		;a39e
	jp c,cuadro_del_salto		;a3a0   ; si no, a cuadro_del_salto
	ld a,052h		;a3a3   ; dibujo = 82
	ld (0e3dch),a		;a3a5   ; dibujo
	ld a,014h		;a3a8   ; dibujo_salto = 20
	ld (0e42eh),a		;a3aa   ; dibujo salto
cuadro_del_salto:
	ld hl,0b8a3h		;a3ad   ; dibujo = [0xB8A3 + cuadro - 1] + dibujo
	ld bc,(0e408h)		;a3b0   ; cuadro
	add hl,bc			;a3b4   ; 0xB8A3 + cuadro
	ld bc,00001h		;a3b5
	xor a			;a3b8
	sbc hl,bc		;a3b9   ; 0xB8A3 + cuadro - 1
	ld a,(hl)			;a3bb
	ld hl,0e3dch		;a3bc   ; dibujo
	ld c,(hl)			;a3bf
	add a,c			;a3c0
	ld (0e3dch),a		;a3c1   ; dibujo
	ld a,(0e408h)		;a3c4   ; si cuadro > 4...
	ld e,a			;a3c7
	ld a,004h		;a3c8
	cp e			;a3ca
	jp nc,hacia_donde_salta		;a3cb   ; si no, a hacia_donde_salta
	ld a,(0e42eh)		;a3ce   ; dibujo = dibujo_salto
	ld (0e3dch),a		;a3d1   ; dibujo
	ld a,(0e408h)		;a3d4   ; si cuadro > 12...
	ld e,a			;a3d7
	ld a,00ch		;a3d8
	cp e			;a3da
	jp nc,hacia_donde_salta		;a3db   ; si no, a hacia_donde_salta
	ld a,000h		;a3de   ; accion = 0
	ld (0e406h),a		;a3e0   ; accion
	ld a,000h		;a3e3   ; cuadro = 0
	ld (0e408h),a		;a3e5   ; cuadro
hacia_donde_salta:
	ld hl,(0e3d2h)		;a3e8   ; p4 = camiseta
	ld (0e20ah),hl		;a3eb   ; p4
	ld a,(0e3c6h)		;a3ee   ; si equipo = 2...
	ld e,a			;a3f1
	ld a,002h		;a3f2   ; 2: el que ataca hacia abajo
	cp e			;a3f4
	jp nz,fin_del_salto		;a3f5   ; si no, a fin_del_salto
	ld hl,(0e3d2h)		;a3f8   ; p4 = camiseta | 128
	ld bc,00080h		;a3fb
	ld a,b			;a3fe
	or h			;a3ff
	ld h,a			;a400
	ld a,c			;a401
	or l			;a402
	ld l,a			;a403
	ld (0e20ah),hl		;a404   ; p4
fin_del_salto:
	jp guarda_ficha		;a407
en_el_suelo:		; Diez cuadros para levantarse
	ld a,(0e406h)		;a40a   ; si accion > 5...
	ld e,a			;a40d
	ld a,005h		;a40e   ; 5: en el suelo
	cp e			;a410
	jp nc,dibujo_del_caido		;a411   ; si no, a dibujo_del_caido
	jp saca_corner_o_falta		;a414
dibujo_del_caido:
	ld hl,0b88fh		;a417   ; tabla_giro = 0xB88F
	ld (0e3ech),hl		;a41a   ; tabla giro
	ld a,042h		;a41d   ; dibujo = 66
	ld (0e3dch),a		;a41f   ; dibujo
	ld a,(0e408h)		;a422   ; si cuadro > 2...
	ld e,a			;a425
	ld a,002h		;a426
	cp e			;a428
	jp nc,sigue_caido		;a429   ; si no, a sigue_caido
	ld a,044h		;a42c   ; dibujo = 68
	ld (0e3dch),a		;a42e   ; dibujo
	ld a,(0e408h)		;a431   ; si cuadro > 8...
	ld e,a			;a434
	ld a,008h		;a435
	cp e			;a437
	jp nc,sigue_caido		;a438   ; si no, a sigue_caido
	ld a,042h		;a43b   ; dibujo = 66
	ld (0e3dch),a		;a43d   ; dibujo
	ld a,(0e408h)		;a440   ; si cuadro > 9...
	ld e,a			;a443
	ld a,009h		;a444
	cp e			;a446
	jp nc,sigue_caido		;a447   ; si no, a sigue_caido
	ld a,000h		;a44a   ; accion = 0
	ld (0e406h),a		;a44c   ; accion
sigue_caido:
	jp elige_dibujo		;a44f
saca_corner_o_falta:
	ld a,(0e406h)		;a452   ; si accion > 6...
	ld e,a			;a455
	ld a,006h		;a456   ; 6: saca
	cp e			;a458
	jp nc,apunta_con_el_mando		;a459   ; si no, a apunta_con_el_mando
	jp saca_en_largo		;a45c
apunta_con_el_mando:
	call espera_al_que_saca		;a45f   ; el ordenador, 20 cuadros; un jugador, hasta que quiera, pero a los 60 sale solo
	ld a,(0e35ah)		;a462   ; si saca = 1...
	ld e,a			;a465
	ld a,001h		;a466
	cp e			;a468
	jp nz,apunta_el_2		;a469   ; si no, a apunta_el_2
	ld a,(0e3eah)		;a46c   ; mando = mando & 4
	ld c,004h		;a46f   ; 4: abajo
	and c			;a471
	ld (0e3eah),a		;a472   ; mando
apunta_el_2:
	ld a,(0e35ah)		;a475   ; si saca = 2...
	ld e,a			;a478
	ld a,002h		;a479
	cp e			;a47b
	jp nz,hacia_dentro		;a47c   ; si no, a hacia_dentro
	ld a,(0e3eah)		;a47f   ; mando = mando & 8
	ld c,008h		;a482   ; 8: arriba
	and c			;a484
	ld (0e3eah),a		;a485   ; mando
hacia_dentro:
	ld a,(0e3a8h)		;a488   ; si balon_x <= 88...
	ld e,a			;a48b
	ld a,058h		;a48c
	cp e			;a48e
	jp c,o_al_reves		;a48f   ; si no, a o_al_reves
	ld a,(0e3eah)		;a492   ; mando = mando | 1
	ld c,001h		;a495
	or c			;a497
	ld (0e3eah),a		;a498   ; mando
o_al_reves:
	ld a,(0e3a8h)		;a49b   ; si balon_x > 88...
	ld e,a			;a49e
	ld a,058h		;a49f
	cp e			;a4a1
	jp nc,dibujo_del_que_saca		;a4a2   ; si no, a dibujo_del_que_saca
	ld a,(0e3eah)		;a4a5   ; mando = mando | 2
	ld c,002h		;a4a8
	or c			;a4aa
	ld (0e3eah),a		;a4ab   ; mando
dibujo_del_que_saca:
	ld hl,0b864h		;a4ae   ; tabla_giro = 0xB864
	ld (0e3ech),hl		;a4b1   ; tabla giro
	ld a,002h		;a4b4   ; dibujo = 2
	ld (0e3dch),a		;a4b6   ; dibujo
	jp elige_dibujo		;a4b9
saca_en_largo:
	ld a,(0e406h)		;a4bc   ; si accion > 7...
	ld e,a			;a4bf
	ld a,007h		;a4c0   ; 7: saca en largo
	cp e			;a4c2
	jp nc,solo_a_los_lados		;a4c3   ; si no, a solo_a_los_lados
	jp saca_de_banda_ya		;a4c6
solo_a_los_lados:
	call espera_al_que_saca		;a4c9   ; el ordenador, 20 cuadros; un jugador, hasta que quiera, pero a los 60 sale solo
	ld a,(0e3eah)		;a4cc   ; mando = mando & 3 | ataca
	ld c,003h		;a4cf   ; 3: de lado
	and c			;a4d1
	ld hl,0e3c8h		;a4d2   ; ataca
	ld c,(hl)			;a4d5
	or c			;a4d6
	ld (0e3eah),a		;a4d7   ; mando
	ld hl,0b864h		;a4da   ; tabla_giro = 0xB864
	ld (0e3ech),hl		;a4dd   ; tabla giro
	ld a,002h		;a4e0   ; dibujo = 2
	ld (0e3dch),a		;a4e2   ; dibujo
	jp elige_dibujo		;a4e5
saca_de_banda_ya:
	ld a,(0e406h)		;a4e8   ; si accion > 9...
	ld e,a			;a4eb
	ld a,009h		;a4ec   ; 9: saca de banda
	cp e			;a4ee
	jp nc,con_las_manos		;a4ef   ; si no, a con_las_manos
	jp la_ha_lanzado		;a4f2
con_las_manos:
	call espera_al_que_saca		;a4f5   ; el ordenador, 20 cuadros; un jugador, hasta que quiera, pero a los 60 sale solo
	ld a,(0e3eah)		;a4f8   ; mando = mando & 12 | banda
	ld c,00ch		;a4fb   ; 12: de largo
	and c			;a4fd   ; mando & 12
	ld hl,0e396h		;a4fe   ; banda
	ld c,(hl)			;a501
	or c			;a502
	ld (0e3eah),a		;a503   ; mando
	ld hl,0b884h		;a506   ; tabla_giro = 0xB884
	ld (0e3ech),hl		;a509   ; tabla giro
	ld a,032h		;a50c   ; dibujo = 50
	ld (0e3dch),a		;a50e   ; dibujo
	jp elige_dibujo		;a511
la_ha_lanzado:
	ld hl,0b884h		;a514   ; tabla_giro = 0xB884
	ld (0e3ech),hl		;a517   ; tabla giro
	ld a,(0e416h)		;a51a   ; mando = ficha_mando & 12 + accion - 9
	ld c,00ch		;a51d
	and c			;a51f   ; ficha_mando & 12
	ld hl,0e406h		;a520   ; accion
	ld c,(hl)			;a523
	add a,c			;a524   ; ficha_mando & 12 + accion
	ld c,009h		;a525
	sub c			;a527
	ld (0e3eah),a		;a528   ; mando
	ld a,034h		;a52b   ; dibujo = 52
	ld (0e3dch),a		;a52d   ; dibujo
	ld a,(0e408h)		;a530   ; si cuadro > 5...
	ld e,a			;a533
	ld a,005h		;a534
	cp e			;a536
	jp nc,y_se_queda		;a537   ; si no, a y_se_queda
	ld hl,0b864h		;a53a   ; tabla_giro = 0xB864
	ld (0e3ech),hl		;a53d   ; tabla giro
	ld a,002h		;a540   ; dibujo = 2
	ld (0e3dch),a		;a542   ; dibujo
	ld a,(0e408h)		;a545   ; si cuadro > 10...
	ld e,a			;a548
	ld a,00ah		;a549
	cp e			;a54b
	jp nc,y_se_queda		;a54c   ; si no, a y_se_queda
	ld a,000h		;a54f   ; accion = 0
	ld (0e406h),a		;a551   ; accion
y_se_queda:
	jp elige_dibujo		;a554
espera_al_que_saca:		; El ordenador, 20 cuadros; un jugador, hasta que quiera, pero a los 60 sale solo
	ld a,(0e3c6h)		;a557   ; si equipo & maquinas <> 0...
	ld hl,0e358h		;a55a   ; maquinas
	ld c,(hl)			;a55d
	and c			;a55e   ; equipo & maquinas
	or a			;a55f
	jp z,lee_al_que_saca		;a560   ; si no, a lee_al_que_saca
	ld a,(0e408h)		;a563   ; si cuadro > 20...
	ld e,a			;a566
	ld a,014h		;a567
	cp e			;a569
	jp nc,lee_al_que_saca		;a56a   ; si no, a lee_al_que_saca
	jp manda_la_maquina		;a56d
lee_al_que_saca:
	ld a,(0e3c6h)		;a570   ; si equipo & maquinas = 0...
	ld hl,0e358h		;a573   ; maquinas
	ld c,(hl)			;a576
	and c			;a577   ; equipo & maquinas
	or a			;a578
	jp nz,se_acabo_la_espera		;a579   ; si no, a se_acabo_la_espera
	call lee_sus_teclas		;a57c
se_acabo_la_espera:
	ld a,(0e408h)		;a57f   ; si cuadro > 60...
	ld e,a			;a582
	ld a,03ch		;a583
	cp e			;a585
	jp nc,todavia_no		;a586   ; si no, a todavia_no
	ld a,008h		;a589   ; fuerza = 8
	ld (0e418h),a		;a58b   ; fuerza
	ld a,000h		;a58e   ; boton = 0
	ld (0e378h),a		;a590   ; boton
todavia_no:
	ret			;a593
elige_dibujo:
	ld hl,0b844h		;a594   ; mando = [0xB844 + mando]
	ld bc,(0e3eah)		;a597   ; mando
	add hl,bc			;a59b   ; 0xB844 + mando
	ld a,(hl)			;a59c
	ld (0e3eah),a		;a59d   ; mando
	call dibujo_por_giro		;a5a0   ; segun el mando que lleva; 255 es el de antes
	ld a,(0e3e8h)		;a5a3   ; dibujo = dibujo_giro + dibujo
	ld hl,0e3dch		;a5a6   ; dibujo
	ld c,(hl)			;a5a9
	add a,c			;a5aa
	ld (0e3dch),a		;a5ab   ; dibujo
	ld a,(0e39ah)		;a5ae   ; si tras_gol <> 0...
	or a			;a5b1
	jp z,si_no_se_mueve		;a5b2   ; si no, a si_no_se_mueve
	ld a,(0e3eah)		;a5b5   ; si mando & 3 <> 0...
	ld c,003h		;a5b8   ; 3: de lado
	and c			;a5ba
	or a			;a5bb
	jp z,si_no_se_mueve		;a5bc   ; si no, a si_no_se_mueve
	ld a,(0e3eah)		;a5bf   ; mando = mando & 3
	ld c,003h		;a5c2   ; 3: de lado
	and c			;a5c4
	ld (0e3eah),a		;a5c5   ; mando
	ld a,(0e3eah)		;a5c8   ; rumbo_balon = mando
	ld (0e3f4h),a		;a5cb   ; rumbo balon
si_no_se_mueve:
	ld a,(0e3eah)		;a5ce   ; si mando = 0...
	or a			;a5d1
	jp nz,guarda_ficha		;a5d2   ; si no, a guarda_ficha
	ld a,(0e416h)		;a5d5   ; mando = ficha_mando
	ld (0e3eah),a		;a5d8   ; mando
guarda_ficha:
	ld a,(0e408h)		;a5db   ; cuadro = cuadro + 1
	ld c,001h		;a5de
	add a,c			;a5e0
	ld (0e408h),a		;a5e1   ; cuadro
	ld a,(0e378h)		;a5e4   ; con el boton apretado
	or a			;a5e7
	jp z,suelta_y_chuta		;a5e8   ; si no, a suelta_y_chuta
	ld a,(0e216h)		;a5eb   ; si activo = num...
	ld e,a			;a5ee
	ld a,(0e3d4h)		;a5ef   ; activo
	cp e			;a5f2
	jp nz,suelta_y_chuta		;a5f3   ; si no, a suelta_y_chuta
	ld a,(0e418h)		;a5f6   ; la fuerza sube de dos en dos y da la vuelta al llegar a 15
	ld c,002h		;a5f9
	add a,c			;a5fb   ; fuerza + 2
	ld c,00fh		;a5fc
	and c			;a5fe
	ld (0e418h),a		;a5ff   ; fuerza
	ld a,(0e418h)		;a602   ; p3 = fuerza
	ld (0e208h),a		;a605   ; p3
	ld a,(0e3c6h)		;a608   ; p1 = equipo
	ld (0e204h),a		;a60b   ; p1
	ld a,(0e3ach)		;a60e   ; k = parte
	ld (0e22ah),a		;a611   ; k
	call v_pinta_fuerza		;a614
suelta_y_chuta:
	ld a,(0e378h)		;a617   ; si boton = 0...
	or a			;a61a
	jp nz,no_se_sale		;a61b   ; si no, a no_se_sale
	ld a,(0e418h)		;a61e   ; si fuerza <> 0...
	or a			;a621
	jp z,no_se_sale		;a622   ; si no, a no_se_sale
	call chuta		;a625   ; suelta el boton: con el balon, chuta o pasa; sin el, entra al suelo
	ld a,(0e396h)		;a628   ; ha sacado de banda
	or a			;a62b
	jp z,no_se_sale		;a62c   ; si no, a no_se_sale
	ld a,(0e396h)		;a62f   ; accion = banda + 9
	ld c,009h		;a632
	add a,c			;a634
	ld (0e406h),a		;a635   ; accion
	ld a,(0e3dch)		;a638   ; dibujo = dibujo + 2
	ld c,002h		;a63b
	add a,c			;a63d
	ld (0e3dch),a		;a63e   ; dibujo
	ld a,000h		;a641   ; banda = 0
	ld (0e396h),a		;a643   ; banda
	ld a,000h		;a646   ; cuadro = 0
	ld (0e408h),a		;a648   ; cuadro
no_se_sale:
	ld hl,(0e3feh)		;a64b   ; si 0xEA60 < y...
	ex de,hl			;a64e
	ld hl,0ea60h		;a64f
	xor a			;a652
	sbc hl,de		;a653
	jp nc,ni_de_lado		;a655   ; si no, a ni_de_lado
	ld hl,00000h		;a658   ; y = 0
	ld (0e3feh),hl		;a65b   ; y
ni_de_lado:
	ld a,(0e400h)		;a65e   ; si x > 200...
	ld e,a			;a661
	ld a,0c8h		;a662
	cp e			;a664
	jp nc,a_su_ficha		;a665   ; si no, a a_su_ficha
	ld a,000h		;a668   ; x = 0
	ld (0e400h),a		;a66a   ; x
a_su_ficha:
	ld hl,(0e410h)		;a66d   ; [ficha].w = y
	ex de,hl			;a670
	ld hl,(0e3feh)		;a671   ; y
	call v_guarda_palabra		;a674
	ld hl,(0e410h)		;a677   ; [ficha + 2] = x
	ld bc,00002h		;a67a
	add hl,bc			;a67d   ; ficha + 2
	ex de,hl			;a67e
	ld a,(0e400h)		;a67f   ; x
	ld (de),a			;a682
	inc de			;a683   ; [ficha + 2+1] = dibujo
	ld a,(0e3dch)		;a684   ; dibujo
	ld (de),a			;a687
	inc de			;a688   ; [ficha + 2+1+1] = p4
	ld a,(0e20ah)		;a689   ; p4
	ld (de),a			;a68c
	inc de			;a68d   ; [ficha + 2+1+1+1] = mando
	ld a,(0e3eah)		;a68e   ; mando
	ld (de),a			;a691
	inc de			;a692   ; [ficha + 2+1+1+1+1] = giro_antes
	ld a,(0e3eeh)		;a693   ; giro antes
	ld (de),a			;a696
	inc de			;a697   ; [ficha + 2+1+1+1+1+1] = cuadro
	ld a,(0e408h)		;a698   ; cuadro
	ld (de),a			;a69b
	inc de			;a69c   ; [ficha + 2+1+1+1+1+1+1] = fuerza
	ld a,(0e418h)		;a69d   ; fuerza
	ld (de),a			;a6a0
	inc de			;a6a1   ; [ficha + 2+1+1+1+1+1+1+1] = accion
	ld a,(0e406h)		;a6a2   ; accion
	ld (de),a			;a6a5
	inc de			;a6a6   ; [ficha + 2+1+1+1+1+1+1+1+1] = vel_x
	ld a,(0e3fch)		;a6a7   ; vel x
	ld (de),a			;a6aa
	ld hl,(0e410h)		;a6ab   ; [ficha + 11].w = vel_y
	ld bc,0000bh		;a6ae
	add hl,bc			;a6b1   ; ficha + 11
	ex de,hl			;a6b2
	ld hl,(0e3fah)		;a6b3   ; vel y
	call v_guarda_palabra		;a6b6
el_que_se_maneja:
	ld a,(0e3d4h)		;a6b9   ; si num <> activo...
	ld e,a			;a6bc
	ld a,(0e216h)		;a6bd   ; num
	cp e			;a6c0
	jp z,lleva_el_balon_o_no		;a6c1   ; si no, a lleva_el_balon_o_no
	jp siguiente_jugador		;a6c4
lleva_el_balon_o_no:
	ld a,(0e38ah)		;a6c7   ; si equipo <> dueno...
	ld e,a			;a6ca
	ld a,(0e3c6h)		;a6cb   ; equipo
	cp e			;a6ce
	jp z,conduce_el_balon		;a6cf   ; si no, a conduce_el_balon
	call pinta_marca		;a6d2   ; los dos triangulos del que se maneja
	jp siguiente_jugador		;a6d5
conduce_el_balon:
	ld a,(0e3c6h)		;a6d8   ; ultimo_equipo = equipo
	ld (0e394h),a		;a6db   ; ultimo equipo
	ld a,(0e216h)		;a6de   ; ultimo_jugador = num
	ld (0e426h),a		;a6e1   ; ultimo jugador
	ld a,(0e3eah)		;a6e4   ; rumbo_balon = mando
	ld (0e3f4h),a		;a6e7   ; rumbo balon
	call lleva_el_balon		;a6ea   ; va por delante de los pies del que lo tiene
	call marca_que_parpadea		;a6ed
siguiente_jugador:
	ld hl,(0e410h)		;a6f0   ; ficha = ficha + 16
	ld bc,00010h		;a6f3
	add hl,bc			;a6f6
	ld (0e410h),hl		;a6f7   ; ficha
	ld hl,0e216h		;a6fa   ; num = num + 1
	inc (hl)			;a6fd
	ld a,(0e24ah)		;a6fe   ; si fin_num < num...
	cp (hl)			;a701
	jp nc,mueve_jugador		;a702   ; si no, a mueve_jugador
y_el_portero:
	ld hl,(0e3cah)		;a705   ; y = portero_y
	ld (0e3feh),hl		;a708   ; y
	ld a,(0e3ceh)		;a70b   ; x = portero_x + 1
	ld c,001h		;a70e
	add a,c			;a710
	ld (0e400h),a		;a711   ; x
	call mueve_portero		;a714
	ld a,(0e3d4h)		;a717   ; si activo = 6...
	ld e,a			;a71a
	ld a,006h		;a71b   ; 6: el portero
	cp e			;a71d
	jp nz,suelta_al_portero		;a71e   ; si no, a suelta_al_portero
	ld a,(0e38ah)		;a721   ; si equipo = dueno...
	ld e,a			;a724
	ld a,(0e3c6h)		;a725   ; equipo
	cp e			;a728
	jp nz,suelta_al_portero		;a729   ; si no, a suelta_al_portero
	ld hl,(0e3feh)		;a72c   ; balon_y = y
	ld (0e3a6h),hl		;a72f   ; balon y
	ld a,(0e400h)		;a732   ; balon_x = x + 2
	ld c,002h		;a735
	add a,c			;a737
	ld (0e3a8h),a		;a738   ; balon x
	ld a,(0e3d2h)		;a73b   ; p4 = camiseta
	ld (0e20ah),a		;a73e   ; p4
	jp marca_que_parpadea		;a741
suelta_al_portero:
	ld a,(0e3d4h)		;a744   ; si activo = 6...
	ld e,a			;a747
	ld a,006h		;a748   ; 6: el portero
	cp e			;a74a
	jp nz,marca_al_portero		;a74b   ; si no, a marca_al_portero
	ld a,(0e3a0h)		;a74e   ; si penalti = 0...
	or a			;a751
	jp nz,marca_al_portero		;a752   ; si no, a marca_al_portero
	ld a,(0e422h)		;a755   ; activo = cercano
	ld (0e3d4h),a		;a758   ; activo
marca_al_portero:
	ld a,(0e3d4h)		;a75b   ; si activo = 6...
	ld e,a			;a75e
	ld a,006h		;a75f   ; 6: el portero
	cp e			;a761
	jp nz,fin_del_equipo		;a762   ; si no, a fin_del_equipo
	ld a,(0e3d2h)		;a765   ; p4 = camiseta
	ld (0e20ah),a		;a768   ; p4
	jp pinta_marca		;a76b
fin_del_equipo:
	ret			;a76e
marca_que_parpadea:
	ld a,(0e430h)		;a76f   ; parpadeo = parpadeo ^ 1
	ld c,001h		;a772
	xor c			;a774
	ld (0e430h),a		;a775   ; parpadeo
	ld a,(0e430h)		;a778   ; si parpadeo = 0...
	or a			;a77b
	jp nz,pinta_marca		;a77c   ; si no, a pinta_marca
	ret			;a77f
pinta_marca:		; Los dos triangulos del que se maneja
	ld hl,(0e3feh)		;a780   ; p1 = y + 3
	ld bc,00003h		;a783
	add hl,bc			;a786
	ld (0e204h),hl		;a787   ; p1
	ld hl,(0e400h)		;a78a   ; p2 = x - 6
	ld bc,00006h		;a78d
	xor a			;a790
	sbc hl,bc		;a791
	ld (0e206h),hl		;a793   ; p2
	ld hl,00066h		;a796   ; dibujo = 102
	ld (0e3dch),hl		;a799   ; dibujo
	ld a,(0e20ah)		;a79c   ; p4 = p4 & 127
	ld c,07fh		;a79f
	and c			;a7a1
	ld (0e20ah),a		;a7a2   ; p4
	call pinta_de_tabla		;a7a5   ; el numero dibujo de la tabla 0x55E8
	ld hl,(0e400h)		;a7a8   ; p2 = x + 10
	ld bc,0000ah		;a7ab
	add hl,bc			;a7ae
	ld (0e206h),hl		;a7af   ; p2
	ld hl,00064h		;a7b2   ; dibujo = 100
	ld (0e3dch),hl		;a7b5   ; dibujo
	call pinta_de_tabla		;a7b8   ; el numero dibujo de la tabla 0x55E8
	ret			;a7bb
piensa_atacando:
	ld a,(0e38ah)		;a7bc   ; si dueno = 0...
	ld e,a			;a7bf
	ld a,000h		;a7c0
	cp e			;a7c2
	jp nz,va_por_el_balon		;a7c3   ; si no, a va_por_el_balon
	ld a,(0e216h)		;a7c6   ; el mas cercano va adonde va a caer
	ld e,a			;a7c9
	ld a,(0e422h)		;a7ca   ; cercano
	cp e			;a7cd
	jp nz,va_por_el_balon		;a7ce   ; si no, a va_por_el_balon
	ld a,(0e372h)		;a7d1   ; si en_vuelo <> 0...
	or a			;a7d4
	jp z,va_por_el_balon		;a7d5   ; si no, a va_por_el_balon
	ld hl,(0e3e4h)		;a7d8   ; si cae_y - 24 <= 432...
	ld bc,00018h		;a7db
	xor a			;a7de
	sbc hl,bc		;a7df   ; cae_y - 24
	ex de,hl			;a7e1
	ld hl,001b0h		;a7e2
	xor a			;a7e5
	sbc hl,de		;a7e6
	jp c,va_por_el_balon		;a7e8   ; si no, a va_por_el_balon
	ld a,(0e3e6h)		;a7eb   ; si cae_x - 12 <= 152...
	ld c,00ch		;a7ee
	sub c			;a7f0   ; cae_x - 12
	ld e,a			;a7f1
	ld a,098h		;a7f2
	cp e			;a7f4
	jp c,va_por_el_balon		;a7f5   ; si no, a va_por_el_balon
	ld hl,(0e3e4h)		;a7f8   ; meta_y = cae_y
	ld (0e22eh),hl		;a7fb   ; meta y
	ld a,(0e3e6h)		;a7fe   ; p8 = cae_x
	ld (0e212h),a		;a801   ; p8
	jp ve_hacia		;a804
va_por_el_balon:
	ld a,(0e38ah)		;a807   ; si dueno = 0...
	ld e,a			;a80a
	ld a,000h		;a80b
	cp e			;a80d
	jp nz,los_demas		;a80e   ; si no, a los_demas
	ld a,(0e216h)		;a811   ; si cercano = num...
	ld e,a			;a814
	ld a,(0e422h)		;a815   ; cercano
	cp e			;a818
	jp nz,los_demas		;a819   ; si no, a los_demas
	ld hl,(0e3a6h)		;a81c   ; meta_y = balon_y
	ld (0e22eh),hl		;a81f   ; meta y
	ld a,(0e3a8h)		;a822   ; p8 = balon_x
	ld (0e212h),a		;a825   ; p8
	jp ve_hacia		;a828
los_demas:
	ld a,(0e216h)		;a82b   ; si activo = num...
	ld e,a			;a82e
	ld a,(0e3d4h)		;a82f   ; activo
	cp e			;a832
	jp nz,remata		;a833   ; si no, a remata
	jp lo_lleva_un_jugador		;a836
remata:		; Balon alto, boton apretado y a menos de 20 de lado y 40 de largo: accion 4
	ld hl,(0e378h)		;a839   ; si boton <> 0...
	ld a,h			;a83c
	or l			;a83d
	jp z,se_coloca		;a83e   ; si no, a se_coloca
	ld a,(0e38ah)		;a841   ; si dueno = 0...
	or a			;a844
	jp nz,se_coloca		;a845   ; si no, a se_coloca
	ld a,(0e3bch)		;a848   ; si altura > 2...
	ld e,a			;a84b
	ld a,002h		;a84c
	cp e			;a84e
	jp nc,se_coloca		;a84f   ; si no, a se_coloca
	ld a,(0e406h)		;a852   ; si accion <> 4...
	ld e,a			;a855
	ld a,004h		;a856   ; 4: salta a rematar de cabeza
	cp e			;a858
	jp z,se_coloca		;a859   ; si no, a se_coloca
	ld hl,(0e400h)		;a85c   ; si x - balon_x - balon_vx + 20 <= 40...
	ld bc,(0e3a8h)		;a85f   ; balon x
	xor a			;a863
	sbc hl,bc		;a864   ; x - balon_x
	ld bc,(0e40ch)		;a866   ; balon vx
	xor a			;a86a
	sbc hl,bc		;a86b   ; x - balon_x - balon_vx
	ld bc,00014h		;a86d
	add hl,bc			;a870   ; x - balon_x - balon_vx + 20
	ex de,hl			;a871
	ld hl,00028h		;a872
	xor a			;a875
	sbc hl,de		;a876
	jp c,se_coloca		;a878   ; si no, a se_coloca
	ld hl,(0e3feh)		;a87b   ; si y - balon_y - balon_vy + 40 <= 80...
	ld bc,(0e3a6h)		;a87e   ; balon y
	xor a			;a882
	sbc hl,bc		;a883   ; y - balon_y
	ld bc,(0e40eh)		;a885   ; balon vy
	xor a			;a889
	sbc hl,bc		;a88a   ; y - balon_y - balon_vy
	ld bc,00028h		;a88c
	add hl,bc			;a88f   ; y - balon_y - balon_vy + 40
	ex de,hl			;a890
	ld hl,00050h		;a891
	xor a			;a894
	sbc hl,de		;a895
	jp c,se_coloca		;a897   ; si no, a se_coloca
	ld a,004h		;a89a   ; accion = 4
	ld (0e406h),a		;a89c   ; accion
	ld a,000h		;a89f   ; cuadro = 0
	ld (0e408h),a		;a8a1   ; cuadro
se_coloca:		; Cada uno tiene su sitio segun donde este el balon
	ld a,(0e35ah)		;a8a4   ; si saca <> 0...
	or a			;a8a7
	jp z,el_2		;a8a8   ; si no, a el_2
	ret			;a8ab
el_2:
	ld a,(0e216h)		;a8ac   ; si num = 2...
	ld e,a			;a8af
	ld a,002h		;a8b0
	cp e			;a8b2
	jp nz,el_3		;a8b3   ; si no, a el_3
	ld hl,(0e3a6h)		;a8b6   ; meta_y = balon_y + portero_y + portero_y + portero_y
	ld bc,(0e3cah)		;a8b9   ; portero y
	add hl,bc			;a8bd   ; balon_y + portero_y
	ld bc,(0e3cah)		;a8be   ; portero y
	add hl,bc			;a8c2   ; balon_y + portero_y + portero_y
	ld bc,(0e3cah)		;a8c3   ; portero y
	add hl,bc			;a8c7
	ld (0e22eh),hl		;a8c8   ; meta y
	call v_mitad		;a8cb   ; hL / 2, con signo, en p1
	call v_mitad		;a8ce   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;a8d1   ; meta_y = p1
	ld (0e22eh),hl		;a8d4   ; meta y
	ld hl,(0e3a8h)		;a8d7   ; p8 = balon_x + 88
	ld bc,00058h		;a8da
	add hl,bc			;a8dd
	ld (0e212h),hl		;a8de   ; p8
	call v_mitad		;a8e1   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;a8e4   ; p8 = p1 - 2
	ld bc,00002h		;a8e7
	xor a			;a8ea
	sbc hl,bc		;a8eb
	ld (0e212h),hl		;a8ed   ; p8
	jp ve_hacia		;a8f0
el_3:
	ld a,(0e216h)		;a8f3   ; si num = 3...
	ld e,a			;a8f6
	ld a,003h		;a8f7
	cp e			;a8f9
	jp nz,el_4		;a8fa   ; si no, a el_4
	ld hl,(0e3a6h)		;a8fd   ; meta_y = balon_y + 8
	ld bc,00008h		;a900
	add hl,bc			;a903
	ld (0e22eh),hl		;a904   ; meta y
	ld a,0b4h		;a907   ; p8 = 180 - balon_x
	ld hl,0e3a8h		;a909   ; balon x
	ld c,(hl)			;a90c
	sub c			;a90d
	ld (0e212h),a		;a90e   ; p8
	jp ve_hacia		;a911
el_4:		; Arriba, a la altura del ultimo rival
	ld a,(0e216h)		;a914   ; si num = 4...
	ld e,a			;a917
	ld a,004h		;a918
	cp e			;a91a
	jp nz,el_1_y_el_5		;a91b   ; si no, a el_1_y_el_5
	ld hl,(0e3a6h)		;a91e   ; meta_y = balon_y + ultimo_rival
	ld bc,(0e432h)		;a921   ; ultimo rival
	add hl,bc			;a925
	ld (0e22eh),hl		;a926   ; meta y
	call v_mitad		;a929   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;a92c   ; meta_y = p1
	ld (0e22eh),hl		;a92f   ; meta y
	ld a,(0e400h)		;a932   ; p8 = x
	ld (0e212h),a		;a935   ; p8
	jp ve_hacia		;a938
el_1_y_el_5:
	ld hl,(0e3a6h)		;a93b   ; meta_y = balon_y + ultimo_rival + ultimo_rival + ultimo_rival
	ld bc,(0e432h)		;a93e   ; ultimo rival
	add hl,bc			;a942
	ld bc,(0e432h)		;a943   ; ultimo rival
	add hl,bc			;a947   ; balon_y + ultimo_rival + ultimo_rival
	ld bc,(0e432h)		;a948   ; ultimo rival
	add hl,bc			;a94c
	ld (0e22eh),hl		;a94d   ; meta y
	call v_mitad		;a950   ; hL / 2, con signo, en p1
	call v_mitad		;a953   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;a956   ; meta_y = p1
	ld (0e22eh),hl		;a959   ; meta y
	ld a,(0e400h)		;a95c   ; p8 = x
	ld (0e212h),a		;a95f   ; p8
	jp ve_hacia		;a962
lo_lleva_un_jugador:
	ld a,(0e35ch)		;a965   ; si nivel <= 3...
	ld e,a			;a968
	ld a,003h		;a969
	cp e			;a96b
	jp c,quien_manda		;a96c   ; si no, a quien_manda
	ld a,(0e358h)		;a96f   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;a972   ; equipo
	ld c,(hl)			;a975
	and c			;a976   ; maquinas & equipo
	or a			;a977
	jp z,quien_manda		;a978   ; si no, a quien_manda
	ld a,(0e408h)		;a97b   ; si cuadro & 2 = 0...
	ld c,002h		;a97e
	and c			;a980   ; cuadro & 2
	or a			;a981
	jp nz,quien_manda		;a982   ; si no, a quien_manda
	ld a,(0e36ah)		;a985   ; con dificultad 3 o menos, el ordenador que lleva el balon va a la mitad cada dos cuadros
	ld hl,0e36ah		;a988   ; velocidad
	ld c,(hl)			;a98b
	add a,c			;a98c
	ld (0e3f6h),a		;a98d   ; paso y
	ld a,(0e36ah)		;a990   ; paso_x = velocidad
	ld (0e3f8h),a		;a993   ; paso x
quien_manda:
	ld a,(0e358h)		;a996   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;a999   ; equipo
	ld c,(hl)			;a99c
	and c			;a99d   ; maquinas & equipo
	or a			;a99e
	jp nz,manda_el_ordenador		;a99f   ; si no, a manda_el_ordenador
	jp lee_sus_teclas		;a9a2
manda_el_ordenador:
	jp manda_la_maquina		;a9a5
piensa_defendiendo:
	ld a,(0e216h)		;a9a8   ; si activo = num...
	ld e,a			;a9ab
	ld a,(0e3d4h)		;a9ac   ; activo
	cp e			;a9af
	jp nz,presiona		;a9b0   ; si no, a presiona
	ld a,(0e358h)		;a9b3   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;a9b6   ; equipo
	ld c,(hl)			;a9b9
	and c			;a9ba   ; maquinas & equipo
	or a			;a9bb
	jp nz,presiona		;a9bc   ; si no, a presiona
	jp lee_sus_teclas		;a9bf
presiona:
	ld a,(0e216h)		;a9c2   ; si activo = num...
	ld e,a			;a9c5
	ld a,(0e3d4h)		;a9c6   ; activo
	cp e			;a9c9
	jp nz,ayuda		;a9ca   ; si no, a ayuda
	ld hl,(0e3a6h)		;a9cd   ; meta_y = balon_y
	ld (0e22eh),hl		;a9d0   ; meta y
	ld a,(0e3a8h)		;a9d3   ; p8 = balon_x
	ld (0e212h),a		;a9d6   ; p8
	jp ve_hacia		;a9d9
ayuda:
	ld a,(0e216h)		;a9dc   ; si cercano = num...
	ld e,a			;a9df
	ld a,(0e422h)		;a9e0   ; cercano
	cp e			;a9e3
	jp nz,el_1_se_coloca		;a9e4   ; si no, a el_1_se_coloca
	ld hl,(0e434h)		;a9e7   ; si d_activo >= d_cercano...
	ex de,hl			;a9ea
	ld hl,(0e436h)		;a9eb   ; d activo
	xor a			;a9ee
	sbc hl,de		;a9ef
	jp c,el_1_se_coloca		;a9f1   ; si no, a el_1_se_coloca
	ld a,(0e358h)		;a9f4   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;a9f7   ; equipo
	ld c,(hl)			;a9fa
	and c			;a9fb   ; maquinas & equipo
	or a			;a9fc
	jp nz,el_1_se_coloca		;a9fd   ; si no, a el_1_se_coloca
	ld hl,(0e3a6h)		;aa00   ; meta_y = balon_y
	ld (0e22eh),hl		;aa03   ; meta y
	ld a,(0e3a8h)		;aa06   ; p8 = balon_x
	ld (0e212h),a		;aa09   ; p8
	jp ve_hacia		;aa0c
el_1_se_coloca:
	ld a,(0e216h)		;aa0f   ; si num = 1...
	ld e,a			;aa12
	ld a,001h		;aa13
	cp e			;aa15
	jp nz,y_el_5		;aa16   ; si no, a y_el_5
	jp se_coloca		;aa19
y_el_5:
	ld a,(0e216h)		;aa1c   ; si num = 5...
	ld e,a			;aa1f
	ld a,005h		;aa20
	cp e			;aa22
	jp nz,marca_a_su_par		;aa23   ; si no, a marca_a_su_par
	jp el_1_y_el_5		;aa26
marca_a_su_par:		; El 2 marca al 4, el 3 al 3 y el 4 al 2
	ld hl,00006h		;aa29   ; p4 = (6 - num) * 16 + fichas_rival
	ld bc,(0e216h)		;aa2c   ; num
	xor a			;aa30
	sbc hl,bc		;aa31   ; 6 - num
	ld bc,00010h		;aa33
	call v_multiplica		;aa36   ; (6 - num) * 16
	ld bc,(0e3c2h)		;aa39   ; fichas rival
	add hl,bc			;aa3d
	ld (0e20ah),hl		;aa3e   ; p4
	ld hl,(0e20ah)		;aa41   ; meta_y = [p4] + portero_y
	ld a,(hl)			;aa44
	inc hl			;aa45
	ld h,(hl)			;aa46
	ld l,a			;aa47
	ld bc,(0e3cah)		;aa48   ; portero y
	add hl,bc			;aa4c
	ld (0e22eh),hl		;aa4d   ; meta y
	call v_mitad		;aa50   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;aa53   ; meta_y = p1
	ld (0e22eh),hl		;aa56   ; meta y
	ld hl,(0e20ah)		;aa59   ; p8 = [p4 + 2].b + 88
	ld bc,00002h		;aa5c
	add hl,bc			;aa5f   ; p4 + 2
	ld l,(hl)			;aa60
	ld h,000h		;aa61
	ld bc,00058h		;aa63
	add hl,bc			;aa66
	ld (0e212h),hl		;aa67   ; p8
	call v_mitad		;aa6a   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;aa6d   ; p8 = p1 + num + num + num - 12
	ld bc,(0e216h)		;aa70   ; num
	add hl,bc			;aa74   ; p1 + num
	ld bc,(0e216h)		;aa75   ; num
	add hl,bc			;aa79   ; p1 + num + num
	ld bc,(0e216h)		;aa7a   ; num
	add hl,bc			;aa7e   ; p1 + num + num + num
	ld bc,0000ch		;aa7f
	xor a			;aa82
	sbc hl,bc		;aa83
	ld (0e212h),hl		;aa85   ; p8
	jp ve_hacia		;aa88
mueve_portero:
	ld a,(0e370h)		;aa8b   ; si saque <> 0...
	or a			;aa8e
	jp z,portero_en_juego		;aa8f   ; si no, a portero_en_juego
	ret			;aa92
portero_en_juego:
	ld a,(0e3b2h)		;aa93   ; si cuadro_parada <> 0...
	or a			;aa96
	jp z,si_la_tiene		;aa97   ; si no, a si_la_tiene
	jp la_ha_parado		;aa9a
si_la_tiene:
	ld a,(0e3b4h)		;aa9d   ; si equipo = lo_tiene_portero...
	ld e,a			;aaa0
	ld a,(0e3c6h)		;aaa1   ; equipo
	cp e			;aaa4
	jp nz,no_en_un_saque		;aaa5   ; si no, a no_en_un_saque
	jp saca_el_portero		;aaa8
no_en_un_saque:
	ld a,(0e35ah)		;aaab   ; si saca <> 0...
	or a			;aaae
	jp z,sigue_el_balon		;aaaf   ; si no, a sigue_el_balon
	ret			;aab2
sigue_el_balon:		; De lado: 3 pasos por cuadro el de un jugador; el del ordenador, los de la dificultad, de 1 a 4
	ld a,080h		;aab3   ; dibujo_portero = 128
	ld (0e392h),a		;aab5   ; dibujo portero
	ld a,(0e3a8h)		;aab8   ; p8 = balon_x
	ld (0e212h),a		;aabb   ; p8
	ld a,003h		;aabe   ; alcance = 3
	ld (0e424h),a		;aac0   ; alcance
	ld a,(0e358h)		;aac3   ; si maquinas = 0...
	ld e,a			;aac6
	ld a,000h		;aac7
	cp e			;aac9
	jp nz,segun_la_dificultad		;aaca   ; si no, a segun_la_dificultad
	ld a,004h		;aacd   ; alcance = 4
	ld (0e424h),a		;aacf   ; alcance
segun_la_dificultad:
	ld a,(0e358h)		;aad2   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;aad5   ; equipo
	ld c,(hl)			;aad8
	and c			;aad9   ; maquinas & equipo
	or a			;aada
	jp z,en_el_penalti		;aadb   ; si no, a en_el_penalti
	ld a,(0e35ch)		;aade   ; alcance = nivel
	ld (0e424h),a		;aae1   ; alcance
	ld a,(0e35ch)		;aae4   ; si nivel > 3...
	ld e,a			;aae7
	ld a,003h		;aae8
	cp e			;aaea
	jp nc,en_el_penalti		;aaeb   ; si no, a en_el_penalti
	ld a,003h		;aaee   ; alcance = 3
	ld (0e424h),a		;aaf0   ; alcance
	ld a,(0e35ch)		;aaf3   ; si nivel > 4...
	ld e,a			;aaf6
	ld a,004h		;aaf7
	cp e			;aaf9
	jp nc,en_el_penalti		;aafa   ; si no, a en_el_penalti
	ld a,004h		;aafd   ; alcance = 4
	ld (0e424h),a		;aaff   ; alcance
	ld a,(0e358h)		;ab02   ; si maquinas = 4...
	ld e,a			;ab05
	ld a,004h		;ab06
	cp e			;ab08
	jp nz,en_el_penalti		;ab09   ; si no, a en_el_penalti
	ld a,003h		;ab0c   ; alcance = 3
	ld (0e424h),a		;ab0e   ; alcance
en_el_penalti:
	ld a,(0e3a0h)		;ab11   ; si penalti & equipo <> 0...
	ld hl,0e3c6h		;ab14   ; equipo
	ld c,(hl)			;ab17
	and c			;ab18   ; penalti & equipo
	or a			;ab19
	jp z,a_la_derecha_portero		;ab1a   ; si no, a a_la_derecha_portero
	call se_tira		;ab1d   ; en el penalti va a un lado u otro: el del ordenador, segun los segundos del reloj
a_la_derecha_portero:
	ld a,(0e212h)		;ab20   ; si portero_x + alcance < p8...
	ld e,a			;ab23
	ld a,(0e3ceh)		;ab24   ; portero x
	ld hl,0e424h		;ab27   ; alcance
	ld c,(hl)			;ab2a
	add a,c			;ab2b
	cp e			;ab2c
	jp nc,a_la_izquierda_portero		;ab2d   ; si no, a a_la_izquierda_portero
	ld a,(0e3ceh)		;ab30   ; si portero_x <= 100...
	ld e,a			;ab33
	ld a,064h		;ab34
	cp e			;ab36
	jp c,a_la_izquierda_portero		;ab37   ; si no, a a_la_izquierda_portero
	ld a,(0e3ceh)		;ab3a   ; portero_x = portero_x + alcance
	ld hl,0e424h		;ab3d   ; alcance
	ld c,(hl)			;ab40
	add a,c			;ab41
	ld (0e3ceh),a		;ab42   ; portero x
	call v_azar		;ab45   ; dibujo_portero = azar & 2 + 128
	ld c,002h		;ab48
	and c			;ab4a
	ld c,080h		;ab4b
	add a,c			;ab4d
	ld (0e392h),a		;ab4e   ; dibujo portero
	jp la_para		;ab51
a_la_izquierda_portero:
	ld a,(0e212h)		;ab54   ; si portero_x - alcance >= p8...
	ld e,a			;ab57
	ld a,(0e3ceh)		;ab58   ; portero x
	ld hl,0e424h		;ab5b   ; alcance
	ld c,(hl)			;ab5e
	sub c			;ab5f
	cp e			;ab60
	jp c,la_para		;ab61   ; si no, a la_para
	ld a,(0e3ceh)		;ab64   ; si portero_x > 70...
	ld e,a			;ab67
	ld a,046h		;ab68
	cp e			;ab6a
	jp nc,la_para		;ab6b   ; si no, a la_para
	ld a,(0e3ceh)		;ab6e   ; portero_x = portero_x - alcance
	ld hl,0e424h		;ab71   ; alcance
	ld c,(hl)			;ab74
	sub c			;ab75
	ld (0e3ceh),a		;ab76   ; portero x
	call v_azar		;ab79   ; dibujo_portero = azar & 2 + 128
	ld c,002h		;ab7c
	and c			;ab7e
	ld c,080h		;ab7f
	add a,c			;ab81
	ld (0e392h),a		;ab82   ; dibujo portero
la_para:		; Si el balon le pasa a 5 de lado y 8 de largo
	ld a,(0e3ceh)		;ab85   ; si portero_x + 2 - balon_x + 5 <= 10...
	ld c,002h		;ab88
	add a,c			;ab8a   ; portero_x + 2
	ld hl,0e3a8h		;ab8b   ; balon x
	ld c,(hl)			;ab8e
	sub c			;ab8f   ; portero_x + 2 - balon_x
	ld c,005h		;ab90
	add a,c			;ab92   ; portero_x + 2 - balon_x + 5
	ld e,a			;ab93
	ld a,00ah		;ab94
	cp e			;ab96
	jp c,fin_del_portero		;ab97   ; si no, a fin_del_portero
	ld hl,(0e3cah)		;ab9a   ; si portero_y - balon_y + 8 <= 16...
	ld bc,(0e3a6h)		;ab9d   ; balon y
	xor a			;aba1
	sbc hl,bc		;aba2   ; portero_y - balon_y
	ld bc,00008h		;aba4
	add hl,bc			;aba7   ; portero_y - balon_y + 8
	ex de,hl			;aba8
	ld hl,00010h		;aba9
	xor a			;abac
	sbc hl,de		;abad
	jp c,fin_del_portero		;abaf   ; si no, a fin_del_portero
	ld a,(0e3a8h)		;abb2   ; portero_x = balon_x - 2
	ld c,002h		;abb5
	sub c			;abb7
	ld (0e3ceh),a		;abb8   ; portero x
	ld a,000h		;abbb   ; penalti = 0
	ld (0e3a0h),a		;abbd   ; penalti
	ld a,000h		;abc0   ; de_corner_2 = 0
	ld (0e39eh),a		;abc2   ; de corner 2
	ld a,(0e3c6h)		;abc5   ; y ya la tiene
	ld (0e3b4h),a		;abc8   ; lo tiene portero
	ld a,00bh		;abcb   ; cuadro_parada = 11
	ld (0e3b2h),a		;abcd   ; cuadro parada
	ld a,(0e3c6h)		;abd0   ; parada = equipo
	ld (0e3b0h),a		;abd3   ; parada
	ld a,(0e3c6h)		;abd6   ; dueno = equipo
	ld (0e38ah),a		;abd9   ; dueno
	ld a,(0e3c6h)		;abdc   ; ultimo_equipo = equipo
	ld (0e394h),a		;abdf   ; ultimo equipo
	ld a,006h		;abe2   ; ultimo_jugador = 6
	ld (0e426h),a		;abe4   ; ultimo jugador
	ld a,006h		;abe7   ; activo = 6
	ld (0e3d4h),a		;abe9   ; activo
	jp la_ha_parado		;abec
fin_del_portero:
	ret			;abef
se_tira:		; En el penalti va a un lado u otro: el del ordenador, segun los segundos del reloj
	ld hl,0be05h		;abf0   ; p1 = [0xBE05 + 1]
	ld bc,00001h		;abf3
	add hl,bc			;abf6   ; 0xBE05 + 1
	ld a,(hl)			;abf7
	ld (0e204h),a		;abf8   ; p1
	call v_mitad_8		;abfb   ; a / 2, con signo, en p1
	ld a,(0e204h)		;abfe   ; mando = p1 & 15
	ld c,00fh		;ac01
	and c			;ac03
	ld (0e3eah),a		;ac04   ; mando
	ld a,(0e3ceh)		;ac07   ; p8 = portero_x + alcance
	ld hl,0e424h		;ac0a   ; alcance
	ld c,(hl)			;ac0d
	add a,c			;ac0e
	ld (0e212h),a		;ac0f   ; p8
	ld a,(0e358h)		;ac12   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;ac15   ; equipo
	ld c,(hl)			;ac18
	and c			;ac19   ; maquinas & equipo
	or a			;ac1a
	jp nz,hacia_un_lado		;ac1b   ; si no, a hacia_un_lado
	call lee_sus_teclas		;ac1e
hacia_un_lado:
	ld a,(0e3eah)		;ac21   ; si mando & 1 <> 0...
	ld c,001h		;ac24   ; 1: derecha
	and c			;ac26   ; mando & 1
	or a			;ac27
	jp z,o_al_otro		;ac28   ; si no, a o_al_otro
	ld a,0c8h		;ac2b   ; p8 = 200
	ld (0e212h),a		;ac2d   ; p8
o_al_otro:
	ld a,(0e3eah)		;ac30   ; si mando & 2 <> 0...
	ld c,002h		;ac33   ; 2: izquierda
	and c			;ac35   ; mando & 2
	or a			;ac36
	jp z,fin_se_tira		;ac37   ; si no, a fin_se_tira
	ld a,000h		;ac3a   ; p8 = 0
	ld (0e212h),a		;ac3c   ; p8
fin_se_tira:
	ret			;ac3f
la_ha_parado:		; Once cuadros en el suelo
	ld a,(0e3b2h)		;ac40   ; cuadro_parada = cuadro_parada - 1
	ld c,001h		;ac43
	sub c			;ac45
	ld (0e3b2h),a		;ac46   ; cuadro parada
	ld a,07ch		;ac49   ; dibujo_portero = 124
	ld (0e392h),a		;ac4b   ; dibujo portero
	ld a,(0e3b2h)		;ac4e   ; si cuadro_parada > 9...
	ld e,a			;ac51
	ld a,009h		;ac52
	cp e			;ac54
	jp nc,se_levanta		;ac55   ; si no, a se_levanta
	ld a,(0e3beh)		;ac58   ; si dibujo_balon > 110...
	ld e,a			;ac5b
	ld a,06eh		;ac5c
	cp e			;ac5e
	jp nc,se_levanta		;ac5f   ; si no, a se_levanta
	ld a,07ah		;ac62   ; dibujo_portero = 122
	ld (0e392h),a		;ac64   ; dibujo portero
	ret			;ac67
se_levanta:
	ld a,(0e3b2h)		;ac68   ; si cuadro_parada <= 7...
	ld e,a			;ac6b
	ld a,007h		;ac6c
	cp e			;ac6e
	jp c,sigue_levantandose		;ac6f   ; si no, a sigue_levantandose
	ld a,07eh		;ac72   ; dibujo_portero = 126
	ld (0e392h),a		;ac74   ; dibujo portero
	ld a,(0e3b2h)		;ac77   ; si cuadro_parada = 0...
	or a			;ac7a
	jp nz,sigue_levantandose		;ac7b   ; si no, a sigue_levantandose
	ld a,000h		;ac7e   ; parada = 0
	ld (0e3b0h),a		;ac80   ; parada
	ld a,(0e3c6h)		;ac83   ; saca = equipo
	ld (0e35ah),a		;ac86   ; saca
	ld a,000h		;ac89   ; vueltas_portero = 0
	ld (0e438h),a		;ac8b   ; vueltas portero
sigue_levantandose:
	ret			;ac8e
saca_el_portero:		; A los 60 cuadros, sin preguntar
	call lo_lleva_un_jugador		;ac8f
	ld a,(0e438h)		;ac92   ; vueltas_portero = vueltas_portero + 1
	ld c,001h		;ac95
	add a,c			;ac97
	ld (0e438h),a		;ac98   ; vueltas portero
	ld a,(0e438h)		;ac9b   ; si vueltas_portero > 60...
	ld e,a			;ac9e
	ld a,03ch		;ac9f
	cp e			;aca1
	jp nc,carga_fuerza		;aca2   ; si no, a carga_fuerza
	ld a,008h		;aca5   ; fuerza_portero = 8
	ld (0e43ah),a		;aca7   ; fuerza portero
	ld a,000h		;acaa   ; boton = 0
	ld (0e378h),a		;acac   ; boton
carga_fuerza:
	ld a,(0e378h)		;acaf   ; si boton <> 0...
	or a			;acb2
	jp z,y_la_suelta		;acb3   ; si no, a y_la_suelta
	ld a,(0e43ah)		;acb6   ; fuerza_portero = (fuerza_portero + 2) & 15
	ld c,002h		;acb9
	add a,c			;acbb   ; fuerza_portero + 2
	ld c,00fh		;acbc
	and c			;acbe
	ld (0e43ah),a		;acbf   ; fuerza portero
	ld a,(0e43ah)		;acc2   ; p3 = fuerza_portero
	ld (0e208h),a		;acc5   ; p3
	ld a,(0e3c6h)		;acc8   ; p1 = equipo
	ld (0e204h),a		;accb   ; p1
	ld a,(0e3ach)		;acce   ; k = parte
	ld (0e22ah),a		;acd1   ; k
	call v_pinta_fuerza		;acd4
	ld a,07ah		;acd7   ; dibujo_portero = 122
	ld (0e392h),a		;acd9   ; dibujo portero
y_la_suelta:
	ld a,(0e378h)		;acdc   ; si boton = 0...
	or a			;acdf
	jp nz,fin_saca_portero		;ace0   ; si no, a fin_saca_portero
	ld a,07eh		;ace3   ; dibujo_portero = 126
	ld (0e392h),a		;ace5   ; dibujo portero
	ld a,(0e43ah)		;ace8   ; si fuerza_portero <> 0...
	or a			;aceb
	jp z,fin_saca_portero		;acec   ; si no, a fin_saca_portero
	ld a,(0e3c8h)		;acef   ; mando = ataca
	ld (0e3eah),a		;acf2   ; mando
	ld a,(0e43ah)		;acf5   ; fuerza = fuerza_portero
	ld (0e418h),a		;acf8   ; fuerza
	call chuta		;acfb   ; suelta el boton: con el balon, chuta o pasa; sin el, entra al suelo
	ld a,000h		;acfe   ; fuerza_portero = 0
	ld (0e43ah),a		;ad00   ; fuerza portero
	ld a,07ch		;ad03   ; dibujo_portero = 124
	ld (0e392h),a		;ad05   ; dibujo portero
fin_saca_portero:
	ret			;ad08
prueba_el_balon:		; Mira si llega al balon y que hace con el
	ld a,(0e3deh)		;ad09   ; si cuadros_fuera | parada <> 0...
	ld hl,0e3b0h		;ad0c   ; parada
	ld c,(hl)			;ad0f
	or c			;ad10   ; cuadros_fuera | parada
	or a			;ad11
	jp z,si_va_suelto		;ad12   ; si no, a si_va_suelto
	ret			;ad15
si_va_suelto:
	ld a,000h		;ad16   ; chuta = 0
	ld (0e420h),a		;ad18   ; chuta
	ld a,(0e38ah)		;ad1b   ; si dueno = 0...
	or a			;ad1e
	jp nz,si_va_bajo		;ad1f   ; si no, a si_va_bajo
	ld a,(0e372h)		;ad22   ; si en_vuelo <= 1...
	ld e,a			;ad25
	ld a,001h		;ad26   ; 1: en el aire
	cp e			;ad28
	jp c,si_va_bajo		;ad29   ; si no, a si_va_bajo
	call alcance_segun_quien		;ad2c   ; el del equipo que lo acaba de chutar llega menos
	ld a,(0e42ah)		;ad2f   ; si lo_toca <> 0...
	or a			;ad32
	jp z,si_va_bajo		;ad33   ; si no, a si_va_bajo
	jp llega_al_balon		;ad36
si_va_bajo:
	ld a,(0e38ah)		;ad39   ; si dueno = 0...
	or a			;ad3c
	jp nz,presiona_y_roba		;ad3d   ; si no, a presiona_y_roba
	ld a,(0e3bch)		;ad40   ; si altura > 4...
	ld e,a			;ad43
	ld a,004h		;ad44
	cp e			;ad46
	jp nc,presiona_y_roba		;ad47   ; si no, a presiona_y_roba
	ld a,(0e378h)		;ad4a   ; si boton <> 0...
	or a			;ad4d
	jp z,presiona_y_roba		;ad4e   ; si no, a presiona_y_roba
	ld hl,(0e400h)		;ad51   ; si x - balon_x - balon_vx + 8 <= 16...
	ld bc,(0e3a8h)		;ad54   ; balon x
	xor a			;ad58
	sbc hl,bc		;ad59   ; x - balon_x
	ld bc,(0e40ch)		;ad5b   ; balon vx
	xor a			;ad5f
	sbc hl,bc		;ad60   ; x - balon_x - balon_vx
	ld bc,00008h		;ad62
	add hl,bc			;ad65   ; x - balon_x - balon_vx + 8
	ex de,hl			;ad66
	ld hl,00010h		;ad67
	xor a			;ad6a
	sbc hl,de		;ad6b
	jp c,presiona_y_roba		;ad6d   ; si no, a presiona_y_roba
	ld hl,(0e3feh)		;ad70   ; si y - balon_y - balon_vy + 16 <= 32...
	ld bc,(0e3a6h)		;ad73   ; balon y
	xor a			;ad77
	sbc hl,bc		;ad78   ; y - balon_y
	ld bc,(0e40eh)		;ad7a   ; balon vy
	xor a			;ad7e
	sbc hl,bc		;ad7f   ; y - balon_y - balon_vy
	ld bc,00010h		;ad81
	add hl,bc			;ad84   ; y - balon_y - balon_vy + 16
	ex de,hl			;ad85
	ld hl,00020h		;ad86
	xor a			;ad89
	sbc hl,de		;ad8a
	jp c,presiona_y_roba		;ad8c   ; si no, a presiona_y_roba
	ld a,004h		;ad8f   ; accion = 4
	ld (0e406h),a		;ad91   ; accion
	ld a,000h		;ad94   ; cuadro = 0
	ld (0e408h),a		;ad96   ; cuadro
presiona_y_roba:		; El ordenador roba mas cuanto mayor es la dificultad
	ld a,(0e38ah)		;ad99   ; si 3 - equipo = dueno...
	ld e,a			;ad9c
	ld a,003h		;ad9d
	ld hl,0e3c6h		;ad9f   ; equipo
	ld c,(hl)			;ada2
	sub c			;ada3   ; 3 - equipo
	cp e			;ada4
	jp nz,nada_que_hacer		;ada5   ; si no, a nada_que_hacer
	ld a,(0e358h)		;ada8   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;adab   ; equipo
	ld c,(hl)			;adae
	and c			;adaf   ; maquinas & equipo
	or a			;adb0
	jp z,nada_que_hacer		;adb1   ; si no, a nada_que_hacer
	ld a,(0e216h)		;adb4   ; si cercano = num...
	ld e,a			;adb7
	ld a,(0e422h)		;adb8   ; cercano
	cp e			;adbb
	jp nz,nada_que_hacer		;adbc   ; si no, a nada_que_hacer
	call v_azar		;adbf   ; si nivel >= azar() & 7...
	ld bc,00007h		;adc2
	ld a,b			;adc5
	and h			;adc6
	ld h,a			;adc7
	ld a,c			;adc8
	and l			;adc9   ; azar & 7
	ld l,a			;adca
	ex de,hl			;adcb
	ld a,(0e35ch)		;adcc   ; nivel
	cp e			;adcf
	jp c,nada_que_hacer		;add0   ; si no, a nada_que_hacer
	ld a,(0e43ch)		;add3   ; si distancia <= 16...
	ld e,a			;add6
	ld a,010h		;add7
	cp e			;add9
	jp c,nada_que_hacer		;adda   ; si no, a nada_que_hacer
	call v_azar		;addd   ; fuerza = azar & 7 + 5
	ld c,007h		;ade0
	and c			;ade2   ; azar & 7
	ld c,005h		;ade3
	add a,c			;ade5
	ld (0e418h),a		;ade6   ; fuerza
nada_que_hacer:
	ret			;ade9
llega_al_balon:		; Con el boton apretado, chuta sin pararlo; si no, lo controla
	ld a,(0e358h)		;adea   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;aded   ; equipo
	ld c,(hl)			;adf0
	and c			;adf1   ; maquinas & equipo
	or a			;adf2
	jp nz,lo_controla		;adf3   ; si no, a lo_controla
	ld a,(0e3eah)		;adf6   ; p3 = mando
	ld (0e208h),a		;adf9   ; p3
	call lee_sus_teclas		;adfc
	ld a,(0e208h)		;adff   ; mando = p3
	ld (0e3eah),a		;ae02   ; mando
	ld a,(0e378h)		;ae05   ; si boton <> 0...
	or a			;ae08
	jp z,lo_controla		;ae09   ; si no, a lo_controla
	call lee_sus_teclas		;ae0c
	jp al_primer_toque		;ae0f
lo_controla:
	ld a,(0e372h)		;ae12   ; si en_vuelo = 0...
	or a			;ae15
	jp nz,fin_del_control		;ae16   ; si no, a fin_del_control
	ld a,(0e3c6h)		;ae19   ; dueno = equipo
	ld (0e38ah),a		;ae1c   ; dueno
	ld a,000h		;ae1f   ; altura = 0
	ld (0e3bch),a		;ae21   ; altura
	ld a,(0e216h)		;ae24   ; activo = num
	ld (0e3d4h),a		;ae27   ; activo
	ld a,000h		;ae2a   ; fuerza = 0
	ld (0e418h),a		;ae2c   ; fuerza
fin_del_control:
	ret			;ae2f
al_primer_toque:
	ld a,(0e406h)		;ae30   ; si accion <> 4...
	ld e,a			;ae33
	ld a,004h		;ae34   ; 4: salta a rematar de cabeza
	cp e			;ae36
	jp z,con_que_fuerza		;ae37   ; si no, a con_que_fuerza
	ld a,001h		;ae3a   ; chuta = 1
	ld (0e420h),a		;ae3c   ; chuta
con_que_fuerza:		; 14; de cabeza, 6
	ld a,(0e3eah)		;ae3f   ; rumbo_balon = mando
	ld (0e3f4h),a		;ae42   ; rumbo balon
	ld a,(0e3c6h)		;ae45   ; dueno = equipo
	ld (0e38ah),a		;ae48   ; dueno
	call velocidad_del_mando		;ae4b
	ld a,000h		;ae4e   ; boton = 0
	ld (0e378h),a		;ae50   ; boton
	ld a,(0e3c6h)		;ae53   ; ultimo_equipo = equipo
	ld (0e394h),a		;ae56   ; ultimo equipo
	ld a,(0e216h)		;ae59   ; ultimo_jugador = num
	ld (0e426h),a		;ae5c   ; ultimo jugador
	ld a,00eh		;ae5f   ; fuerza = 14
	ld (0e418h),a		;ae61   ; fuerza
	ld a,(0e406h)		;ae64   ; si accion = 4...
	ld e,a			;ae67
	ld a,004h		;ae68   ; 4: salta a rematar de cabeza
	cp e			;ae6a
	jp nz,fin_primer_toque		;ae6b   ; si no, a fin_primer_toque
	ld a,006h		;ae6e   ; fuerza = 6
	ld (0e418h),a		;ae70   ; fuerza
fin_primer_toque:
	ret			;ae73
alcance_segun_quien:		; El del equipo que lo acaba de chutar llega menos
	ld hl,00008h		;ae74   ; alcance = 8
	ld (0e424h),hl		;ae77   ; alcance
	ld a,004h		;ae7a   ; p1 = 4
	ld (0e204h),a		;ae7c   ; p1
	ld a,(0e3c6h)		;ae7f   ; si ultimo_equipo <> equipo...
	ld e,a			;ae82
	ld a,(0e394h)		;ae83   ; ultimo equipo
	cp e			;ae86
	jp z,saltando_llega_mas		;ae87   ; si no, a saltando_llega_mas
	ld hl,00004h		;ae8a   ; alcance = 4
	ld (0e424h),hl		;ae8d   ; alcance
	ld a,002h		;ae90   ; p1 = 2
	ld (0e204h),a		;ae92   ; p1
saltando_llega_mas:
	ld a,(0e406h)		;ae95   ; si accion = 4...
	ld e,a			;ae98
	ld a,004h		;ae99   ; 4: salta a rematar de cabeza
	cp e			;ae9b
	jp nz,mira_si_llega		;ae9c   ; si no, a mira_si_llega
	ld hl,00004h		;ae9f   ; alcance = 4
	ld (0e424h),hl		;aea2   ; alcance
	ld a,014h		;aea5   ; p1 = 20
	ld (0e204h),a		;aea7   ; p1
mira_si_llega:
	ld a,000h		;aeaa   ; lo_toca = 0
	ld (0e42ah),a		;aeac   ; lo toca
	ld a,(0e3bch)		;aeaf   ; si p1 >= altura...
	ld e,a			;aeb2
	ld a,(0e204h)		;aeb3   ; p1
	cp e			;aeb6
	jp c,fin_mira		;aeb7   ; si no, a fin_mira
	ld hl,(0e400h)		;aeba   ; si alcance + alcance >= x - balon_x + alcance...
	ld bc,(0e3a8h)		;aebd   ; balon x
	xor a			;aec1
	sbc hl,bc		;aec2   ; x - balon_x
	ld bc,(0e424h)		;aec4   ; alcance
	add hl,bc			;aec8   ; x - balon_x + alcance
	ex de,hl			;aec9
	ld hl,(0e424h)		;aeca   ; alcance
	ld bc,(0e424h)		;aecd   ; alcance
	add hl,bc			;aed1   ; alcance + alcance
	xor a			;aed2
	sbc hl,de		;aed3
	jp c,fin_mira		;aed5   ; si no, a fin_mira
	ld hl,(0e3feh)		;aed8   ; si alcance + alcance + alcance + alcance >= y - balon_y + alcance + alcance...
	ld bc,(0e3a6h)		;aedb   ; balon y
	xor a			;aedf
	sbc hl,bc		;aee0   ; y - balon_y
	ld bc,(0e424h)		;aee2   ; alcance
	add hl,bc			;aee6   ; y - balon_y + alcance
	ld bc,(0e424h)		;aee7   ; alcance
	add hl,bc			;aeeb   ; y - balon_y + alcance + alcance
	ex de,hl			;aeec
	ld hl,(0e424h)		;aeed   ; alcance
	ld bc,(0e424h)		;aef0   ; alcance
	add hl,bc			;aef4   ; alcance + alcance
	ld bc,(0e424h)		;aef5   ; alcance
	add hl,bc			;aef9   ; alcance + alcance + alcance
	ld bc,(0e424h)		;aefa   ; alcance
	add hl,bc			;aefe   ; alcance + alcance + alcance + alcance
	xor a			;aeff
	sbc hl,de		;af00
	jp c,fin_mira		;af02   ; si no, a fin_mira
	ld a,001h		;af05   ; lo_toca = 1
	ld (0e42ah),a		;af07   ; lo toca
fin_mira:
	ret			;af0a
ultimo_defensa:		; La linea del rival mas adelantado, para no pasarse
	ld hl,(0e3c2h)		;af0b   ; i = fichas_rival
	ld (0e21eh),hl		;af0e   ; i
	ld hl,00000h		;af11   ; ultimo_rival = 0
	ld (0e432h),hl		;af14   ; ultimo rival
	ld a,(0e3c6h)		;af17   ; si equipo = 1...
	ld e,a			;af1a
	ld a,001h		;af1b   ; 1: el que ataca hacia arriba
	cp e			;af1d
	jp nz,recorre_rivales		;af1e   ; si no, a recorre_rivales
	ld hl,0ffffh		;af21   ; ultimo_rival = 0xFFFF
	ld (0e432h),hl		;af24   ; ultimo rival
recorre_rivales:
	ld a,001h		;af27   ; num = 1
	ld (0e216h),a		;af29   ; num
	ld a,005h		;af2c   ; fin_num = 5
	ld (0e24ah),a		;af2e   ; fin num
uno_de_ellos:
	ld hl,(0e21eh)		;af31   ; p1 = [i]
	ld a,(hl)			;af34
	inc hl			;af35
	ld h,(hl)			;af36
	ld l,a			;af37
	ld (0e204h),hl		;af38   ; p1
	ld a,(0e3c6h)		;af3b   ; si equipo = 2...
	ld e,a			;af3e
	ld a,002h		;af3f   ; 2: el que ataca hacia abajo
	cp e			;af41
	jp nz,cual_es_del_1		;af42   ; si no, a cual_es_del_1
	ld hl,(0e204h)		;af45   ; si ultimo_rival < p1...
	ex de,hl			;af48
	ld hl,(0e432h)		;af49   ; ultimo rival
	xor a			;af4c
	sbc hl,de		;af4d
	jp nc,cual_es_del_1		;af4f   ; si no, a cual_es_del_1
	ld hl,(0e204h)		;af52   ; ultimo_rival = p1
	ld (0e432h),hl		;af55   ; ultimo rival
cual_es_del_1:
	ld a,(0e3c6h)		;af58   ; si equipo = 1...
	ld e,a			;af5b
	ld a,001h		;af5c   ; 1: el que ataca hacia arriba
	cp e			;af5e
	jp nz,siguiente_rival		;af5f   ; si no, a siguiente_rival
	ld hl,(0e204h)		;af62   ; si ultimo_rival >= p1...
	ex de,hl			;af65
	ld hl,(0e432h)		;af66   ; ultimo rival
	xor a			;af69
	sbc hl,de		;af6a
	jp c,siguiente_rival		;af6c   ; si no, a siguiente_rival
	ld hl,(0e204h)		;af6f   ; ultimo_rival = p1
	ld (0e432h),hl		;af72   ; ultimo rival
siguiente_rival:
	ld hl,(0e21eh)		;af75   ; i = i + 16
	ld bc,00010h		;af78
	add hl,bc			;af7b
	ld (0e21eh),hl		;af7c   ; i
	ld hl,0e216h		;af7f   ; num = num + 1
	inc (hl)			;af82
	ld a,(0e24ah)		;af83   ; si fin_num < num...
	cp (hl)			;af86
	jp nc,uno_de_ellos		;af87   ; si no, a uno_de_ellos
	ret			;af8a
busca_el_cercano:		; El jugador mas cerca del balon, o de donde va a caer
	ld hl,(0e3a6h)		;af8b   ; mira_y = balon_y
	ld (0e43eh),hl		;af8e   ; mira y
	ld hl,(0e3a8h)		;af91   ; mira_x = balon_x
	ld (0e440h),hl		;af94   ; mira x
	ld hl,(0e372h)		;af97   ; si en_vuelo <> 0...
	ld a,h			;af9a
	or l			;af9b
	jp z,desde_cero		;af9c   ; si no, a desde_cero
	ld hl,(0e3e4h)		;af9f   ; mira_y = cae_y
	ld (0e43eh),hl		;afa2   ; mira y
	ld a,(0e3e6h)		;afa5   ; mira_x = cae_x
	ld (0e440h),a		;afa8   ; mira x
desde_cero:
	ld a,000h		;afab   ; desmarcado = 0
	ld (0e442h),a		;afad   ; desmarcado
	ld a,063h		;afb0   ; cercano = 99
	ld (0e422h),a		;afb2   ; cercano
	ld hl,0ffffh		;afb5   ; distancia = 0xFFFF
	ld (0e43ch),hl		;afb8   ; distancia
	ld hl,(0e3c0h)		;afbb   ; i = fichas
	ld (0e21eh),hl		;afbe   ; i
	ld a,001h		;afc1   ; num = 1
	ld (0e216h),a		;afc3   ; num
	ld a,005h		;afc6   ; fin_num = 5
	ld (0e24ah),a		;afc8   ; fin num
mide_uno:		; Distancia: lo que hay de largo mas lo que hay de lado
	ld hl,(0e21eh)		;afcb   ; p1 = [i] - mira_y
	ld a,(hl)			;afce
	inc hl			;afcf
	ld h,(hl)			;afd0
	ld l,a			;afd1
	ld bc,(0e43eh)		;afd2   ; mira y
	xor a			;afd6
	sbc hl,bc		;afd7
	ld (0e204h),hl		;afd9   ; p1
	call v_sin_signo		;afdc   ; hL sin signo, en p1
	ld hl,(0e204h)		;afdf   ; p2 = p1
	ld (0e206h),hl		;afe2   ; p2
	ld hl,(0e21eh)		;afe5   ; p1 = [i + 2].b - mira_x
	ld bc,00002h		;afe8
	add hl,bc			;afeb   ; i + 2
	ld l,(hl)			;afec
	ld h,000h		;afed
	ld bc,(0e440h)		;afef   ; mira x
	xor a			;aff3
	sbc hl,bc		;aff4
	ld (0e204h),hl		;aff6   ; p1
	call v_sin_signo		;aff9   ; hL sin signo, en p1
	ld a,(0e216h)		;affc   ; si activo = num...
	ld e,a			;afff
	ld a,(0e3d4h)		;b000   ; activo
	cp e			;b003
	jp nz,si_es_mas_corta		;b004   ; si no, a si_es_mas_corta
	ld hl,(0e204h)		;b007   ; d_activo = p1 + p2
	ld bc,(0e206h)		;b00a   ; p2
	add hl,bc			;b00e
	ld (0e436h),hl		;b00f   ; d activo
si_es_mas_corta:
	ld hl,(0e204h)		;b012   ; si distancia < p1 + p2...
	ld bc,(0e206h)		;b015   ; p2
	add hl,bc			;b019
	ex de,hl			;b01a
	ld hl,(0e43ch)		;b01b   ; distancia
	xor a			;b01e
	sbc hl,de		;b01f
	jp nc,el_activo_no_cuenta		;b021   ; si no, a el_activo_no_cuenta
	jp mide_el_siguiente		;b024
el_activo_no_cuenta:
	ld a,(0e216h)		;b027   ; si activo = num...
	ld e,a			;b02a
	ld a,(0e3d4h)		;b02b   ; activo
	cp e			;b02e
	jp nz,ni_el_que_lo_lleva		;b02f   ; si no, a ni_el_que_lo_lleva
	ld a,(0e358h)		;b032   ; si maquinas & equipo = 0...
	ld hl,0e3c6h		;b035   ; equipo
	ld c,(hl)			;b038
	and c			;b039   ; maquinas & equipo
	or a			;b03a
	jp nz,ni_el_que_lo_lleva		;b03b   ; si no, a ni_el_que_lo_lleva
	jp mide_el_siguiente		;b03e
ni_el_que_lo_lleva:
	ld a,(0e216h)		;b041   ; si activo = num...
	ld e,a			;b044
	ld a,(0e3d4h)		;b045   ; activo
	cp e			;b048
	jp nz,va_por_delante		;b049   ; si no, a va_por_delante
	ld a,(0e38ah)		;b04c   ; si equipo = dueno...
	ld e,a			;b04f
	ld a,(0e3c6h)		;b050   ; equipo
	cp e			;b053
	jp nz,va_por_delante		;b054   ; si no, a va_por_delante
	jp mide_el_siguiente		;b057
va_por_delante:
	ld hl,00000h		;b05a   ; alcance = 0
	ld (0e424h),hl		;b05d   ; alcance
	ld a,(0e3c8h)		;b060   ; si ataca = 8...
	ld e,a			;b063
	ld a,008h		;b064
	cp e			;b066
	jp nz,o_por_delante_el_2		;b067   ; si no, a o_por_delante_el_2
	ld hl,(0e21eh)		;b06a   ; si balon_y + alcance < [i]...
	ld a,(hl)			;b06d
	inc hl			;b06e
	ld h,(hl)			;b06f
	ld l,a			;b070
	ex de,hl			;b071
	ld hl,(0e3a6h)		;b072   ; balon y
	ld bc,(0e424h)		;b075   ; alcance
	add hl,bc			;b079   ; balon_y + alcance
	xor a			;b07a
	sbc hl,de		;b07b
	jp nc,o_por_delante_el_2		;b07d   ; si no, a o_por_delante_el_2
	jp el_mejor_de_momento		;b080
o_por_delante_el_2:
	ld a,(0e3c8h)		;b083   ; si ataca = 4...
	ld e,a			;b086
	ld a,004h		;b087
	cp e			;b089
	jp nz,lo_apunta_desmarcado		;b08a   ; si no, a lo_apunta_desmarcado
	ld hl,(0e21eh)		;b08d   ; si balon_y >= [i] + alcance...
	ld a,(hl)			;b090
	inc hl			;b091
	ld h,(hl)			;b092
	ld l,a			;b093
	ld bc,(0e424h)		;b094   ; alcance
	add hl,bc			;b098   ; [i] + alcance
	ex de,hl			;b099
	ld hl,(0e3a6h)		;b09a   ; balon y
	xor a			;b09d
	sbc hl,de		;b09e
	jp c,lo_apunta_desmarcado		;b0a0   ; si no, a lo_apunta_desmarcado
	jp el_mejor_de_momento		;b0a3
lo_apunta_desmarcado:
	ld a,(0e216h)		;b0a6   ; desmarcado = num
	ld (0e442h),a		;b0a9   ; desmarcado
el_mejor_de_momento:
	ld a,(0e216h)		;b0ac   ; cercano = num
	ld (0e422h),a		;b0af   ; cercano
	ld hl,(0e204h)		;b0b2   ; distancia = p1 + p2
	ld bc,(0e206h)		;b0b5   ; p2
	add hl,bc			;b0b9
	ld (0e43ch),hl		;b0ba   ; distancia
mide_el_siguiente:
	ld hl,(0e21eh)		;b0bd   ; i = i + 16
	ld bc,00010h		;b0c0
	add hl,bc			;b0c3
	ld (0e21eh),hl		;b0c4   ; i
	ld hl,0e216h		;b0c7   ; num = num + 1
	inc (hl)			;b0ca
	ld a,(0e24ah)		;b0cb   ; si fin_num < num...
	cp (hl)			;b0ce
	jp nc,mide_uno		;b0cf   ; si no, a mide_uno
	ld hl,(0e43ch)		;b0d2   ; d_cercano = distancia
	ld (0e434h),hl		;b0d5   ; d cercano
	ld hl,(0e43ch)		;b0d8   ; si d_activo < distancia...
	ex de,hl			;b0db
	ld hl,(0e436h)		;b0dc   ; d activo
	xor a			;b0df
	sbc hl,de		;b0e0
	jp nc,fin_busca		;b0e2   ; si no, a fin_busca
	ld hl,(0e436h)		;b0e5   ; distancia = d_activo
	ld (0e43ch),hl		;b0e8   ; distancia
fin_busca:
	ret			;b0eb
chuta:		; Suelta el boton: con el balon, chuta o pasa; sin el, entra al suelo
	ld a,(0e3b0h)		;b0ec   ; si parada <> 0...
	or a			;b0ef
	jp z,cambia_de_jugador		;b0f0   ; si no, a cambia_de_jugador
	ret			;b0f3
cambia_de_jugador:		; Si hay otro mas cerca, pasa a manejarse ese
	ld a,(0e3c6h)		;b0f4   ; p1 = equipo
	ld (0e204h),a		;b0f7   ; p1
	call v_vacia_fuerza		;b0fa
	ld hl,(0e436h)		;b0fd   ; si d_cercano < d_activo...
	ex de,hl			;b100
	ld hl,(0e434h)		;b101   ; d cercano
	xor a			;b104
	sbc hl,de		;b105
	jp nc,entra_o_chuta		;b107   ; si no, a entra_o_chuta
	ld a,(0e3d4h)		;b10a   ; p1 = activo
	ld (0e204h),a		;b10d   ; p1
	ld a,(0e422h)		;b110   ; activo = cercano
	ld (0e3d4h),a		;b113   ; activo
	ld a,(0e204h)		;b116   ; cercano = p1
	ld (0e422h),a		;b119   ; cercano
	ld hl,(0e436h)		;b11c   ; p1 = d_activo
	ld (0e204h),hl		;b11f   ; p1
	ld hl,(0e434h)		;b122   ; d_activo = d_cercano
	ld (0e436h),hl		;b125   ; d activo
	ld hl,(0e204h)		;b128   ; d_cercano = p1
	ld (0e434h),hl		;b12b   ; d cercano
entra_o_chuta:
	ld a,(0e38ah)		;b12e   ; si equipo <> dueno...
	ld e,a			;b131
	ld a,(0e3c6h)		;b132   ; equipo
	cp e			;b135
	jp z,lo_golpea		;b136   ; si no, a lo_golpea
	ld a,001h		;b139   ; p1 = 1
	ld (0e204h),a		;b13b   ; p1
	ld hl,046b5h		;b13e   ; p2 = 0x46B5
	ld (0e206h),hl		;b141   ; p2
	call v_efecto		;b144   ; p1 = lo que dura cada paso, p2 = los datos
	ld a,003h		;b147   ; accion = 3
	ld (0e406h),a		;b149   ; accion
	ld a,011h		;b14c   ; la entrada dura mas cuanta mas fuerza
	ld hl,0e418h		;b14e   ; fuerza
	ld c,(hl)			;b151
	sub c			;b152
	ld (0e204h),a		;b153   ; p1
	call v_mitad_8		;b156   ; a / 2, con signo, en p1
	call v_mitad_8		;b159   ; a / 2, con signo, en p1
	ld a,(0e204h)		;b15c   ; cuadro = p1
	ld (0e408h),a		;b15f   ; cuadro
	ld a,000h		;b162   ; fuerza = 0
	ld (0e418h),a		;b164   ; fuerza
	ret			;b167
lo_golpea:
	ld a,(0e38ah)		;b168   ; si equipo = dueno...
	ld e,a			;b16b
	ld a,(0e3c6h)		;b16c   ; equipo
	cp e			;b16f
	jp nz,que_golpe_suena		;b170   ; si no, a que_golpe_suena
	ld a,000h		;b173   ; dueno = 0
	ld (0e38ah),a		;b175   ; dueno
	ld a,002h		;b178   ; en_vuelo = 2
	ld (0e372h),a		;b17a   ; en vuelo
	ld a,(0e3eah)		;b17d   ; rumbo_balon = mando
	ld (0e3f4h),a		;b180   ; rumbo balon
que_golpe_suena:
	ld a,(0e396h)		;b183   ; si banda | lo_tiene_portero <> 0...
	ld hl,0e3b4h		;b186   ; lo tiene portero
	ld c,(hl)			;b189
	or c			;b18a   ; banda | lo_tiene_portero
	or a			;b18b
	jp z,golpe_normal		;b18c   ; si no, a golpe_normal
	ld a,000h		;b18f   ; p1 = 0
	ld (0e204h),a		;b191   ; p1
	ld hl,046cch		;b194   ; p2 = 0x46CC
	ld (0e206h),hl		;b197   ; p2
	call v_efecto		;b19a   ; p1 = lo que dura cada paso, p2 = los datos
	jp cuatro_potencias		;b19d
golpe_normal:
	ld a,001h		;b1a0   ; p1 = 1
	ld (0e204h),a		;b1a2   ; p1
	ld hl,04649h		;b1a5   ; p2 = 0x4649
	ld (0e206h),hl		;b1a8   ; p2
	call v_efecto		;b1ab   ; p1 = lo que dura cada paso, p2 = los datos
cuatro_potencias:		; La fuerza partida por cuatro: raso, medio, alto y muy alto (0xB8A7)
	ld a,(0e418h)		;b1ae   ; potencia = (fuerza / 2) & 6
	ld c,002h		;b1b1
	call v_divide_8		;b1b3
	ld c,006h		;b1b6
	and c			;b1b8
	ld (0e444h),a		;b1b9   ; potencia
	ld hl,(0e444h)		;b1bc   ; vuelo = [potencia + 0xB8A7]
	ld bc,0b8a7h		;b1bf   ; vuelos
	add hl,bc			;b1c2   ; potencia + 0xB8A7
	ld a,(hl)			;b1c3
	inc hl			;b1c4
	ld h,(hl)			;b1c5
	ld l,a			;b1c6
	ld (0e3f2h),hl		;b1c7   ; vuelo
	ld hl,(0e444h)		;b1ca   ; paso_y = [potencia + 0xB8AF].b
	ld bc,0b8afh		;b1cd   ; velocidades chut
	add hl,bc			;b1d0   ; potencia + 0xB8AF
	ld l,(hl)			;b1d1
	ld h,000h		;b1d2
	ld (0e3f6h),hl		;b1d4   ; paso y
	call v_mitad		;b1d7   ; hL / 2, con signo, en p1
	ld hl,(0e444h)		;b1da   ; paso_x = [potencia + 0xB8AF + 1]
	ld bc,0b8afh		;b1dd   ; velocidades chut
	add hl,bc			;b1e0   ; potencia + 0xB8AF
	ld bc,00001h		;b1e1
	add hl,bc			;b1e4   ; potencia + 0xB8AF + 1
	ld a,(hl)			;b1e5
	ld (0e3f8h),a		;b1e6   ; paso x
	ld a,(0e39eh)		;b1e9   ; si de_corner_2 <> 0...
	or a			;b1ec
	jp z,ya_ha_chutado		;b1ed   ; si no, a ya_ha_chutado
	ld hl,(0e204h)		;b1f0   ; paso_y = p1
	ld (0e3f6h),hl		;b1f3   ; paso y
ya_ha_chutado:
	ld a,(0e406h)		;b1f6   ; si accion <> 4...
	ld e,a			;b1f9
	ld a,004h		;b1fa   ; 4: salta a rematar de cabeza
	cp e			;b1fc
	jp z,mas_despacio_en_penalti		;b1fd   ; si no, a mas_despacio_en_penalti
	ld a,002h		;b200   ; accion = 2
	ld (0e406h),a		;b202   ; accion
mas_despacio_en_penalti:
	ld a,(0e3a0h)		;b205   ; si penalti <> 0...
	or a			;b208
	jp z,calcula_donde_cae		;b209   ; si no, a calcula_donde_cae
	ld a,(0e3f8h)		;b20c   ; paso_x = paso_x / 2
	ld c,002h		;b20f
	call v_divide_8		;b211
	ld (0e3f8h),a		;b214   ; paso x
calcula_donde_cae:
	call velocidad_del_mando		;b217
	ld a,(0e3a8h)		;b21a   ; cae_x = balon_x + vel_x
	ld hl,0e3fch		;b21d   ; vel x
	ld c,(hl)			;b220
	add a,c			;b221
	ld (0e3e6h),a		;b222   ; cae x
	ld hl,(0e3a6h)		;b225   ; cae_y = balon_y + vel_y
	ld bc,(0e3fah)		;b228   ; vel y
	add hl,bc			;b22c
	ld (0e3e4h),hl		;b22d   ; cae y
	ld a,000h		;b230   ; fuerza = 0
	ld (0e418h),a		;b232   ; fuerza
	ld a,000h		;b235   ; lo_tiene_portero = 0
	ld (0e3b4h),a		;b237   ; lo tiene portero
	ld a,000h		;b23a   ; saca = 0
	ld (0e35ah),a		;b23c   ; saca
	ld a,000h		;b23f   ; tras_gol = 0
	ld (0e39ah),a		;b241   ; tras gol
	ld a,(0e3c6h)		;b244   ; ultimo_en_chutar = equipo
	ld (0e446h),a		;b247   ; ultimo en chutar
	ld a,000h		;b24a   ; de_corner = 0
	ld (0e39ch),a		;b24c   ; de corner
	ret			;b24f
lee_sus_teclas:
	ld hl,(0e3c4h)		;b250   ; p1 = mandos
	ld (0e204h),hl		;b253   ; p1
	call v_lee_mandos		;b256
	ld a,(0e204h)		;b259   ; boton = p1
	ld (0e378h),a		;b25c   ; boton
	ld a,(0e206h)		;b25f   ; mando = p2
	ld (0e3eah),a		;b262   ; mando
	ret			;b265
ve_hacia:		; El mando que acerca a meta_y, p8. Primero por donde queda mas lejos
	ld a,000h		;b266   ; mando = 0
	ld (0e3eah),a		;b268   ; mando
	ld hl,(0e22eh)		;b26b   ; p2 = meta_y - y
	ld bc,(0e3feh)		;b26e   ; y
	xor a			;b272
	sbc hl,bc		;b273
	ld (0e206h),hl		;b275   ; p2
	call v_sin_signo		;b278   ; hL sin signo, en p1
	ld hl,(0e204h)		;b27b   ; p2 = p1
	ld (0e206h),hl		;b27e   ; p2
	ld hl,(0e212h)		;b281   ; p1 = p8 - x
	ld bc,(0e400h)		;b284   ; x
	xor a			;b288
	sbc hl,bc		;b289
	ld (0e204h),hl		;b28b   ; p1
	call v_sin_signo		;b28e   ; hL sin signo, en p1
	ld hl,(0e204h)		;b291   ; p1 = p1 + p1
	ld bc,(0e204h)		;b294   ; p1
	add hl,bc			;b298
	ld (0e204h),hl		;b299   ; p1
	ld a,(0e212h)		;b29c   ; si balon_x = p8...
	ld e,a			;b29f
	ld a,(0e3a8h)		;b2a0   ; balon x
	cp e			;b2a3
	jp nz,cerca_ya		;b2a4   ; si no, a cerca_ya
	ld a,(0e22eh)		;b2a7   ; si balon_y <> meta_y...
	ld e,a			;b2aa
	ld a,(0e3a6h)		;b2ab   ; balon y
	cp e			;b2ae
	jp z,cerca_ya		;b2af   ; si no, a cerca_ya
	jp primero_de_largo		;b2b2
cerca_ya:
	ld a,(0e216h)		;b2b5   ; si activo <> num...
	ld e,a			;b2b8
	ld a,(0e3d4h)		;b2b9   ; activo
	cp e			;b2bc
	jp z,si_lo_lleva_alguien		;b2bd   ; si no, a si_lo_lleva_alguien
	ld a,(0e216h)		;b2c0   ; si cercano <> num...
	ld e,a			;b2c3
	ld a,(0e422h)		;b2c4   ; cercano
	cp e			;b2c7
	jp z,si_lo_lleva_alguien		;b2c8   ; si no, a si_lo_lleva_alguien
	ld hl,(0e204h)		;b2cb   ; si 16 * velocidad >= p1 + p2...
	ld bc,(0e206h)		;b2ce   ; p2
	add hl,bc			;b2d2
	ex de,hl			;b2d3
	ld hl,00010h		;b2d4
	ld bc,(0e36ah)		;b2d7   ; velocidad
	call v_multiplica		;b2db   ; 16 * velocidad
	xor a			;b2de
	sbc hl,de		;b2df
	jp c,si_lo_lleva_alguien		;b2e1   ; si no, a si_lo_lleva_alguien
	ret			;b2e4
si_lo_lleva_alguien:
	ld hl,(0e38ah)		;b2e5   ; si dueno <> 0...
	ld a,h			;b2e8
	or l			;b2e9
	jp z,primero_de_largo		;b2ea   ; si no, a primero_de_largo
	ld a,(0e216h)		;b2ed   ; si activo <> num...
	ld e,a			;b2f0
	ld a,(0e3d4h)		;b2f1   ; activo
	cp e			;b2f4
	jp z,primero_de_largo		;b2f5   ; si no, a primero_de_largo
	ld hl,(0e204h)		;b2f8   ; si 16 * velocidad >= p1 + p2...
	ld bc,(0e206h)		;b2fb   ; p2
	add hl,bc			;b2ff
	ex de,hl			;b300
	ld hl,00010h		;b301
	ld bc,(0e36ah)		;b304   ; velocidad
	call v_multiplica		;b308   ; 16 * velocidad
	xor a			;b30b
	sbc hl,de		;b30c
	jp c,primero_de_largo		;b30e   ; si no, a primero_de_largo
	ret			;b311
primero_de_largo:
	ld hl,(0e204h)		;b312   ; si p2 >= p1 - p2...
	ld bc,(0e206h)		;b315   ; p2
	xor a			;b319
	sbc hl,bc		;b31a   ; p1 - p2
	ex de,hl			;b31c
	ld hl,(0e206h)		;b31d   ; p2
	xor a			;b320
	sbc hl,de		;b321
	jp c,o_de_lado		;b323   ; si no, a o_de_lado
	jp pone_el_mando		;b326
o_de_lado:
	ld a,(0e3b0h)		;b329   ; si parada = 0...
	or a			;b32c
	jp nz,lo_mismo_al_reves		;b32d   ; si no, a lo_mismo_al_reves
	ld a,(0e448h)		;b330   ; si sin_uso_E448 = 0...
	or a			;b333
	jp nz,lo_mismo_al_reves		;b334   ; si no, a lo_mismo_al_reves
	ld hl,(0e204h)		;b337   ; si p1 >= p1 - p2...
	ld bc,(0e206h)		;b33a   ; p2
	xor a			;b33e
	sbc hl,bc		;b33f   ; p1 - p2
	ex de,hl			;b341
	ld hl,(0e204h)		;b342   ; p1
	xor a			;b345
	sbc hl,de		;b346
	jp c,lo_mismo_al_reves		;b348   ; si no, a lo_mismo_al_reves
	ld hl,(0e3feh)		;b34b   ; meta_y = y
	ld (0e22eh),hl		;b34e   ; meta y
	jp pone_el_mando		;b351
lo_mismo_al_reves:
	ld a,(0e44ah)		;b354   ; si primero_de_lado = 0...
	or a			;b357
	jp nz,pone_el_mando		;b358   ; si no, a pone_el_mando
	ld hl,(0e206h)		;b35b   ; si p1 < p2 - p1...
	ld bc,(0e204h)		;b35e   ; p1
	xor a			;b362
	sbc hl,bc		;b363   ; p2 - p1
	ex de,hl			;b365
	ld hl,(0e204h)		;b366   ; p1
	xor a			;b369
	sbc hl,de		;b36a
	jp nc,pone_el_mando		;b36c   ; si no, a pone_el_mando
	ld hl,(0e400h)		;b36f   ; p8 = x
	ld (0e212h),hl		;b372   ; p8
pone_el_mando:
	ld a,000h		;b375   ; primero_de_lado = 0
	ld (0e44ah),a		;b377   ; primero de lado
	ld a,000h		;b37a   ; sin_uso_E448 = 0
	ld (0e448h),a		;b37c   ; sin uso E448
	ld hl,(0e36ah)		;b37f   ; alcance = velocidad + velocidad
	ld bc,(0e36ah)		;b382   ; velocidad
	add hl,bc			;b386
	ld (0e424h),hl		;b387   ; alcance
	ld hl,(0e3feh)		;b38a   ; si meta_y - alcance - alcance < y...
	ex de,hl			;b38d
	ld hl,(0e22eh)		;b38e   ; meta y
	ld bc,(0e424h)		;b391   ; alcance
	xor a			;b395
	sbc hl,bc		;b396   ; meta_y - alcance
	ld bc,(0e424h)		;b398   ; alcance
	xor a			;b39c
	sbc hl,bc		;b39d   ; meta_y - alcance - alcance
	xor a			;b39f
	sbc hl,de		;b3a0
	jp nc,y_abajo		;b3a2   ; si no, a y_abajo
	ld a,(0e3eah)		;b3a5   ; mando = mando | 8
	ld c,008h		;b3a8
	or c			;b3aa
	ld (0e3eah),a		;b3ab   ; mando
y_abajo:
	ld hl,(0e3feh)		;b3ae   ; si meta_y + alcance + alcance >= y...
	ex de,hl			;b3b1
	ld hl,(0e22eh)		;b3b2   ; meta y
	ld bc,(0e424h)		;b3b5   ; alcance
	add hl,bc			;b3b9   ; meta_y + alcance
	ld bc,(0e424h)		;b3ba   ; alcance
	add hl,bc			;b3be   ; meta_y + alcance + alcance
	xor a			;b3bf
	sbc hl,de		;b3c0
	jp c,a_su_izquierda		;b3c2   ; si no, a a_su_izquierda
	ld a,(0e3eah)		;b3c5   ; mando = mando | 4
	ld c,004h		;b3c8
	or c			;b3ca
	ld (0e3eah),a		;b3cb   ; mando
a_su_izquierda:
	ld hl,(0e400h)		;b3ce   ; si p8 - alcance < x...
	ex de,hl			;b3d1
	ld hl,(0e212h)		;b3d2   ; p8
	ld bc,(0e424h)		;b3d5   ; alcance
	xor a			;b3d9
	sbc hl,bc		;b3da   ; p8 - alcance
	xor a			;b3dc
	sbc hl,de		;b3dd
	jp nc,y_a_su_derecha		;b3df   ; si no, a y_a_su_derecha
	ld a,(0e3eah)		;b3e2   ; mando = mando | 2
	ld c,002h		;b3e5
	or c			;b3e7
	ld (0e3eah),a		;b3e8   ; mando
y_a_su_derecha:
	ld hl,(0e400h)		;b3eb   ; si p8 + alcance >= x...
	ex de,hl			;b3ee
	ld hl,(0e212h)		;b3ef   ; p8
	ld bc,(0e424h)		;b3f2   ; alcance
	add hl,bc			;b3f6   ; p8 + alcance
	xor a			;b3f7
	sbc hl,de		;b3f8
	jp c,fin_ve_hacia		;b3fa   ; si no, a fin_ve_hacia
	ld a,(0e3eah)		;b3fd   ; mando = mando | 1
	ld c,001h		;b400
	or c			;b402
	ld (0e3eah),a		;b403   ; mando
fin_ve_hacia:
	ret			;b406
velocidad_del_mando:
	ld hl,00000h		;b407   ; vel_y = 0
	ld (0e3fah),hl		;b40a   ; vel y
	ld hl,00000h		;b40d   ; vel_x = 0
	ld (0e3fch),hl		;b410   ; vel x
	ld a,(0e3eah)		;b413   ; si mando & 8 <> 0...
	ld c,008h		;b416   ; 8: arriba
	and c			;b418
	or a			;b419
	jp z,baja		;b41a   ; si no, a baja
	ld hl,00000h		;b41d   ; vel_y = 0 - paso_y
	ld bc,(0e3f6h)		;b420   ; paso y
	xor a			;b424
	sbc hl,bc		;b425
	ld (0e3fah),hl		;b427   ; vel y
baja:
	ld a,(0e3eah)		;b42a   ; si mando & 4 <> 0...
	ld c,004h		;b42d   ; 4: abajo
	and c			;b42f
	or a			;b430
	jp z,izquierda_o		;b431   ; si no, a izquierda_o
	ld hl,(0e3fah)		;b434   ; vel_y = vel_y + paso_y
	ld bc,(0e3f6h)		;b437   ; paso y
	add hl,bc			;b43b
	ld (0e3fah),hl		;b43c   ; vel y
izquierda_o:
	ld a,(0e3eah)		;b43f   ; si mando & 2 <> 0...
	ld c,002h		;b442   ; 2: izquierda
	and c			;b444   ; mando & 2
	or a			;b445
	jp z,derecha_y		;b446   ; si no, a derecha_y
	ld a,000h		;b449   ; vel_x = 0 - paso_x
	ld hl,0e3f8h		;b44b   ; paso x
	ld c,(hl)			;b44e
	sub c			;b44f
	ld (0e3fch),a		;b450   ; vel x
derecha_y:
	ld a,(0e3eah)		;b453   ; si mando & 1 <> 0...
	ld c,001h		;b456   ; 1: derecha
	and c			;b458   ; mando & 1
	or a			;b459
	jp z,fin_velocidad		;b45a   ; si no, a fin_velocidad
	ld a,(0e3fch)		;b45d   ; vel_x = vel_x + paso_x
	ld hl,0e3f8h		;b460   ; paso x
	ld c,(hl)			;b463
	add a,c			;b464
	ld (0e3fch),a		;b465   ; vel x
fin_velocidad:
	ret			;b468
mueve_camara:		; Sigue al balon, un cuarto de lo que le falta por cuadro. En la pausa la mueven los mandos de los dos
	ld a,(0e38ch)		;b469   ; si falta <> 0...
	or a			;b46c
	jp z,la_sigue_o_no		;b46d   ; si no, a la_sigue_o_no
	jp monta_el_fondo		;b470
la_sigue_o_no:
	ld hl,00000h		;b473   ; mando = 0
	ld (0e3eah),hl		;b476   ; mando
	ld a,(0e3b8h)		;b479   ; si pausa <> 0...
	or a			;b47c
	jp z,en_pausa		;b47d   ; si no, a en_pausa
	ld hl,0b83ah		;b480   ; mandos = 0xB83A
	ld (0e3c4h),hl		;b483   ; mandos
	call lee_sus_teclas		;b486
	ld a,(0e3eah)		;b489   ; mando_uno = mando
	ld (0e44ch),a		;b48c   ; mando uno
	ld hl,0b83fh		;b48f   ; mandos = 0xB83F
	ld (0e3c4h),hl		;b492   ; mandos
	call lee_sus_teclas		;b495
	ld a,(0e3eah)		;b498   ; mando = mando | mando_uno
	ld hl,0e44ch		;b49b   ; mando uno
	ld c,(hl)			;b49e
	or c			;b49f
	ld (0e3eah),a		;b4a0   ; mando
en_pausa:
	ld a,(0e3eah)		;b4a3   ; si mando <> 0...
	or a			;b4a6
	jp z,sigue_al_balon		;b4a7   ; si no, a sigue_al_balon
	ld a,008h		;b4aa   ; paso_x = 8
	ld (0e3f8h),a		;b4ac   ; paso x
	ld hl,00010h		;b4af   ; paso_y = 16
	ld (0e3f6h),hl		;b4b2   ; paso y
	call velocidad_del_mando		;b4b5
	jp tope_de_lado		;b4b8
sigue_al_balon:
	ld hl,(0e3a6h)		;b4bb   ; vel_y = balon_y - 62 - camara_y
	ld bc,0003eh		;b4be
	xor a			;b4c1
	sbc hl,bc		;b4c2   ; balon_y - 62
	ld bc,(0e3a2h)		;b4c4   ; camara y
	xor a			;b4c8
	sbc hl,bc		;b4c9
	ld (0e3fah),hl		;b4cb   ; vel y
	call v_mitad		;b4ce   ; hL / 2, con signo, en p1
	call v_mitad		;b4d1   ; hL / 2, con signo, en p1
	ld hl,(0e204h)		;b4d4   ; vel_y = p1
	ld (0e3fah),hl		;b4d7   ; vel y
	ld hl,(0e3a8h)		;b4da   ; vel_x = balon_x - 32 - camara_x
	ld bc,00020h		;b4dd
	xor a			;b4e0
	sbc hl,bc		;b4e1   ; balon_x - 32
	ld bc,(0e3a4h)		;b4e3   ; camara x
	xor a			;b4e7
	sbc hl,bc		;b4e8
	ld (0e3fch),hl		;b4ea   ; vel x
	call v_mitad		;b4ed   ; hL / 2, con signo, en p1
	call v_mitad		;b4f0   ; hL / 2, con signo, en p1
	ld a,(0e204h)		;b4f3   ; vel_x = p1
	ld (0e3fch),a		;b4f6   ; vel x
tope_de_lado:
	ld a,(0e3a4h)		;b4f9   ; camara_x = camara_x + vel_x
	ld hl,0e3fch		;b4fc   ; vel x
	ld c,(hl)			;b4ff
	add a,c			;b500
	ld (0e3a4h),a		;b501   ; camara x
	ld a,(0e3a4h)		;b504   ; si camara_x > 200...
	ld e,a			;b507
	ld a,0c8h		;b508
	cp e			;b50a
	jp nc,tope_derecho		;b50b   ; si no, a tope_derecho
	ld a,000h		;b50e   ; camara_x = 0
	ld (0e3a4h),a		;b510   ; camara x
tope_derecho:
	ld hl,(0e3a4h)		;b513   ; si camara_x > 113...
	ex de,hl			;b516
	ld hl,00071h		;b517
	xor a			;b51a
	sbc hl,de		;b51b
	jp nc,y_de_largo		;b51d   ; si no, a y_de_largo
	ld hl,00071h		;b520   ; camara_x = 113
	ld (0e3a4h),hl		;b523   ; camara x
y_de_largo:
	ld hl,(0e3a2h)		;b526   ; camara_y = camara_y + vel_y
	ld bc,(0e3fah)		;b529   ; vel y
	add hl,bc			;b52d
	ld (0e3a2h),hl		;b52e   ; camara y
	ld hl,(0e3a2h)		;b531   ; si camara_y es negativo...
	ex de,hl			;b534
	ld hl,08000h		;b535
	xor a			;b538
	sbc hl,de		;b539
	jp nc,tope_de_abajo		;b53b   ; si no, a tope_de_abajo
	ld hl,00000h		;b53e   ; camara_y = 0
	ld (0e3a2h),hl		;b541   ; camara y
tope_de_abajo:
	ld hl,(0e3a2h)		;b544   ; si camara_y > 352...
	ex de,hl			;b547
	ld hl,00160h		;b548
	xor a			;b54b
	sbc hl,de		;b54c
	jp nc,compone_el_campo		;b54e   ; si no, a compone_el_campo
	ld hl,00160h		;b551   ; camara_y = 352
	ld (0e3a2h),hl		;b554   ; camara y
compone_el_campo:
	ld hl,(0e3a2h)		;b557   ; p1 = camara_y
	ld (0e204h),hl		;b55a   ; p1
	ld hl,(0e3a4h)		;b55d   ; p2 = camara_x
	ld (0e206h),hl		;b560   ; p2
monta_el_fondo:
	call v_monta_campo		;b563   ; p1 = la linea y p2 = la columna de la esquina que se ve
	ret			;b566
manda_la_maquina:		; Con el balon: adonde va, y cuando tira o pasa
	ld a,(0e38ah)		;b567   ; si equipo <> dueno...
	ld e,a			;b56a
	ld a,(0e3c6h)		;b56b   ; equipo
	cp e			;b56e
	jp z,con_el_balon		;b56f   ; si no, a con_el_balon
	ld hl,(0e3a6h)		;b572   ; sin el, a por el
	ld (0e22eh),hl		;b575   ; meta y
	ld a,(0e3a8h)		;b578   ; p8 = balon_x
	ld (0e212h),a		;b57b   ; p8
	jp ve_hacia		;b57e
con_el_balon:
	ld a,(0e35ah)		;b581   ; si saca <> 0...
	or a			;b584
	jp z,espera_un_cuadro		;b585   ; si no, a espera_un_cuadro
	jp pasa_el_balon		;b588
espera_un_cuadro:
	ld a,(0e408h)		;b58b   ; si cuadro <> 0...
	ld e,a			;b58e
	ld a,000h		;b58f
	cp e			;b591
	jp z,va_a_la_banda		;b592   ; si no, a va_a_la_banda
	ret			;b595
va_a_la_banda:		; Primero corre por su lado; desde los 242 de la porteria, hacia el centro
	ld hl,000f2h		;b596   ; meta_y = 242
	ld (0e22eh),hl		;b599   ; meta y
	ld hl,0001eh		;b59c   ; p8 = 30
	ld (0e212h),hl		;b59f   ; p8
	ld a,(0e400h)		;b5a2   ; si x > 88...
	ld e,a			;b5a5
	ld a,058h		;b5a6
	cp e			;b5a8
	jp nc,lo_que_falta		;b5a9   ; si no, a lo_que_falta
	ld a,092h		;b5ac   ; p8 = 146
	ld (0e212h),a		;b5ae   ; p8
lo_que_falta:
	ld hl,(0e3cch)		;b5b1   ; p1 = gol_y - y
	ld bc,(0e3feh)		;b5b4   ; y
	xor a			;b5b8
	sbc hl,bc		;b5b9
	ld (0e204h),hl		;b5bb   ; p1
	call v_sin_signo		;b5be   ; hL sin signo, en p1
	ld hl,(0e204h)		;b5c1   ; p1 = p1 - 5
	ld bc,00005h		;b5c4
	xor a			;b5c7
	sbc hl,bc		;b5c8
	ld (0e204h),hl		;b5ca   ; p1
	ld hl,(0e204h)		;b5cd   ; si p1 <= 242...
	ex de,hl			;b5d0
	ld hl,000f2h		;b5d1
	xor a			;b5d4
	sbc hl,de		;b5d5
	jp c,ya_cerca		;b5d7   ; si no, a ya_cerca
	ld hl,(0e3cch)		;b5da   ; meta_y = gol_y
	ld (0e22eh),hl		;b5dd   ; meta y
ya_cerca:
	ld hl,(0e204h)		;b5e0   ; si p1 <= 120...
	ex de,hl			;b5e3
	ld hl,00078h		;b5e4
	xor a			;b5e7
	sbc hl,de		;b5e8
	jp c,esta_para_tirar		;b5ea   ; si no, a esta_para_tirar
	ld hl,00058h		;b5ed   ; p8 = 88
	ld (0e212h),hl		;b5f0   ; p8
	ld hl,0003ch		;b5f3   ; meta_y = 60
	ld (0e22eh),hl		;b5f6   ; meta y
	ld a,(0e3c6h)		;b5f9   ; si equipo = 2...
	ld e,a			;b5fc
	ld a,002h		;b5fd   ; 2: el que ataca hacia abajo
	cp e			;b5ff
	jp nz,esta_para_tirar		;b600   ; si no, a esta_para_tirar
	ld hl,001a4h		;b603   ; meta_y = 420
	ld (0e22eh),hl		;b606   ; meta y
esta_para_tirar:		; Entre 38 y 72 de la porteria y centrado
	ld hl,(0e204h)		;b609   ; si p1 - 38 <= 34...
	ld bc,00026h		;b60c
	xor a			;b60f
	sbc hl,bc		;b610   ; p1 - 38
	ex de,hl			;b612
	ld hl,00022h		;b613
	xor a			;b616
	sbc hl,de		;b617
	jp c,muy_cerca		;b619   ; si no, a muy_cerca
	ld hl,(0e400h)		;b61c   ; si x - 73 <= 30...
	ld bc,00049h		;b61f
	xor a			;b622
	sbc hl,bc		;b623   ; x - 73
	ex de,hl			;b625
	ld hl,0001eh		;b626
	xor a			;b629
	sbc hl,de		;b62a
	jp c,muy_cerca		;b62c   ; si no, a muy_cerca
	jp tira_a_puerta		;b62f
muy_cerca:
	ld hl,(0e204h)		;b632   ; si p1 <= 38...
	ex de,hl			;b635
	ld hl,00026h		;b636
	xor a			;b639
	sbc hl,de		;b63a
	jp c,pasa_a_veces		;b63c   ; si no, a pasa_a_veces
	ld a,001h		;b63f   ; primero_de_lado = 1
	ld (0e44ah),a		;b641   ; primero de lado
	ld hl,(0e400h)		;b644   ; si x - portero_rival_x + 10 <= 20...
	ld bc,(0e3d0h)		;b647   ; portero rival x
	xor a			;b64b
	sbc hl,bc		;b64c   ; x - portero_rival_x
	ld bc,0000ah		;b64e
	add hl,bc			;b651   ; x - portero_rival_x + 10
	ex de,hl			;b652
	ld hl,00014h		;b653
	xor a			;b656
	sbc hl,de		;b657
	jp c,pasa_a_veces		;b659   ; si no, a pasa_a_veces
	jp tira_a_puerta		;b65c
pasa_a_veces:		; La dificultad de cada 32
	call v_azar		;b65f   ; si nivel >= azar() & 31...
	ld bc,0001fh		;b662
	ld a,b			;b665
	and h			;b666
	ld h,a			;b667
	ld a,c			;b668
	and l			;b669   ; azar & 31
	ld l,a			;b66a
	ex de,hl			;b66b
	ld a,(0e35ch)		;b66c   ; nivel
	cp e			;b66f
	jp c,sigue_corriendo		;b670   ; si no, a sigue_corriendo
	jp pasa_el_balon		;b673
sigue_corriendo:
	jp ve_hacia		;b676
tira_a_puerta:
	ld a,(0e358h)		;b679   ; si maquinas & equipo <> 0...
	ld hl,0e3c6h		;b67c   ; equipo
	ld c,(hl)			;b67f
	and c			;b680   ; maquinas & equipo
	or a			;b681
	jp z,elige_lado		;b682   ; si no, a elige_lado
	ld a,(0e39eh)		;b685   ; en un corner
	or a			;b688
	jp z,elige_lado		;b689   ; si no, a elige_lado
	ld hl,0be05h		;b68c   ; p1 = [0xBE05 + 1]
	ld bc,00001h		;b68f
	add hl,bc			;b692   ; 0xBE05 + 1
	ld a,(hl)			;b693
	ld (0e204h),a		;b694   ; p1
	call v_mitad_8		;b697   ; a / 2, con signo, en p1
	ld a,(0e204h)		;b69a   ; mando = (p1 & 3) ^ 3
	ld c,003h		;b69d
	and c			;b69f   ; p1 & 3
	ld c,003h		;b6a0
	xor c			;b6a2
	ld (0e3eah),a		;b6a3   ; mando
	ret			;b6a6
elige_lado:		; El que deja libre el portero
	ld hl,(0e3cch)		;b6a7   ; meta_y = gol_y
	ld (0e22eh),hl		;b6aa   ; meta y
	ld a,04bh		;b6ad   ; p8 = 75
	ld (0e212h),a		;b6af   ; p8
	ld a,(0e3d0h)		;b6b2   ; si portero_rival_x <= 88...
	ld e,a			;b6b5
	ld a,058h		;b6b6
	cp e			;b6b8
	jp c,a_veces_se_equivoca		;b6b9   ; si no, a a_veces_se_equivoca
	ld a,064h		;b6bc   ; p8 = 100
	ld (0e212h),a		;b6be   ; p8
a_veces_se_equivoca:		; Contra un jugador: cuanta menos dificultad, mas tiros al lado malo
	ld a,(0e358h)		;b6c1   ; si maquinas <> 3...
	ld e,a			;b6c4
	ld a,003h		;b6c5
	cp e			;b6c7
	jp z,y_chuta		;b6c8   ; si no, a y_chuta
	call v_azar		;b6cb   ; si nivel < azar() & 7...
	ld bc,00007h		;b6ce
	ld a,b			;b6d1
	and h			;b6d2
	ld h,a			;b6d3
	ld a,c			;b6d4
	and l			;b6d5   ; azar & 7
	ld l,a			;b6d6
	ex de,hl			;b6d7
	ld a,(0e35ch)		;b6d8   ; nivel
	cp e			;b6db
	jp nc,y_chuta		;b6dc   ; si no, a y_chuta
	call v_azar		;b6df   ; si azar() & 1 = 0...
	ld bc,00001h		;b6e2
	ld a,b			;b6e5
	and h			;b6e6
	ld h,a			;b6e7
	ld a,c			;b6e8
	and l			;b6e9   ; azar & 1
	ld l,a			;b6ea
	ld a,h			;b6eb
	or l			;b6ec
	jp nz,y_chuta		;b6ed   ; si no, a y_chuta
	ld a,0afh		;b6f0   ; p8 = 175 - p8
	ld hl,0e212h		;b6f2   ; p8
	ld c,(hl)			;b6f5
	sub c			;b6f6
	ld (0e212h),a		;b6f7   ; p8
y_chuta:
	ld a,001h		;b6fa   ; primero_de_lado = 1
	ld (0e44ah),a		;b6fc   ; primero de lado
	call ve_hacia		;b6ff   ; el mando que acerca a meta_y, p8
	ld a,(0e3eah)		;b702   ; rumbo_balon = mando
	ld (0e3f4h),a		;b705   ; rumbo balon
	ld a,00eh		;b708   ; fuerza = 14
	ld (0e418h),a		;b70a   ; fuerza
	ret			;b70d
pasa_el_balon:		; A uno que este por delante, o al mas cercano
	ld a,(0e442h)		;b70e   ; si desmarcado <> 0...
	or a			;b711
	jp z,hacia_el		;b712   ; si no, a hacia_el
	ld a,(0e442h)		;b715   ; cercano = desmarcado
	ld (0e422h),a		;b718   ; cercano
hacia_el:
	ld hl,(0e422h)		;b71b   ; p4 = (cercano - 1) * 16 + fichas
	ld bc,00001h		;b71e
	xor a			;b721
	sbc hl,bc		;b722   ; cercano - 1
	ld bc,00010h		;b724
	call v_multiplica		;b727   ; (cercano - 1) * 16
	ld bc,(0e3c0h)		;b72a   ; fichas
	add hl,bc			;b72e
	ld (0e20ah),hl		;b72f   ; p4
	ld hl,(0e20ah)		;b732   ; meta_y = [p4]
	ld a,(hl)			;b735
	inc hl			;b736
	ld h,(hl)			;b737
	ld l,a			;b738
	ld (0e22eh),hl		;b739   ; meta y
	ld hl,(0e20ah)		;b73c   ; p8 = [p4 + 2].b
	ld bc,00002h		;b73f
	add hl,bc			;b742   ; p4 + 2
	ld l,(hl)			;b743
	ld h,000h		;b744
	ld (0e212h),hl		;b746   ; p8
	call ve_hacia		;b749   ; el mando que acerca a meta_y, p8
	ld a,(0e3eah)		;b74c   ; rumbo_balon = mando
	ld (0e3f4h),a		;b74f   ; rumbo balon
	ld a,008h		;b752   ; fuerza = 8
	ld (0e418h),a		;b754   ; fuerza
	ld hl,(0e44eh)		;b757   ; si sin_uso_E44E <= 100...
	ex de,hl			;b75a
	ld hl,00064h		;b75b
	xor a			;b75e
	sbc hl,de		;b75f
	jp c,si_es_el_portero		;b761   ; si no, a si_es_el_portero
	ld a,006h		;b764   ; fuerza = 6
	ld (0e418h),a		;b766   ; fuerza
si_es_el_portero:
	ld a,(0e3b4h)		;b769   ; si lo_tiene_portero <> 0...
	or a			;b76c
	jp z,fin_del_pase		;b76d   ; si no, a fin_del_pase
	ld a,(0e418h)		;b770   ; fuerza_portero = fuerza
	ld (0e43ah),a		;b773   ; fuerza portero
fin_del_pase:
	ret			;b776

; ----------------------------------------------------------------------
; DATOS relleno_2: Lo mismo, al final del segundo
;   0xb777..0xb798  (33 bytes)
DATA_relleno_2:
	defb 0c3h,0a1h,0b7h	; b777
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78a  ..............

; ======================================================================
; CODIGO 0xb798..0xb7a1  (9 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BIBLIOTECA Y LO ESCRITO A MANO =====
; Pantalla, teclado, numeros, textos, sonido y el dibujante del campo. El programa compilado entra siempre por esta tabla de saltos.
; ----------------------------------------------------------------------
v_borra_pieza:
	jp borra_pieza		;b798
v_pinta_puntos:
	jp pinta_puntos		;b79b
v_arranque_maquina:
	jp arranque_maquina		;b79e

; ----------------------------------------------------------------------
; DATOS v_desarrollo: Entrada de la tabla que no usa nadie: el arranque de
;   desarrollo de 0xC8F9
;   0xb7a1..0xb7a4  (3 bytes)
DATA_v_desarrollo:
	defb 0c3h,0f9h,0c8h	; b7a1

; ======================================================================
; CODIGO 0xb7a4..0xb7b0  (12 bytes)
; ======================================================================


v_borra_pantalla:
	jp borra_pantalla		;b7a4
v_enciende_pantalla:
	jp enciende_pantalla		;b7a7
v_apaga_pantalla:
	jp apaga_pantalla		;b7aa
v_borra_memoria:
	jp borra_memoria		;b7ad

; ----------------------------------------------------------------------
; DATOS v_sin_uso_1: Otra que no se usa: no hace nada
;   0xb7b0..0xb7b3  (3 bytes)
DATA_v_sin_uso_1:
	defb 0c3h,01dh,0cbh	; b7b0

; ======================================================================
; CODIGO 0xb7b3..0xb7b9  (6 bytes)
; ======================================================================


v_tecla_pulsada:
	jp tecla_pulsada		;b7b3
v_azar:
	jp azar		;b7b6

; ----------------------------------------------------------------------
; DATOS v_azar_entre: Otra que no se usa
;   0xb7b9..0xb7bc  (3 bytes)
DATA_v_azar_entre:
	defb 0c3h,0b2h,0c4h	; b7b9

; ======================================================================
; CODIGO 0xb7bc..0xb7bf  (3 bytes)
; ======================================================================


v_guarda_palabra:
	jp guarda_palabra		;b7bc

; ----------------------------------------------------------------------
; DATOS v_lee_numero: Otra que no se usa
;   0xb7bf..0xb7c2  (3 bytes)
DATA_v_lee_numero:
	defb 0c3h,0e7h,0c4h	; b7bf

; ======================================================================
; CODIGO 0xb7c2..0xb7d4  (18 bytes)
; ======================================================================


v_lee_texto:
	jp lee_texto		;b7c2
v_multiplica:
	jp multiplica		;b7c5
v_multiplica_8:
	jp multiplica_8		;b7c8
v_divide:
	jp divide		;b7cb
v_divide_8:
	jp divide_8		;b7ce
v_espera:
	jp espera		;b7d1

; ----------------------------------------------------------------------
; DATOS v_sin_uso_2: Otra que no se usa: no hace nada
;   0xb7d4..0xb7d7  (3 bytes)
DATA_v_sin_uso_2:
	defb 0c3h,01dh,0cbh	; b7d4

; ======================================================================
; CODIGO 0xb7d7..0xb7da  (3 bytes)
; ======================================================================


v_escribe_byte:
	jp escribe_byte		;b7d7

; ----------------------------------------------------------------------
; DATOS v_escribe_numero: Otra que no se usa
;   0xb7da..0xb7dd  (3 bytes)
DATA_v_escribe_numero:
	defb 0c3h,08ah,0c6h	; b7da

; ======================================================================
; CODIGO 0xb7dd..0xb7e0  (3 bytes)
; ======================================================================


v_escribe_texto:
	jp escribe_texto		;b7dd

; ----------------------------------------------------------------------
; DATOS v_escribe_letra: Otra que no se usa
;   0xb7e0..0xb7e3  (3 bytes)
DATA_v_escribe_letra:
	defb 0c3h,0d9h,0c6h	; b7e0

; ======================================================================
; CODIGO 0xb7e3..0xb7e6  (3 bytes)
; ======================================================================


v_baja_linea:
	jp baja_linea		;b7e3

; ----------------------------------------------------------------------
; DATOS v_tabula: Otra que no se usa
;   0xb7e6..0xb7e9  (3 bytes)
DATA_v_tabula:
	defb 0c3h,0d7h,0c6h	; b7e6

; ======================================================================
; CODIGO 0xb7e9..0xb7ec  (3 bytes)
; ======================================================================


v_prepara_sonido:
	jp prepara_sonido		;b7e9

; ----------------------------------------------------------------------
; DATOS v_sin_uso_3: Otra que no se usa: no hace nada
;   0xb7ec..0xb7ef  (3 bytes)
DATA_v_sin_uso_3:
	defb 0c3h,01dh,0cbh	; b7ec

; ======================================================================
; CODIGO 0xb7ef..0xb810  (33 bytes)
; ======================================================================


v_efecto:
	jp lanza_efecto		;b7ef
v_prepara_campo:
	jp prepara_campo		;b7f2
v_monta_campo:
	jp monta_campo		;b7f5
v_pinta_dibujo:
	jp pinta_dibujo		;b7f8
v_vuelca_campo:
	jp vuelca_campo		;b7fb
v_pinta_reloj:
	jp pinta_reloj		;b7fe
v_escribe_nombre:
	jp escribe_nombre		;b801
v_escribe_aviso:
	jp escribe_aviso		;b804
v_escribe_de_lista:
	jp escribe_de_lista		;b807
v_mitad_8:
	jp mitad_8		;b80a
v_mitad:
	jp mitad		;b80d

; ----------------------------------------------------------------------
; DATOS v_sin_signo_8: Otra que no se usa
;   0xb810..0xb813  (3 bytes)
DATA_v_sin_signo_8:
	defb 0c3h,0ech,0beh	; b810

; ======================================================================
; CODIGO 0xb813..0xb81d  (10 bytes)
; ======================================================================


v_sin_signo:
	jp sin_signo		;b813
v_nada_1:		; Dos entradas que no hacen nada
	jp nada		;b816
v_nada_2:
	jp nada		;b819
nada:
	ret			;b81c

; ----------------------------------------------------------------------
; DATOS tecla_pulsada_ahora: El numero de la tecla que hay pulsada (255,
;   ninguna) y su letra
;   0xb81d..0xb81f  (2 bytes)
DATA_tecla_pulsada_ahora:
	defb 0ffh,0ffh	; b81d

; ----------------------------------------------------------------------
; DATOS colores_de_letra: Blanco sobre negro (0xF1)
;   0xb81f..0xb820  (1 bytes)
DATA_colores_de_letra:
	defb 0f1h	; b81f

; ----------------------------------------------------------------------
; DATOS fila_y_columna: Donde se escribe la proxima letra
;   0xb820..0xb822  (2 bytes)
DATA_fila_y_columna:
	defb 000h	; b820
	defb 000h	; b821

; ----------------------------------------------------------------------
; DATOS doble_altura: 1: letras de 16 lineas
;   0xb822..0xb823  (1 bytes)
DATA_doble_altura:
	defb 000h	; b822

; ----------------------------------------------------------------------
; DATOS como_se_escriben_numeros: 0 con espacios, 1 con ceros, 5 sin las
;   decenas si no las hay...
;   0xb823..0xb824  (1 bytes)
DATA_como_se_escriben_numeros:
	defb 000h	; b823

; ----------------------------------------------------------------------
; DATOS teclas_de_partido: De fabrica, H para la pausa y 9 para la velocidad
;   0xb824..0xb826  (2 bytes)
DATA_teclas_de_partido:
	defb 01dh,009h	; b824

; ----------------------------------------------------------------------
; DATOS controles: Accion, arriba, abajo, izquierda y derecha. Teclado 1:
;   espacio, Q, A, F y G. Teclado 2: cursor abajo, RETURN, SHIFT, cursor
;   arriba y cursor derecha. Y los dos joysticks, que se leen como dos filas
;   mas del teclado (la 9 y la 10)
;   0xb826..0xb83a  (20 bytes)
DATA_controles:
	defb 040h,026h,016h,01bh,01ch	; b826
	defb 046h,03fh,030h,045h,047h	; b82b
	defb 04ch,048h,049h,04ah,04bh	; b830
	defb 054h,050h,051h,052h,053h	; b835

; ----------------------------------------------------------------------
; DATOS controles_del_partido: Los del equipo 1 y los del 2, copiados de
;   arriba
;   0xb83a..0xb844  (10 bytes)
DATA_controles_del_partido:
	defb 000h,000h,000h,000h,000h	; b83a
	defb 000h,000h,000h,000h,000h	; b83f

; ----------------------------------------------------------------------
; DATOS mandos_buenos: A que mando equivale cada combinacion: las que llevan
;   arriba y abajo, o izquierda y derecha, a la vez se quedan en ninguno
;   0xb844..0xb854  (16 bytes)
DATA_mandos_buenos:
	defb 000h,001h,002h,000h,004h,005h,006h,004h,008h,009h,00ah,008h,000h,001h,002h,000h	; b844  ................

; ----------------------------------------------------------------------
; DATOS mando_contrario: El mando opuesto a cada uno
;   0xb854..0xb864  (16 bytes)
DATA_mando_contrario:
	defb 000h,002h,001h,000h,008h,00ah,009h,008h,004h,006h,005h,004h,000h,002h,001h,000h	; b854  ................

; ----------------------------------------------------------------------
; DATOS giros_de_correr: De cada mando, el dibujo que le toca (bit 7: del
;   reves; 255, el de antes)
;   0xb864..0xb874  (16 bytes)
DATA_giros_de_correr:
	defb 0ffh,018h,000h,0ffh,08ch,092h,086h,08ch,00ch,012h,006h,00ch,0ffh,018h,000h,0ffh	; b864  ................

; ----------------------------------------------------------------------
; DATOS giros_de_chutar: Lo mismo para chutar y para entrar al suelo
;   0xb874..0xb884  (16 bytes)
DATA_giros_de_chutar:
	defb 000h,008h,000h,000h,084h,086h,082h,084h,004h,006h,002h,004h,000h,008h,000h,000h	; b874  ................

; ----------------------------------------------------------------------
; DATOS giros_de_banda: Lo mismo para sacar de banda
;   0xb884..0xb88f  (11 bytes)
DATA_giros_de_banda:
	defb 000h,00ch,004h,000h,000h,088h,080h,000h,000h,008h,000h	; b884  ...........

; ----------------------------------------------------------------------
; DATOS giros_de_caido: Lo mismo para el que esta en el suelo
;   0xb88f..0xb89f  (16 bytes)
DATA_giros_de_caido:
	defb 000h,000h,004h,000h,080h,080h,084h,080h,000h,000h,004h,000h,000h,000h,004h,000h	; b88f  ................

; ----------------------------------------------------------------------
; DATOS pasos: Cuatro pasos de la carrera y cuatro del salto: lo que se suma
;   al dibujo
;   0xb89f..0xb8a7  (8 bytes)
DATA_pasos:
	defb 000h,002h,004h,002h	; b89f
	defb 004h,006h,002h,000h	; b8a3

; ----------------------------------------------------------------------
; DATOS vuelos: Los cuatro vuelos del balon, segun la fuerza
;   0xb8a7..0xb8af  (8 bytes)
DATA_vuelos:
	defw 0b8d8h,0b8b7h,0b8c0h,0b8cbh	; b8a7  -> DATA_vuelo_corto DATA_vuelo_raso DATA_vuelo_medio DATA_vuelo_alto

; ----------------------------------------------------------------------
; DATOS velocidades_chut: De cada fuerza, a cuantas lineas y pasos cae: 38 y
;   18, 98 y 48, 130 y 64, 214 y 106
;   0xb8af..0xb8b7  (8 bytes)
DATA_velocidades_chut:
	defb 026h,012h	; b8af
	defb 062h,030h	; b8b1
	defb 082h,040h	; b8b3
	defb 0d6h,06ah	; b8b5

; ----------------------------------------------------------------------
; DATOS vuelo_raso: Las alturas del balon, cuadro a cuadro, hasta un cero
;   0xb8b7..0xb8c0  (9 bytes)
DATA_vuelo_raso:
	defb 004h,006h,008h,00ah,008h,006h,004h,002h,000h	; b8b7  .........

; ----------------------------------------------------------------------
; DATOS vuelo_medio
;   0xb8c0..0xb8cb  (11 bytes)
DATA_vuelo_medio:
	defb 004h,006h,008h,00ah,00ch,00ah,008h,006h,004h,002h,000h	; b8c0  ...........

; ----------------------------------------------------------------------
; DATOS vuelo_alto
;   0xb8cb..0xb8d8  (13 bytes)
DATA_vuelo_alto:
	defb 004h,006h,008h,00ah,00ch,00eh,010h,00eh,00ch,00ah,008h,006h,004h	; b8cb  .............

; ----------------------------------------------------------------------
; DATOS vuelo_corto: El de menos fuerza
;   0xb8d8..0xb8e7  (15 bytes)
DATA_vuelo_corto:
	defb 002h,004h,006h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8d8  ...............

; ----------------------------------------------------------------------
; DATOS sitio_del_balon: Donde va el balon respecto al que lo lleva: lado y
;   largo, mas 16. Una fila por cuadro de la carrera, y la ultima para cuando
;   entra al suelo
;   0xb8e7..0xb94b  (100 bytes)
DATA_sitio_del_balon:
	defb 013h,011h,00dh,011h,000h,000h,010h,017h,012h,015h,00dh,015h,000h,000h,010h,00bh,012h,00dh,00eh,00dh	; b8e7  ....................
	defb 014h,011h,00ch,011h,000h,000h,010h,019h,012h,016h,00dh,016h,000h,000h,010h,009h,012h,00ch,00eh,00ch	; b8fb  ....................
	defb 015h,011h,00bh,011h,000h,000h,010h,01bh,013h,017h,00ch,017h,000h,000h,010h,007h,013h,00bh,00dh,00bh	; b90f  ....................
	defb 016h,011h,00ah,011h,000h,000h,010h,01dh,013h,018h,00ch,018h,000h,000h,010h,005h,013h,00ah,00dh,00ah	; b923  ....................
	defb 019h,013h,00bh,013h,000h,000h,012h,020h,015h,01eh,00eh,01eh,000h,000h,012h,00bh,016h,00dh,00eh,00dh	; b937  ....... ............

; ----------------------------------------------------------------------
; DATOS banderas_en_fila: En que orden las recorre el cursor: pais, columna y
;   linea
;   0xb94b..0xb963  (24 bytes)
DATA_banderas_en_fila:
	defb 000h,00eh,048h	; b94b
	defb 001h,016h,048h	; b94e
	defb 002h,01eh,048h	; b951
	defb 003h,026h,048h	; b954
	defb 007h,026h,060h	; b957
	defb 006h,01eh,060h	; b95a
	defb 005h,016h,060h	; b95d
	defb 004h,00eh,060h	; b960

; ----------------------------------------------------------------------
; DATOS pais_de_jugador: El pais de cada uno de los ocho jugadores del
;   campeonato
;   0xb963..0xb96b  (8 bytes)
DATA_pais_de_jugador:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b963  ........

; ----------------------------------------------------------------------
; DATOS control_de_jugador: Y su control
;   0xb96b..0xb973  (8 bytes)
DATA_control_de_jugador:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b96b  ........

; ----------------------------------------------------------------------
; DATOS jugador_de_pais: Quien lleva cada pais; 0, el ordenador
;   0xb973..0xb97b  (8 bytes)
DATA_jugador_de_pais:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b973  ........

; ----------------------------------------------------------------------
; DATOS puntos: Los de los ocho equipos
;   0xb97b..0xb983  (8 bytes)
DATA_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b97b  ........

; ----------------------------------------------------------------------
; DATOS diferencia_goles: Empieza en 100
;   0xb983..0xb98b  (8 bytes)
DATA_diferencia_goles:
	defb 064h,064h,064h,064h,064h,064h,064h,064h	; b983  dddddddd

; ----------------------------------------------------------------------
; DATOS clasificados: Los equipos de los dos grupos, ordenados
;   0xb98b..0xb993  (8 bytes)
DATA_clasificados:
	defb 000h,001h,002h,003h	; b98b
	defb 004h,005h,006h,007h	; b98f

; ----------------------------------------------------------------------
; DATOS calendario: Los cuatro partidos de cada una de las tres jornadas
;   0xb993..0xb9ab  (24 bytes)
DATA_calendario:
	defb 000h,001h,002h,003h,004h,005h,006h,007h	; b993  ........
	defb 002h,000h,003h,001h,006h,004h,007h,005h	; b99b  ........
	defb 000h,003h,001h,002h,004h,007h,005h,006h	; b9a3  ........

; ----------------------------------------------------------------------
; DATOS goles_jornada: Los resultados de los cuatro partidos
;   0xb9ab..0xb9b3  (8 bytes)
DATA_goles_jornada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9ab  ........

; ----------------------------------------------------------------------
; DATOS hueco_bandera_resultados: De cada bandera, en que byte de la lista de
;   piezas (0x480B + 400) va
;   0xb9b3..0xb9bb  (8 bytes)
DATA_hueco_bandera_resultados:
	defb 039h,03dh,041h,045h,049h,04dh,051h,055h	; b9b3  9=AEIMQU

; ----------------------------------------------------------------------
; DATOS sitio_resultados: Fila y columna de cada resultado
;   0xb9bb..0xb9c3  (8 bytes)
DATA_sitio_resultados:
	defb 00eh,007h	; b9bb
	defb 013h,007h	; b9bd
	defb 00eh,014h	; b9bf
	defb 013h,014h	; b9c1

; ----------------------------------------------------------------------
; DATOS hueco_bandera_clasificacion: Lo mismo en la lista de la clasificacion
;   (0x480B + 600)
;   0xb9c3..0xb9cb  (8 bytes)
DATA_hueco_bandera_clasificacion:
	defb 052h,056h,05ah,05eh,062h,066h,06ah,06eh	; b9c3  RVZ^bfjn

; ----------------------------------------------------------------------
; DATOS sitio_clasificacion: Fila y columna de los puntos
;   0xb9cb..0xb9d3  (8 bytes)
DATA_sitio_clasificacion:
	defb 00ah,00dh	; b9cb
	defb 00dh,00dh	; b9cd
	defb 010h,00dh	; b9cf
	defb 013h,00dh	; b9d1

; ----------------------------------------------------------------------
; DATOS hueco_bandera_finales: Y en la de las finales (0x480B + 900)
;   0xb9d3..0xb9db  (8 bytes)
DATA_hueco_bandera_finales:
	defb 027h,02bh,02fh,033h,037h,03bh,03fh,043h	; b9d3  '+/37;?C

; ----------------------------------------------------------------------
; DATOS camisetas_paises: De los ocho paises, camiseta y color de la barra; y
;   luego, los que se pone si el rival lleva los mismos
;   0xb9db..0xb9fb  (32 bytes)
DATA_camisetas_paises:
	defb 000h,001h,000h,001h,000h,001h,000h,001h	; b9db  ........
	defb 000h,001h,000h,001h,000h,001h,000h,001h	; b9e3  ........
	defb 001h,000h,001h,000h,001h,000h,001h,000h	; b9eb  ........
	defb 001h,000h,001h,000h,001h,000h,001h,000h	; b9f3  ........

; ----------------------------------------------------------------------
; DATOS nombres_jugadores: Seis nombres por pais, de 13 letras: cinco
;   jugadores y el portero
;   0xb9fb..0xbc6b  (624 bytes)
DATA_nombres_jugadores:
	defb 020h,020h,020h,056h,049h,041h,04ch,04ch,049h,020h,020h,020h,020h	; b9fb     VIALLI    
	defb 020h,020h,020h,04dh,041h,04ch,044h,049h,04eh,049h,020h,020h,020h	; ba08     MALDINI   
	defb 020h,020h,041h,04ch,054h,04fh,042h,045h,04ch,04ch,049h,020h,020h	; ba15    ALTOBELLI  
	defb 020h,020h,044h,045h,020h,04eh,041h,050h,04fh,04ch,049h,020h,020h	; ba22    DE NAPOLI  
	defb 020h,020h,047h,049h,041h,04eh,04eh,049h,04eh,049h,020h,020h,020h	; ba2f    GIANNINI   
	defb 020h,020h,020h,020h,05ah,045h,04eh,047h,041h,020h,020h,020h,020h	; ba3c      ZENGA    
	defb 020h,020h,020h,045h,04ch,04bh,04ah,041h,045h,052h,020h,020h,020h	; ba49     ELKJAER   
	defb 020h,020h,020h,04ch,041h,055h,044h,052h,055h,050h,020h,020h,020h	; ba56     LAUDRUP   
	defb 020h,020h,020h,020h,04fh,04ch,053h,045h,04eh,020h,020h,020h,020h	; ba63      OLSEN    
	defb 020h,020h,020h,050h,04fh,056h,04ch,053h,045h,04eh,020h,020h,020h	; ba70     POVLSEN   
	defb 020h,020h,020h,020h,04ch,045h,052h,042h,059h,020h,020h,020h,020h	; ba7d      LERBY    
	defb 020h,020h,052h,041h,053h,04dh,055h,053h,053h,045h,04eh,020h,020h	; ba8a    RASMUSSEN  
	defb 020h,020h,020h,04dh,041h,054h,048h,041h,055h,053h,020h,020h,020h	; ba97     MATHAUS   
	defb 020h,020h,042h,045h,052h,054h,048h,04fh,04ch,044h,020h,020h,020h	; baa4    BERTHOLD   
	defb 020h,020h,020h,04bh,04ch,049h,04eh,053h,04dh,041h,04eh,020h,020h	; bab1     KLINSMAN  
	defb 020h,020h,020h,020h,052h,04fh,04ch,046h,046h,020h,020h,020h,020h	; babe      ROLFF    
	defb 020h,04ch,049h,054h,054h,042h,041h,052h,053h,04bh,049h,020h,020h	; bacb   LITTBARSKI  
	defb 020h,020h,020h,020h,049h,04dh,04dh,045h,04ch,020h,020h,020h,020h	; bad8      IMMEL    
	defb 020h,020h,020h,020h,04dh,049h,043h,048h,045h,04ch,020h,020h,020h	; bae5      MICHEL   
	defb 020h,020h,020h,047h,04fh,052h,044h,049h,04ch,04ch,04fh,020h,020h	; baf2     GORDILLO  
	defb 020h,020h,020h,020h,042h,041h,04bh,045h,052h,04fh,020h,020h,020h	; baff      BAKERO   
	defb 020h,020h,020h,043h,041h,04dh,041h,043h,048h,04fh,020h,020h,020h	; bb0c     CAMACHO   
	defb 020h,020h,020h,053h,041h,04eh,043h,048h,049h,053h,020h,020h,020h	; bb19     SANCHIS   
	defb 020h,020h,020h,020h,020h,05ah,055h,042h,049h,020h,020h,020h,020h	; bb26       ZUBI    
	defb 020h,020h,020h,042h,045h,04ch,041h,04eh,04fh,056h,020h,020h,020h	; bb33     BELANOV   
	defb 020h,020h,020h,050h,052h,04fh,054h,041h,053h,053h,04fh,056h,020h	; bb40     PROTASSOV 
	defb 020h,020h,020h,020h,020h,052h,041h,054h,05ah,020h,020h,020h,020h	; bb4d       RATZ    
	defb 020h,020h,044h,045h,04dh,04ah,041h,04eh,045h,04eh,04bh,04fh,020h	; bb5a    DEMJANENKO 
	defb 020h,020h,020h,020h,05ah,041h,056h,041h,052h,04fh,056h,020h,020h	; bb67      ZAVAROV  
	defb 020h,020h,020h,020h,044h,041h,053h,041h,045h,056h,020h,020h,020h	; bb74      DASAEV   
	defb 020h,056h,041h,04eh,020h,042h,041h,053h,054h,045h,04eh,020h,020h	; bb81   VAN BASTEN  
	defb 020h,020h,020h,047h,055h,04ch,04ch,049h,054h,020h,020h,020h,020h	; bb8e     GULLIT    
	defb 020h,020h,056h,041h,04eh,045h,04eh,042h,055h,052h,047h,020h,020h	; bb9b    VANENBURG  
	defb 020h,020h,020h,04bh,04fh,045h,04dh,041h,04eh,020h,020h,020h,020h	; bba8     KOEMAN    
	defb 020h,020h,052h,049h,04ah,04bh,041h,041h,052h,044h,020h,020h,020h	; bbb5    RIJKAARD   
	defb 056h,041h,04eh,020h,042h,052h,045h,055h,04bh,045h,04ch,045h,04eh	; bbc2  VAN BREUKELEN
	defb 020h,020h,020h,020h,04ch,049h,04eh,045h,04bh,045h,052h,020h,020h	; bbcf      LINEKER  
	defb 020h,020h,020h,020h,052h,04fh,042h,053h,04fh,04eh,020h,020h,020h	; bbdc      ROBSON   
	defb 020h,020h,020h,020h,053h,054h,045h,056h,045h,04eh,053h,020h,020h	; bbe9      STEVENS  
	defb 020h,020h,020h,020h,057h,041h,044h,044h,04ch,045h,020h,020h,020h	; bbf6      WADDLE   
	defb 020h,020h,020h,020h,048h,04fh,044h,044h,04ch,045h,020h,020h,020h	; bc03      HODDLE   
	defb 020h,020h,020h,020h,053h,048h,049h,04ch,054h,04fh,04eh,020h,020h	; bc10      SHILTON  
	defb 020h,020h,04dh,043h,020h,043h,041h,052h,054h,048h,059h,020h,020h	; bc1d    MC CARTHY  
	defb 020h,020h,020h,020h,04dh,04fh,052h,041h,04eh,020h,020h,020h,020h	; bc2a      MORAN    
	defb 020h,020h,020h,041h,04ch,044h,052h,049h,044h,047h,045h,020h,020h	; bc37     ALDRIDGE  
	defb 020h,020h,020h,020h,053h,048h,045h,045h,044h,059h,020h,020h,020h	; bc44      SHEEDY   
	defb 020h,020h,020h,020h,057h,048h,045h,04ch,041h,04eh,020h,020h,020h	; bc51      WHELAN   
	defb 020h,020h,020h,020h,042h,04fh,04eh,04eh,045h,052h,020h,020h,020h	; bc5e      BONNER   

; ----------------------------------------------------------------------
; DATOS paises: Los ocho paises, de 10 letras. El ; es la N con tilde
;   0xbc6b..0xbcbb  (80 bytes)
DATA_paises:
	defb 020h,020h,049h,054h,041h,04ch,049h,041h,020h,020h	; bc6b    ITALIA  
	defb 044h,049h,04eh,041h,04dh,041h,052h,043h,041h,020h	; bc75  DINAMARCA 
	defb 020h,041h,04ch,045h,04dh,041h,04eh,049h,041h,020h	; bc7f   ALEMANIA 
	defb 020h,020h,045h,053h,050h,041h,03bh,041h,020h,020h	; bc89    ESPA;A  
	defb 020h,020h,020h,055h,052h,053h,053h,020h,020h,020h	; bc93     URSS   
	defb 020h,048h,04fh,04ch,041h,04eh,044h,041h,020h,020h	; bc9d   HOLANDA  
	defb 049h,04eh,047h,04ch,041h,054h,045h,052h,052h,041h	; bca7  INGLATERRA
	defb 020h,049h,052h,04ch,041h,04eh,044h,041h,020h,020h	; bcb1   IRLANDA  

; ----------------------------------------------------------------------
; DATOS avisos: Los ocho avisos, de 13 letras
;   0xbcbb..0xbd23  (104 bytes)
DATA_avisos:
	defb 020h,054h,020h,049h,020h,045h,020h,04dh,020h,050h,020h,04fh,020h	; bcbb   T I E M P O 
	defb 020h,020h,046h,020h,055h,020h,045h,020h,052h,020h,041h,020h,020h	; bcc8    F U E R A  
	defb 020h,020h,047h,020h,04fh,020h,04fh,020h,04fh,020h,04ch,020h,020h	; bcd5    G O O O L  
	defb 020h,020h,046h,020h,041h,020h,04ch,020h,054h,020h,041h,020h,020h	; bce2    F A L T A  
	defb 050h,020h,045h,020h,04eh,020h,041h,020h,04ch,020h,054h,020h,059h	; bcef  P E N A L T Y
	defb 020h,043h,020h,04fh,020h,052h,020h,04eh,020h,045h,020h,052h,020h	; bcfc   C O R N E R 
	defb 020h,020h,020h,050h,052h,04fh,052h,052h,04fh,047h,041h,020h,020h	; bd09     PRORROGA  
	defb 020h,056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h,020h,020h	; bd16   VELOCIDAD   

; ----------------------------------------------------------------------
; DATOS nombres_teclas: Las siete cosas que se redefinen, de 10 letras
;   0xbd23..0xbd69  (70 bytes)
DATA_nombres_teclas:
	defb 020h,020h,041h,043h,043h,049h,04fh,04eh,020h,020h	; bd23    ACCION  
	defb 020h,020h,041h,052h,052h,049h,042h,041h,020h,020h	; bd2d    ARRIBA  
	defb 020h,020h,041h,042h,041h,04ah,04fh,020h,020h,020h	; bd37    ABAJO   
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h,020h	; bd41  IZQUIERDA 
	defb 020h,044h,045h,052h,045h,043h,048h,041h,020h,020h	; bd4b   DERECHA  
	defb 020h,020h,020h,050h,041h,055h,053h,041h,020h,020h	; bd55     PAUSA  
	defb 056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h	; bd5f  VELOCIDAD 

; ----------------------------------------------------------------------
; DATOS nombres_controles: Los cinco controles, de 11 letras
;   0xbd69..0xbda0  (55 bytes)
DATA_nombres_controles:
	defb 020h,04fh,052h,044h,045h,04eh,041h,044h,04fh,052h,020h	; bd69   ORDENADOR 
	defb 020h,054h,045h,043h,04ch,041h,044h,04fh,020h,031h,020h	; bd74   TECLADO 1 
	defb 020h,054h,045h,043h,04ch,041h,044h,04fh,020h,032h,020h	; bd7f   TECLADO 2 
	defb 020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,031h	; bd8a   JOYSTICK 1
	defb 020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,032h	; bd95   JOYSTICK 2

; ----------------------------------------------------------------------
; DATOS firma: "Pedro Sudon": no se escribe nunca, y los nombres de los
;   jugadores del campeonato van justo detras
;   0xbda0..0xbdab  (11 bytes)
DATA_firma:
	defb 050h,065h,064h,072h,06fh,020h,053h,075h,064h,06fh,06eh	; bda0  Pedro Sudon

; ----------------------------------------------------------------------
; DATOS nombres_escritos: El nombre del jugador 0, "-dinamic-", es el que
;   lleva el ordenador; los otros ocho los teclean los jugadores
;   0xbdab..0xbe05  (90 bytes)
DATA_nombres_escritos:
	defb 02dh,064h,069h,06eh,061h,06dh,069h,063h,02dh,020h	; bdab  -dinamic- 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdb5  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdbf  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdc9  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd3  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bddd  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde7  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdf1  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdfb  ..........

; ----------------------------------------------------------------------
; DATOS reloj_del_partido: Minutos, segundos y cuadros de un cincuentavo
;   0xbe05..0xbe08  (3 bytes)
DATA_reloj_del_partido:
	defb 000h,000h,000h	; be05

; ======================================================================
; CODIGO 0xbe08..0xbe53  (75 bytes)
; ======================================================================


anda_el_reloj:		; La interrupcion lo llama siempre; el partido lo para poniendo aqui un ret
	nop			;be08   ; nop, o ret con el reloj parado
	ld hl,0be07h		;be09   ; reloj cuadros
	inc (hl)			;be0c   ; un cuadro mas
	ret			;be0d
pinta_reloj:		; Los minutos y los segundos que quedan, en la fila 2, columna 25
	ld hl,(0be05h)		;be0e   ; minutos y segundos
	ld a,h			;be11   ; a cero?
	or l			;be12
	ret z			;be13
	ld hl,0be07h		;be14   ; los cuadros contados por la interrupcion
	ld a,(hl)			;be17
	sub 032h		;be18   ; cincuenta son un segundo
	ret c			;be1a   ; todavia no
	ld (hl),a			;be1b
	dec hl			;be1c   ; los segundos
	dec (hl)			;be1d
	jp p,L_BE26		;be1e   ; quedan
	ld a,03bh		;be21   ; 59
	ld (hl),a			;be23
	dec hl			;be24
	dec (hl)			;be25   ; y un minuto menos
L_BE26:
	ld hl,(0b820h)		;be26   ; la posicion de escribir se guarda para nada
	ld (0be4dh),hl		;be29   ; cambia la instruccion de 0xBE4C
	ld hl,01902h		;be2c   ; fila 2, columna 25
	ld (0b820h),hl		;be2f   ; posicion
	ld a,005h		;be32   ; con ceros delante
	ld (0b823h),a		;be34   ; modo cifras
	ld a,(0be05h)		;be37   ; los minutos
	call escribe_byte		;be3a
	ld a,03ah		;be3d   ; :
	call escribe_sin_mirar		;be3f
	ld a,(0be06h)		;be42   ; y los segundos
	call escribe_byte		;be45
	xor a			;be48
	ld (0b823h),a		;be49   ; modo cifras
	ld hl,00000h		;be4c   ; deja la posicion a cero
	ld (0b820h),hl		;be4f   ; posicion
	ret			;be52

; ----------------------------------------------------------------------
; DATOS nombre_puesto: El jugador y el pais que hay escritos abajo, para no
;   repetirlos
;   0xbe53..0xbe55  (2 bytes)
DATA_nombre_puesto:
	defb 000h,000h	; be53

; ======================================================================
; CODIGO 0xbe55..0xbeec  (151 bytes)
; ======================================================================


escribe_nombre:		; num = el jugador y p_equipo_a = el pais: el nombre del que lleva el balon, en la fila 20 y la columna 8
	ld a,(0e20eh)		;be55   ; con el juego parado no se toca
	or a			;be58
	ret nz			;be59   ; si p6 no es 0
	ld hl,(0e216h)		;be5a   ; el jugador
	ld a,l			;be5d
	ld hl,(0e222h)		;be5e   ; y el pais
	ld h,a			;be61
	ld de,(0be53h)		;be62   ; el que hay escrito
	ld (0be53h),hl		;be66   ; nombre puesto
	or a			;be69   ; es el mismo?
	sbc hl,de		;be6a
	ret nz			;be6c
	ld hl,00814h		;be6d   ; fila 20, columna 8
	ld (0b820h),hl		;be70   ; posicion
	ld hl,(0e222h)		;be73   ; p equipo a
	ld a,l			;be76
	ld b,00dh		;be77
	cp 0ffh		;be79   ; 255: nadie
	jr z,escribe_espacios		;be7b
	ld bc,0004eh		;be7d   ; seis nombres de 13 letras por pais
	call multiplica		;be80
	ex de,hl			;be83
	ld hl,(0e216h)		;be84   ; el jugador, desde 0
	dec hl			;be87
	ld bc,0000dh		;be88   ; 13 letras
	call multiplica		;be8b
	add hl,de			;be8e
	ld bc,0b9fbh		;be8f   ; la lista de nombres
	add hl,bc			;be92
	ld b,00dh		;be93   ; las letras
escribe_letras:		; B letras desde HL
	ld a,(hl)			;be95
	inc hl			;be96
	call escribe_sin_mirar		;be97
	djnz escribe_letras		;be9a
	ret			;be9c
escribe_espacios:
	ld a,020h		;be9d
L_BE9F:
	call escribe_sin_mirar		;be9f
	djnz L_BE9F		;bea2
	ret			;bea4
escribe_aviso:		; p1 = cual: TIEMPO, FUERA, GOOOL, FALTA, PENALTY, CORNER, PRORROGA o VELOCIDAD. Y su pitido
	ld hl,00814h		;bea5   ; en el sitio del nombre
	ld (0b820h),hl		;bea8   ; posicion
	ld hl,(0e204h)		;beab   ; p1
	ld h,000h		;beae
	ld bc,0000dh		;beb0   ; 13 letras cada uno
	call multiplica		;beb3
	ld bc,0bcbbh		;beb6   ; la lista de avisos
	add hl,bc			;beb9
	ld b,00dh		;beba
	call escribe_letras		;bebc   ; lo escribe
	ld a,000h		;bebf   ; y tres pitidos
	ld (0e204h),a		;bec1   ; p1
	ld hl,046dbh		;bec4   ; el silbato
	ld (0e206h),hl		;bec7   ; p2
	jp lanza_efecto		;beca
escribe_de_lista:		; p1 = cual, p2 = la lista, p3 = letras de cada uno
	ld hl,(0e204h)		;becd   ; p1
	ld h,000h		;bed0
	ld bc,(0e208h)		;bed2   ; cuantas letras
	call multiplica		;bed6
	ld bc,(0e206h)		;bed9   ; la lista
	add hl,bc			;bedd
	ld a,(0e208h)		;bede   ; sus letras
	ld b,a			;bee1
	jr escribe_letras		;bee2
mitad:		; HL / 2, con signo, en p1
	sra h		;bee4
	rr l		;bee6
	ld (0e204h),hl		;bee8   ; p1
	ret			;beeb

; ----------------------------------------------------------------------
; DATOS sin_signo_8: A sin signo, en p1. No la llama nadie
;   0xbeec..0xbef6  (10 bytes)
DATA_sin_signo_8:
	defb 0feh,080h,038h,002h,0edh,044h,032h,004h,0e2h,0c9h	; beec  ..8..D2...

; ======================================================================
; CODIGO 0xbef6..0xbf17  (33 bytes)
; ======================================================================


mitad_8:		; A / 2, con signo, en p1
	sra a		;bef6
	ld (0e204h),a		;bef8   ; p1
	ret			;befb
sin_signo:		; HL sin signo, en p1
	bit 7,h		;befc   ; positivo?
	jr z,L_BF07		;befe
	ld de,00000h		;bf00   ; 0 - HL
	ex de,hl			;bf03
	or a			;bf04
	sbc hl,de		;bf05
L_BF07:
	ld (0e204h),hl		;bf07   ; p1
	ret			;bf0a
sube_lo_del_final:		; Los 1.000 bytes de 0x8000-0x83E7: no se podian cargar alli porque estaba el BASIC
	ld hl,0d41ch		;bf0b   ; del final de mich2
	ld de,08000h		;bf0e   ; a su sitio
	ld bc,003e8h		;bf11   ; mil bytes
	ldir		;bf14
	ret			;bf16

; ----------------------------------------------------------------------
; DATOS filas_del_teclado: Las nueve filas del teclado y los dos mandos: un
;   bit a 0 es una tecla pulsada
;   0xbf17..0xbf22  (11 bytes)
DATA_filas_del_teclado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf17  ...........

; ----------------------------------------------------------------------
; DATOS cuenta_cuadros: Sube con cada interrupcion
;   0xbf22..0xbf25  (3 bytes)
DATA_cuenta_cuadros:
	defb 000h,000h,000h	; bf22

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Tambien sube con cada una
;   0xbf25..0xbf27  (2 bytes)
DATA_semilla_del_azar:
	defw 00000h	; bf25

; ----------------------------------------------------------------------
; DATOS se_ha_pasado: 0xFF si la multiplicacion no cabe
;   0xbf27..0xbf28  (1 bytes)
DATA_se_ha_pasado:
	defb 000h	; bf27

; ----------------------------------------------------------------------
; DATOS resto_division
;   0xbf28..0xbf2a  (2 bytes)
DATA_resto_division:
	defw 00000h	; bf28

; ----------------------------------------------------------------------
; DATOS sin_uso_bf2a: Aqui guardaria lee_numero lo tecleado
;   0xbf2a..0xbf64  (58 bytes)
DATA_sin_uso_bf2a:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h,0c7h,000h	; bf4a  ................
	defb 04fh,000h,0c7h,000h,04fh,020h,000h,000h,000h,000h	; bf5a  O...O ....

; ----------------------------------------------------------------------
; DATOS repeticion: Lo que gobierna la repeticion de teclas: esperas y cuentas
;   0xbf64..0xbf6b  (7 bytes)
DATA_repeticion:
	defb 0ffh,01eh,0ffh,002h,000h,000h,000h	; bf64

; ----------------------------------------------------------------------
; DATOS registros_vdp: Los ocho registros del VDP: SCREEN 2
;   0xbf6b..0xbf75  (10 bytes)
DATA_registros_vdp:
	defb 002h	; bf6b
	defb 0e2h,006h,0ffh,003h,036h,007h,001h,0bfh	; bf6c  ....6...
	defb 01bh	; bf74

; ----------------------------------------------------------------------
; DATOS letra_de_tecla: La letra de cada tecla
;   0xbf75..0xbfca  (85 bytes)
DATA_letra_de_tecla:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,02fh,020h,020h,03bh	; bf75  0123456789-=/  ;
	defb 02ch,03ah,02ch,02ch,03fh,02fh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; bf85  ,:,,?/ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; bf95  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h,034h,035h,000h,009h,00ah,010h,00bh,00dh	; bfa5  .....12345......
	defb 020h,014h,015h,016h,010h,002h,001h,009h,020h,020h,020h,020h,020h,020h,020h,020h	; bfb5   .......        
	defb 020h,020h,020h,020h,020h	; bfc5

; ----------------------------------------------------------------------
; DATOS ranuras: Las que se van probando al buscar la RAM
;   0xbfca..0xbfd0  (6 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h,000h,000h	; bfca

; ----------------------------------------------------------------------
; DATOS texto_ram: Insuficiente RAM!
;   0xbfd0..0xbfe3  (19 bytes)
DATA_texto_ram:
	defb 00dh,049h,06eh,073h,075h,066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h	; bfd0  .Insuficiente RA
	defb 04dh,021h,0ffh	; bfe0

; ======================================================================
; CODIGO 0xbfe3..0xc10e  (299 bytes)
; ======================================================================


borra_pieza:		; p1 = linea y columna, p5 lineas, p6 bytes de ancho: llena de ceros
	ld hl,(0e204h)		;bfe3   ; donde
	ld a,(0e20ch)		;bfe6   ; cuantas lineas
	ld c,a			;bfe9
	ld a,(0e20eh)		;bfea   ; p6
	and 07fh		;bfed   ; el bit 7 de p6 no cuenta
	ld b,a			;bfef
	srl h		;bff0   ; columna / 2...
	rlc h		;bff2   ; ...x 8
	rlc h		;bff4
	rlc h		;bff6
	ld a,l			;bff8   ; la linea dentro del caracter
	and 007h		;bff9
	or h			;bffb
	ld d,a			;bffc
	srl l		;bffd   ; linea / 8: la fila
	srl l		;bfff
	srl l		;c001
	ld a,l			;c003
	or 040h		;c004   ; bit 6: para escribir
	ld e,a			;c006
L_C007:
	push bc			;c007   ; una columna de ocho puntos
	ld h,d			;c008
	ld l,e			;c009
	ld a,h			;c00a   ; la direccion
	di			;c00b
	out (099h),a		;c00c   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;c00e
	out (099h),a		;c00f   ; y el alto, o el numero de registro
	ei			;c011
L_C012:
	ld a,000h		;c012   ; un cero
	out (098h),a		;c014   ; a la VRAM
	inc h			;c016   ; la linea de abajo
	ld a,h			;c017
	and 007h		;c018
	jr nz,L_C028		;c01a   ; sigue en el mismo caracter
	inc l			;c01c   ; una fila mas abajo
	ld a,h			;c01d
	sub 008h		;c01e   ; y vuelve a la primera linea
	ld h,a			;c020
	di			;c021
	out (099h),a		;c022   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;c024
	out (099h),a		;c025   ; y el alto, o el numero de registro
	ei			;c027
L_C028:
	dec c			;c028   ; las que quedan
	jr nz,L_C012		;c029
	ld a,d			;c02b
	add a,008h		;c02c   ; la columna de la derecha
	ld d,a			;c02e
	pop bc			;c02f
	djnz L_C007		;c030
	ret			;c032
pinta_puntos:		; p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
	ld hl,(0e204h)		;c033   ; donde
	srl h		;c036   ; la columna, en caracteres
	ld de,(0e206h)		;c038   ; de donde
	ld a,(0e20ch)		;c03c   ; las lineas
	ld c,a			;c03f
	ld a,(0e20eh)		;c040   ; los bytes de ancho
	and 07fh		;c043
	ld b,a			;c045
	push de			;c046
	ld a,b			;c047
	exx			;c048
	pop bc			;c049   ; BC = de donde
	ld d,000h		;c04a   ; E = lo que hay entre una linea y la siguiente
	ld e,a			;c04c
	exx			;c04d
	rlc h		;c04e   ; la columna x 8
	rlc h		;c050
	rlc h		;c052
	ld a,l			;c054
	and 007h		;c055   ; la linea dentro del caracter
	or h			;c057
	ld d,a			;c058
	srl l		;c059   ; linea / 8: la fila
	srl l		;c05b
	srl l		;c05d
	ld a,l			;c05f
	or 040h		;c060
	ld e,a			;c062   ; bit 6 puesto: escribir
L_C063:
	push bc			;c063   ; una columna de ocho puntos
	exx			;c064
	ld h,b			;c065
	ld l,c			;c066
	inc bc			;c067   ; la proxima columna empieza un byte mas alla
	exx			;c068
	ld h,d			;c069
	ld l,e			;c06a
	ld a,h			;c06b   ; la direccion
	di			;c06c
	out (099h),a		;c06d   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;c06f
	out (099h),a		;c070   ; y el alto, o el numero de registro
	ei			;c072
L_C073:
	exx			;c073
	ld a,(hl)			;c074   ; el dibujo
	out (098h),a		;c075   ; a la VRAM
	add hl,de			;c077   ; su linea siguiente
	exx			;c078
	inc h			;c079   ; la linea de abajo
	ld a,h			;c07a
	and 007h		;c07b
	jr nz,L_C08B		;c07d   ; sigue en el mismo caracter
	inc l			;c07f   ; una fila mas abajo
	ld a,h			;c080
	sub 008h		;c081
	ld h,a			;c083
	di			;c084
	out (099h),a		;c085   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;c087
	out (099h),a		;c088   ; y el alto, o el numero de registro
	ei			;c08a
L_C08B:
	dec c			;c08b   ; las que quedan
	jr nz,L_C073		;c08c
	ld a,d			;c08e
	add a,008h		;c08f   ; la columna de la derecha
	ld d,a			;c091
	pop bc			;c092
	djnz L_C063		;c093
	ld a,(0e20eh)		;c095   ; bit 7: lleva colores detras del dibujo?
	bit 7,a		;c098
	ret z			;c09a   ; no
	exx			;c09b
	or a			;c09c   ; HL queda en el ultimo byte: uno menos de lo avanzado
	sbc hl,de		;c09d
	inc hl			;c09f
	ld c,e			;c0a0
	ld a,(0e20ch)		;c0a1   ; lineas / 8: filas de colores
	srl a		;c0a4
	srl a		;c0a6
	srl a		;c0a8
	ld b,a			;c0aa
pinta_colores:		; Los atributos, uno por caracter, con el formato del Spectrum
	push hl			;c0ab
	push bc			;c0ac
	ld a,(0e205h)		;c0ad   ; la columna
	sla a		;c0b0   ; x 8
	sla a		;c0b2
	and 0f8h		;c0b4   ; sin las tres lineas bajas
	ld d,a			;c0b6
	and a			;c0b7
	ld a,(0e204h)		;c0b8   ; la linea
	srl a		;c0bb   ; la fila
	srl a		;c0bd
	srl a		;c0bf   ; entre ocho
	ld hl,00000h		;c0c1   ; x 256
	jr z,L_C0CD		;c0c4
L_C0C6:
	ld bc,00100h		;c0c6   ; 256 bytes por fila de caracteres
	add hl,bc			;c0c9
	dec a			;c0ca
	jr nz,L_C0C6		;c0cb
L_C0CD:
	ld c,d			;c0cd   ; mas la columna
	ld b,000h		;c0ce
	add hl,bc			;c0d0   ; la columna
	ld bc,02000h		;c0d1   ; la tabla de colores
	add hl,bc			;c0d4   ; en la tabla
	ex de,hl			;c0d5
	ld ix,0c10eh		;c0d6   ; de atributo a color
	pop bc			;c0da
	pop hl			;c0db
L_C0DC:
	ld a,c			;c0dc   ; las columnas
	push bc			;c0dd
	ld b,a			;c0de
	push de			;c0df
L_C0E0:
	push bc			;c0e0   ; un caracter
	ld a,(hl)			;c0e1   ; el atributo
	res 6,a		;c0e2   ; sin brillo
	ld (0c0e9h),a		;c0e4   ; al indice del ld de 0xC0E7
	ld a,(ix+000h)		;c0e7   ; el color del MSX
	ld bc,00008h		;c0ea   ; sus ocho lineas
	push hl			;c0ed
	push de			;c0ee
	ld h,d			;c0ef
	ld l,e			;c0f0
	call llena_vram		;c0f1   ; a la tabla de colores
	pop de			;c0f4
	pop hl			;c0f5
	inc hl			;c0f6   ; el atributo siguiente
	inc de			;c0f7   ; y el caracter de la derecha
	inc de			;c0f8
	inc de			;c0f9
	inc de			;c0fa
	inc de			;c0fb
	inc de			;c0fc
	inc de			;c0fd
	inc de			;c0fe
	pop bc			;c0ff
	djnz L_C0E0		;c100
	pop de			;c102   ; la fila de debajo
	push hl			;c103
	ld hl,00100h		;c104   ; la fila de caracteres
	add hl,de			;c107
	ex de,hl			;c108
	pop hl			;c109
	pop bc			;c10a
	djnz L_C0DC		;c10b
	ret			;c10d

; ----------------------------------------------------------------------
; DATOS atributos_a_colores: De atributo del Spectrum (tinta y papel) a
;   colores del MSX
;   0xc10e..0xc14e  (64 bytes)
DATA_atributos_a_colores:
	defb 011h,051h,081h,0d1h,021h,071h,0a1h,0f1h,015h,055h,085h,0d5h,025h,075h,0a5h,0f5h	; c10e  .Q..!q...U..%u..
	defb 018h,058h,088h,0d8h,028h,078h,0a8h,0f8h,01dh,05dh,08dh,0ddh,02dh,07dh,0adh,0fdh	; c11e  .X..(x...]..-}..
	defb 012h,052h,082h,0d2h,022h,072h,0a2h,0f2h,017h,057h,087h,0d7h,027h,077h,0a7h,0f7h	; c12e  .R.."r...W..'w..
	defb 01ah,05ah,08ah,0dah,02ah,07ah,0aah,0fah,01fh,05fh,08fh,0dfh,02fh,07fh,0afh,0ffh	; c13e  .Z..*z..._../...

; ----------------------------------------------------------------------
; DATOS atributos_con_brillo: Lo mismo con el bit 6. Solo se lee la primera
;   mitad: ese bit se quita antes (0xC0E2)
;   0xc14e..0xc18e  (64 bytes)
DATA_atributos_con_brillo:
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h,015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; c14e  .Q..1q...U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h,01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; c15e  .Y..9y...]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h,017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; c16e  .S..3s...W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh,01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; c17e  .[..;{..._..?...

; ----------------------------------------------------------------------
; DATOS sin_llamar_1: Copiar a la VRAM y leer y escribir un byte suelto: no
;   los llama nadie
;   0xc18e..0xc1c6  (56 bytes)
DATA_sin_llamar_1:
	defb 07bh,0f3h,0d3h,099h,07ah,0f6h,040h,0d3h,099h,0fbh,07eh,0d3h,098h,023h,00bh,078h	; c18e  {...z.@...~..#.x
	defb 0b1h,020h,0f7h,0c9h,02ah,006h,0e2h,07dh,0f3h,0d3h,099h,07ch,0f6h,040h,0d3h,099h	; c19e  . ..*..}...|.@..
	defb 0fbh,03ah,004h,0e2h,0d3h,098h,0c9h,02ah,006h,0e2h,07dh,0f3h,0d3h,099h,07ch,0d3h	; c1ae  .:.....*..}...|.
	defb 099h,0fbh,0dbh,098h,032h,004h,0e2h,0c9h	; c1be  ....2...

; ======================================================================
; CODIGO 0xc1c6..0xc224  (94 bytes)
; ======================================================================


arranque_maquina:		; RAM en la pagina 1, el VDP, la interrupcion y la memoria. Solo la primera vez hace lo ultimo
	di			;c1c6
	in a,(099h)		;c1c7   ; apaga el aviso del VDP
	pop hl			;c1c9   ; a donde volver
	pop bc			;c1ca   ; y a donde el que lo llamo
	ld sp,0e678h		;c1cb   ; la pila, a su sitio
	push bc			;c1ce   ; las dos direcciones, en la pila nueva
	push hl			;c1cf
	ld b,001h		;c1d0   ; la pagina de 0x4000
	call ranura_de_pagina		;c1d2
	ld (0bfcah),a		;c1d5   ; su ranura
	ld a,040h		;c1d8
	ld (0bfceh),a		;c1da   ; la pagina donde se busca
	call busca_ram_en		;c1dd   ; RAM en ella
	jp c,no_hay_ram		;c1e0   ; no hay
	ld a,(0bfcfh)		;c1e3   ; donde la ha encontrado
	ld (0bfcbh),a		;c1e6
	ld hl,0bf22h		;c1e9   ; el contador de cuadros
	ld bc,00005h		;c1ec   ; cinco bytes. La copia arreglada que circula borra aqui 0xE200-0xE500, las variables de los menus
	call borra_memoria		;c1ef
	call registros_del_vdp		;c1f2   ; los ocho registros
	ld hl,0fe00h		;c1f5   ; la tabla de la interrupcion: 257 bytes iguales
	ld bc,000fdh		;c1f8
L_C1FB:
	ld (hl),c			;c1fb   ; a 0xFD: salta a 0xFDFD
	inc hl			;c1fc
	djnz L_C1FB		;c1fd
	ld (hl),c			;c1ff
	ld a,0c3h		;c200   ; y alli, un jp
	ld (0fdfdh),a		;c202
	ld hl,0c2dch		;c205   ; a la interrupcion del juego
	ld (0fdfeh),hl		;c208
	ld a,0feh		;c20b   ; la tabla esta en 0xFE00
	ld i,a		;c20d
	im 2		;c20f   ; modo 2
	call borra_pantalla		;c211   ; pantalla limpia
	ei			;c214
	call arranca_una_vez		;c215   ; y el juego
	ret			;c218
arranca_una_vez:
	ld a,0c9h		;c219   ; un ret
	ld (arranca_una_vez),a		;c21b   ; encima de esta misma instruccion: la proxima vez no hara nada
	call sube_lo_del_final		;c21e   ; las primeras lineas de 0x8000
	jp v_principal		;c221   ; al menu; no vuelve

; ----------------------------------------------------------------------
; DATOS sin_llamar_2: Apuntar una direccion de la VRAM: no lo llama nadie
;   0xc224..0xc22f  (11 bytes)
DATA_sin_llamar_2:
	defb 07bh,0f3h,0d3h,099h,07ah,0f6h,040h,0d3h,099h,0fbh,0c9h	; c224  {...z.@....

; ======================================================================
; CODIGO 0xc22f..0xc398  (361 bytes)
; ======================================================================


no_hay_ram:		; Insuficiente RAM! y reinicia
	ld hl,0bfd0h		;c22f   ; el texto
L_C232:
	ld a,(hl)			;c232   ; una letra
	cp 0ffh		;c233   ; hasta un 255
	jr z,L_C23D		;c235
	call 000a2h		;c237   ; BIOS CHPUT - Displays one character | con la BIOS
	inc hl			;c23a
	jr L_C232		;c23b
L_C23D:
	ld a,0ffh		;c23d   ; un buen rato
	call espera		;c23f
	rst 0			;c242   ; desde el principio
ranura_de_pagina:		; A = la ranura de la pagina B, como la quiere la BIOS
	in a,(0a8h)		;c243   ; las cuatro ranuras
	inc b			;c245
	push bc			;c246
L_C247:
	dec b			;c247   ; dos bits por pagina
	jr z,L_C24E		;c248
	rrca			;c24a
	rrca			;c24b   ; la pagina siguiente
	jr L_C247		;c24c
L_C24E:
	and 003h		;c24e   ; la primaria
	ld e,a			;c250
	ld d,000h		;c251
	ld hl,0fcc1h		;c253   ; tiene subranuras?
	add hl,de			;c256   ; 0xFCC1 mas la ranura
	ld e,a			;c257
	ld a,(hl)			;c258
	and 080h		;c259   ; el bit 7 lo dice
	or e			;c25b
	ld e,a			;c25c
	inc hl			;c25d
	inc hl			;c25e
	inc hl			;c25f
	inc hl			;c260
	ld a,(hl)			;c261   ; la secundaria
	pop bc			;c262
L_C263:
	dec b			;c263   ; dos bits por pagina
	jr z,L_C26A		;c264
	rrca			;c266
	rrca			;c267
	jr L_C263		;c268
L_C26A:
	rlca			;c26a
	rlca			;c26b
	and 00ch		;c26c   ; a los bits 2 y 3
	or e			;c26e   ; junta las dos
	ret			;c26f
busca_ram_en:		; Prueba las ranuras en la pagina de 0xBFCE. Carry si no hay
	xor a			;c270   ; desde la 0
L_C271:
	ld (0bfcch),a		;c271
	ld e,a			;c274
	ld d,000h		;c275
	ld hl,0fcc1h		;c277
	add hl,de			;c27a   ; 0xFCC1 mas la ranura
	bit 7,(hl)		;c27b   ; con subranuras?
	jr nz,L_C29D		;c27d
	ld a,(0bfceh)		;c27f   ; la pagina
	ld h,a			;c282
	ld a,(0bfcch)		;c283   ; y la ranura
	ld (0bfcfh),a		;c286
	call 00024h		;c289   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c28c   ; hay RAM?
	jr nz,L_C293		;c28f
	xor a			;c291
	ret			;c292
L_C293:
	ld a,(0bfcch)		;c293   ; la siguiente
	inc a			;c296
	cp 004h		;c297   ; cuatro
	jr c,L_C271		;c299
	scf			;c29b   ; ninguna
	ret			;c29c
L_C29D:
	xor a			;c29d   ; desde la subranura 0
L_C29E:
	ld (0bfcdh),a		;c29e   ; la que se prueba
	rlca			;c2a1
	rlca			;c2a2
	and 00ch		;c2a3
	set 7,a		;c2a5   ; bit 7: con subranura
	ld e,a			;c2a7
	ld a,(0bfcch)		;c2a8
	or e			;c2ab   ; con su primaria
	ld e,a			;c2ac
	ld a,(0bfceh)		;c2ad
	ld h,a			;c2b0
	ld a,e			;c2b1
	ld (0bfcfh),a		;c2b2
	call 00024h		;c2b5   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c2b8   ; hay RAM?
	jr nz,L_C2BF		;c2bb
	xor a			;c2bd
	ret			;c2be
L_C2BF:
	ld a,(0bfcdh)		;c2bf   ; la siguiente
	inc a			;c2c2
	cp 004h		;c2c3   ; cuatro
	jr c,L_C29E		;c2c5
	jr L_C293		;c2c7
hay_ram:		; Z si 16 bytes se pueden cambiar. Los deja como estaban
	ld a,(0bfceh)		;c2c9
	ld h,a			;c2cc   ; el principio de la pagina
	ld l,000h		;c2cd
	ld b,010h		;c2cf   ; dieciseis bytes
L_C2D1:
	ld a,(hl)			;c2d1
	cpl			;c2d2   ; al reves
	ld (hl),a			;c2d3   ; lo cambia
	cp (hl)			;c2d4   ; se ha quedado?
	ret nz			;c2d5
	cpl			;c2d6   ; como estaba
	ld (hl),a			;c2d7   ; y lo devuelve
	inc hl			;c2d8
	djnz L_C2D1		;c2d9
	ret			;c2db
interrupcion:		; Cincuenta veces por segundo: contador, teclado y sonido
	di			;c2dc
	push af			;c2dd
	in a,(099h)		;c2de   ; la causa
	and a			;c2e0
	jp p,L_C301		;c2e1   ; no es del VDP: nada
	push bc			;c2e4
	push hl			;c2e5
	push de			;c2e6
	push ix		;c2e7
	push iy		;c2e9
	call nada_mas		;c2eb   ; (no hace nada)
	call cuenta_pasos		;c2ee   ; el contador
	call teclado_en_interrupcion		;c2f1   ; el teclado
	call anda_el_reloj		;c2f4   ; el reloj del partido, si esta en marcha
	call nada_mas		;c2f7   ; los efectos: 0xC817 pone aqui 0xC85E
	pop iy		;c2fa
	pop ix		;c2fc
	pop de			;c2fe
	pop hl			;c2ff
	pop bc			;c300
L_C301:
	pop af			;c301
	ei			;c302
nada_mas:		; Vuelve
	ret			;c303
cuenta_pasos:
	ld hl,(0bf22h)		;c304   ; el contador
	inc hl			;c307
	ld (0bf22h),hl		;c308   ; cuenta cuadros
	ld hl,(0bf25h)		;c30b   ; y la semilla del azar
	inc hl			;c30e
	ld (0bf25h),hl		;c30f   ; semilla del azar
	ret			;c312
borra_pantalla:		; Blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call apaga_pantalla		;c313   ; apaga la pantalla
	ld hl,02000h		;c316   ; la tabla de colores
	ld bc,01800h		;c319   ; 32 x 24 caracteres
	ld a,0f1h		;c31c   ; blanco sobre negro
	ld (0b81fh),a		;c31e   ; y asi se escribira
	call llena_vram		;c321   ; la pinta
	ld h,l			;c324   ; HL a cero
	ld (0b820h),hl		;c325   ; escribe desde arriba
	ld b,018h		;c328   ; B = 24: 6.144 bytes
	call llena_vram		;c32a   ; los dibujos, en blanco
	ld hl,01b00h		;c32d   ; los 32 sprites
	ld bc,00080h		;c330   ; cuatro bytes por sprite
	xor a			;c333
	call llena_vram		;c334   ; fuera
	ld hl,01800h		;c337   ; la tabla de nombres
	ld bc,00300h		;c33a   ; tres tercios
	xor a			;c33d
	call nombres_en_orden		;c33e   ; 0, 1, 2...
enciende_pantalla:
	ld hl,0bf6ch		;c341   ; el registro 1
	set 6,(hl)		;c344   ; el bit de ver la pantalla
L_C346:
	ld b,(hl)			;c346   ; el registro 1
	ld c,001h		;c347
registro_vdp:		; B en el registro C
	ld a,b			;c349
	out (099h),a		;c34a   ; el valor
	ld a,c			;c34c
	or 080h		;c34d   ; bit 7: es un registro
	out (099h),a		;c34f   ; y el alto, o el numero de registro
	ret			;c351
apaga_pantalla:
	ld hl,0bf6ch		;c352   ; el registro 1
	res 6,(hl)		;c355   ; sin ver la pantalla
	jr L_C346		;c357
registros_del_vdp:		; Los ocho, del 7 al 0
	ld hl,0bf72h		;c359   ; desde el ultimo
	ld c,007h		;c35c
L_C35E:
	ld b,(hl)			;c35e
	call registro_vdp		;c35f   ; lo escribe
	dec hl			;c362
	dec c			;c363
	jp p,L_C35E		;c364
	ret			;c367
llena_vram:		; BC veces A desde la VRAM HL
	ld e,a			;c368
	ld a,l			;c369
	di			;c36a   ; la direccion
	out (099h),a		;c36b   ; parte baja
	ld a,h			;c36d
	or 040h		;c36e
	out (099h),a		;c370   ; y alta
	ei			;c372
L_C373:
	ld a,e			;c373   ; el byte
	out (098h),a		;c374   ; al VDP
	dec bc			;c376
	ld a,b			;c377
	or c			;c378
	jr nz,L_C373		;c379
	ret			;c37b
nombres_en_orden:		; BC numeros seguidos desde A, en la VRAM HL
	ld e,a			;c37c
	ld a,l			;c37d   ; la direccion
	out (099h),a		;c37e   ; parte baja
	ld a,h			;c380
	or 040h		;c381
	out (099h),a		;c383   ; y alta
L_C385:
	ld a,e			;c385   ; el numero
	out (098h),a		;c386   ; al VDP
	inc e			;c388   ; y el siguiente
	dec bc			;c389
	ld a,b			;c38a
	or c			;c38b
	jr nz,L_C385		;c38c
	ret			;c38e
borra_memoria:		; BC + 1 bytes a cero desde HL
	ld (hl),000h		;c38f   ; el primero, y los demas se copian de el
	push hl			;c391
	pop de			;c392
	inc de			;c393
	dec bc			;c394
	ldir		;c395
	ret			;c397

; ----------------------------------------------------------------------
; DATOS sin_llamar_3: Cambiar el color del borde, de la tinta y del fondo: no
;   lo llama nadie
;   0xc398..0xc3b7  (31 bytes)
DATA_sin_llamar_3:
	defb 032h,072h,0bfh,047h,00eh,007h,018h,0a9h,047h,03ah,01fh,0b8h,0e6h,0f0h,018h,00ah	; c398  2r.G....G:......
	defb 007h,007h,007h,007h,047h,03ah,01fh,0b8h,0e6h,00fh,0b0h,032h,01fh,0b8h,0c9h	; c3a8  ....G:.....2...

; ======================================================================
; CODIGO 0xc3b7..0xc4b2  (251 bytes)
; ======================================================================


lee_teclado:		; Sin que la interrupcion moleste
	di			;c3b7
	call lee_filas		;c3b8   ; las lee
	ei			;c3bb
	ret			;c3bc
lee_filas:		; Las nueve filas del teclado y los dos mandos
	ld hl,0bf17h		;c3bd   ; donde se guardan
	ld c,000h		;c3c0
L_C3C2:
	in a,(0aah)		;c3c2   ; el registro que elige la fila
	and 0f0h		;c3c4   ; sin tocar los otros bits
	add a,c			;c3c6
	out (0aah),a		;c3c7   ; la fila C
	in a,(0a9h)		;c3c9   ; sus ocho teclas
	ld (hl),a			;c3cb   ; la guarda
	inc hl			;c3cc
	inc c			;c3cd
	ld a,c			;c3ce
	cp 009h		;c3cf   ; nueve
	jr c,L_C3C2		;c3d1
	ld bc,0af03h		;c3d3   ; mando del puerto 1
	call lee_mando		;c3d6   ; sus botones y su palanca
	ld bc,0df4ch		;c3d9   ; y el del puerto 2
lee_mando:		; Los seis bits de un mando, con los dos altos a 1
	ld a,00fh		;c3dc   ; registro 15 del PSG
	out (0a0h),a		;c3de   ; elige el 15
	in a,(0a2h)		;c3e0
	and b			;c3e2   ; el puerto
	or c			;c3e3
	out (0a1h),a		;c3e4   ; que mando
	ld a,00eh		;c3e6   ; registro 14
	out (0a0h),a		;c3e8   ; elige el 14
	in a,(0a2h)		;c3ea   ; la palanca y los botones
	or 0c0h		;c3ec   ; los bits que sobran
	ld (hl),a			;c3ee   ; lo guarda
	inc hl			;c3ef
	ret			;c3f0
teclado_en_interrupcion:		; Lee el teclado y lleva la cuenta de la repeticion
	call lee_filas		;c3f1   ; todas las filas
	ld a,(0b81eh)		;c3f4   ; la letra de antes
	ld e,a			;c3f7
	push de			;c3f8
	call que_tecla		;c3f9   ; que hay ahora
	pop de			;c3fc
	and a			;c3fd
	cp 0ffh		;c3fe
	jr z,ninguna_tecla		;c400
	cp e			;c402
	jr z,misma_tecla		;c403
L_C405:
	xor a			;c405   ; sin cambios: la repeticion, desde cero
	ld (0bf66h),a		;c406
	ret			;c409
ninguna_tecla:
	xor a			;c40a
	ld (0bf69h),a		;c40b
	ld a,(0bf65h)		;c40e   ; lo que hay que esperar
	ld c,a			;c411
	ld a,(0bf68h)		;c412   ; lo que lleva
	inc a			;c415
	cp c			;c416
	jr c,L_C41A		;c417
	ld a,c			;c419   ; no pasa del tope
L_C41A:
	ld (0bf68h),a		;c41a
	ret			;c41d
misma_tecla:		; La repeticion: la primera tarda mas
	ld a,(0bf69h)		;c41e
	and a			;c421   ; ya repetia?
	jr nz,ya_repite		;c422
	ld a,(0bf68h)		;c424   ; una espera menos
	dec a			;c427
	ld (0bf68h),a		;c428
	ret nz			;c42b
	inc a			;c42c
	ld (0bf69h),a		;c42d
	ld a,(0bf65h)		;c430
	ld (0bf68h),a		;c433
	jr L_C440		;c436
ya_repite:
	ld a,(0bf6ah)		;c438
	dec a			;c43b   ; una menos
	ld (0bf6ah),a		;c43c
	ret nz			;c43f
L_C440:
	ld a,(0bf67h)		;c440   ; cada cuanto
	ld (0bf6ah),a		;c443
	jr L_C405		;c446
que_tecla:		; La primera tecla pulsada y su letra. 0xFF si no hay
	ld hl,0bf17h		;c448   ; las filas
	ld b,00bh		;c44b   ; once
L_C44D:
	ld a,(hl)			;c44d   ; alguna pulsada?
	cp 0ffh		;c44e   ; ninguna en esta fila
	jr nz,L_C45A		;c450
	inc hl			;c452
	djnz L_C44D		;c453
	ld (0b81dh),a		;c455   ; tecla n
	jr L_C472		;c458
L_C45A:
	ld c,0ffh		;c45a   ; que bit
L_C45C:
	inc c			;c45c
	rrca			;c45d   ; el que este a cero
	jr c,L_C45C		;c45e
	ld a,00bh		;c460   ; la fila
	sub b			;c462
	rlca			;c463   ; x 8
	rlca			;c464
	rlca			;c465
	add a,c			;c466   ; mas el bit
	ld (0b81dh),a		;c467   ; el numero de tecla
	ld e,a			;c46a
	ld d,000h		;c46b
	ld hl,0bf75h		;c46d   ; su letra
	add hl,de			;c470   ; en la tabla
	ld a,(hl)			;c471
L_C472:
	ld (0b81eh),a		;c472   ; la guarda
	ret			;c475
mira_tecla:		; Z si la tecla A esta pulsada
	ld l,a			;c476
	srl l		;c477   ; la fila: A / 8
	srl l		;c479
	srl l		;c47b   ; entre ocho
	ld bc,0bf17h		;c47d   ; las filas leidas
	ld h,000h		;c480
	add hl,bc			;c482   ; en las filas leidas
	and 007h		;c483   ; el bit
	rlca			;c485
	rlca			;c486
	rlca			;c487
	or 046h		;c488   ; monta un bit n,(hl)...
	ld (0c48eh),a		;c48a   ; ...en la instruccion de abajo
	bit 0,(hl)		;c48d   ; el bit lo pone 0xC48A
	ret			;c48f
tecla_pulsada:		; A y HL = 0 si esta pulsada; 0xFF si no
	call mira_tecla		;c490   ; la mira
	ld h,000h		;c493
	ld a,h			;c495
	jr z,L_C499		;c496   ; si esta pulsada
	dec a			;c498
L_C499:
	ld l,a			;c499
	ret			;c49a
azar:		; HL y A al azar: la semilla mas R, por 105
	push de			;c49b
	ld hl,(0bf25h)		;c49c   ; la semilla, que sube con cada interrupcion
	ld a,r		;c49f   ; el contador de refresco del Z80
	add a,l			;c4a1
	ld l,a			;c4a2
	ld d,h			;c4a3   ; x 1
	ld e,l			;c4a4
	add hl,hl			;c4a5   ; x 4
	add hl,hl			;c4a6   ; x 2
	add hl,de			;c4a7   ; x 5
	add hl,hl			;c4a8   ; x 40
	add hl,hl			;c4a9
	add hl,hl			;c4aa   ; x 32
	add hl,de			;c4ab   ; x 41
	ld (0bf25h),hl		;c4ac   ; para la proxima
	ld a,l			;c4af
	pop de			;c4b0
	ret			;c4b1

; ----------------------------------------------------------------------
; DATOS azar_entre: Un numero al azar entre dos. No lo llama nadie
;   0xc4b2..0xc4e0  (46 bytes)
DATA_azar_entre:
	defb 0edh,05bh,004h,0e2h,02ah,006h,0e2h,0d5h,0afh,0edh,052h,0e5h,0c1h,021h,0ffh,0ffh	; c4b2  .[..*.....R..!..
	defb 0cdh,0f6h,0c5h,0e5h,0cdh,09bh,0c4h,0e5h,0edh,04bh,028h,0bfh,0a7h,009h,0e1h,030h	; c4c2  .........K(....0
	defb 003h,0a7h,0edh,042h,0c1h,0cdh,0f6h,0c5h,0d1h,019h,022h,004h,0e2h,0c9h	; c4d2  ...B......"...

; ======================================================================
; CODIGO 0xc4e0..0xc4e7  (7 bytes)
; ======================================================================


guarda_palabra:		; HL en la direccion DE, y DE + 2
	ex de,hl			;c4e0
	ld (hl),e			;c4e1
	inc hl			;c4e2
	ld (hl),d			;c4e3   ; los dos bytes
	inc hl			;c4e4
	ex de,hl			;c4e5
	ret			;c4e6

; ----------------------------------------------------------------------
; DATOS lee_numero: Leer un numero tecleado. No lo llama nadie
;   0xc4e7..0xc54c  (101 bytes)
DATA_lee_numero:
	defb 00eh,005h,03eh,030h,032h,06bh,0c5h,03eh,03ah,032h,09bh,0c5h,0cdh,050h,0c5h,03eh	; c4e7  ..>02k.>:2...P.>
	defb 020h,032h,06bh,0c5h,03eh,07fh,032h,09bh,0c5h,0cdh,03fh,0c5h,011h,000h,000h,037h	; c4f7   2k.>.2...?....7
	defb 028h,034h,001h,02ah,0bfh,00ah,003h,0feh,00dh,028h,027h,0d6h,030h,038h,023h,0feh	; c507  (4.*.....('.08#.
	defb 00ah,03fh,038h,01eh,0cbh,023h,0cbh,012h,038h,018h,06bh,062h,0cbh,023h,0cbh,012h	; c517  .?8..#..8.kb.#..
	defb 038h,010h,0cbh,023h,0cbh,012h,038h,00ah,019h,038h,007h,05fh,016h,000h,019h,0ebh	; c527  8..#..8..8._....
	defb 030h,0d3h,038h,002h,07ah,0a7h,0ebh,0c9h,0c8h,021h,02ah,0bfh,041h,07eh,0feh,020h	; c537  0.8.z....!*.A~. 
	defb 0c0h,023h,010h,0f9h,0c9h	; c547

; ======================================================================
; CODIGO 0xc54c..0xc665  (281 bytes)
; ======================================================================


lee_texto:		; p1 letras como mucho, en p2: RETURN acaba y la de borrar vuelve atras
	ld a,(0e204h)		;c54c   ; cuantas
	ld c,a			;c54f
	ld b,c			;c550   ; las que quedan, mas una
	inc b			;c551
	ld a,0ffh		;c552   ; sin tecla nueva
	ld (0bf66h),a		;c554
	ld hl,(0e206h)		;c557   ; donde se guardan
L_C55A:
	call cursor		;c55a   ; el cursor
L_C55D:
	ld a,(0bf66h)		;c55d   ; hay tecla nueva?
	and a			;c560   ; espera
	jr nz,L_C55A		;c561
	dec a			;c563   ; y la da por vista
	ld (0bf66h),a		;c564
	ld a,(0b81eh)		;c567   ; cual es
	cp 020h		;c56a   ; una letra
	jr nc,letra_nueva		;c56c   ; si tecla letra >= 32
	cp 010h		;c56e   ; la de borrar
	jr z,borra_letra		;c570   ; si tecla letra es 16
	cp 00dh		;c572   ; RETURN
	jr nz,L_C55A		;c574   ; si tecla letra no es 13
	ld a,020h		;c576   ; quita el cursor
	call escribe_sin_mirar		;c578   ; con un espacio
	call chasquido		;c57b
	ld a,c			;c57e   ; las que se han escrito
	dec b			;c57f
	sub b			;c580
	ld c,a			;c581
	ld (0e204h),a		;c582   ; a p1
	ret			;c585
borra_letra:
	ld a,b			;c586   ; no hay nada que borrar?
	dec a			;c587
	cp c			;c588
	jr nc,L_C5AC		;c589
	dec hl			;c58b   ; una letra atras
	inc b			;c58c
	ld a,020h		;c58d   ; un espacio en su sitio
	ld (hl),a			;c58f
	call escribe_sin_mirar		;c590
	ld a,008h		;c593   ; y el cursor, atras
	call escribe_sin_mirar		;c595
	jr L_C5A3		;c598
letra_nueva:		; La letra tecleada
	cp 07fh		;c59a   ; hasta la Z
	jr nc,L_C55A		;c59c
	dec b			;c59e   ; cabe?
	jr z,no_cabe		;c59f
	ld (hl),a			;c5a1   ; la guarda
	inc hl			;c5a2
L_C5A3:
	call escribe_sin_mirar		;c5a3   ; y la escribe
	call chasquido		;c5a6
	jr L_C55D		;c5a9
no_cabe:
	inc b			;c5ab
L_C5AC:
	ld a,(0bf64h)		;c5ac   ; pitar al no caber?
	and a			;c5af
	ld a,007h		;c5b0
	call nz,escribe_sin_mirar		;c5b2   ; siempre a cero: no pita
	jr L_C55D		;c5b5
cursor:		; Un cuadro que parpadea
	ld a,(0bf22h)		;c5b7   ; el contador de cuadros
	and 008h		;c5ba
	ld a,020h		;c5bc   ; apagado, un espacio
	jr nz,L_C5C2		;c5be
	ld a,02ch		;c5c0   ; encendido
L_C5C2:
	call escribe_sin_mirar		;c5c2
	ld a,008h		;c5c5   ; y vuelve a su columna
	jp escribe_sin_mirar		;c5c7
multiplica:		; HL = HL x BC. 0xBF27 dice si se ha pasado
	push de			;c5ca
	ex de,hl			;c5cb
	ld a,b			;c5cc
	ld b,010h		;c5cd
	ld hl,00000h		;c5cf   ; dieciseis bits
L_C5D2:
	add hl,hl			;c5d2   ; el doble
	rl c		;c5d3   ; el multiplicador, por BC...
	rla			;c5d5   ; ...y A
	jr nc,L_C5D9		;c5d6   ; si toca, suma
	add hl,de			;c5d8
L_C5D9:
	djnz L_C5D2		;c5d9
	pop de			;c5db
apunta_si_se_pasa:
	ld a,0ffh		;c5dc   ; se ha pasado
	jr c,L_C5E1		;c5de
	inc a			;c5e0
L_C5E1:
	ld (0bf27h),a		;c5e1   ; se ha pasado
	ret			;c5e4
multiplica_8:		; A = A x C
	ld l,a			;c5e5
	xor a			;c5e6   ; desde cero
	ld b,008h		;c5e7   ; ocho bits
L_C5E9:
	add a,a			;c5e9   ; el doble
	jr c,apunta_si_se_pasa		;c5ea
	rl c		;c5ec   ; si toca, suma
	jr nc,L_C5F3		;c5ee
	add a,l			;c5f0
	jr c,apunta_si_se_pasa		;c5f1
L_C5F3:
	djnz L_C5E9		;c5f3
	ret			;c5f5
divide:		; HL = HL / BC; el resto, en 0xBF28
	push de			;c5f6
	ld de,00000h		;c5f7   ; el cociente
	ex de,hl			;c5fa
	ld a,010h		;c5fb   ; dieciseis bits
L_C5FD:
	rl e		;c5fd   ; un bit al resto
	rl d		;c5ff
	adc hl,hl		;c601   ; al resto
	sbc hl,bc		;c603   ; cabe?
	jr nc,L_C608		;c605
	add hl,bc			;c607   ; no: lo deja como estaba
L_C608:
	ccf			;c608   ; el bit del cociente
	dec a			;c609
	jr nz,L_C5FD		;c60a
	rl e		;c60c
	rl d		;c60e   ; el ultimo bit
	ld (0bf28h),hl		;c610   ; el resto
	ex de,hl			;c613
	pop de			;c614
	ret			;c615
divide_8:		; A = A / C; el resto, en 0xBF28
	ld l,a			;c616   ; lo que se divide
	xor a			;c617
	ld b,008h		;c618   ; ocho bits
L_C61A:
	rl l		;c61a   ; un bit al resto
	adc a,a			;c61c
	sbc a,c			;c61d   ; cabe?
	jr nc,L_C621		;c61e
	add a,c			;c620   ; no: lo deja como estaba
L_C621:
	ccf			;c621
	djnz L_C61A		;c622
	rl l		;c624   ; el ultimo bit
	ld (0bf28h),a		;c626   ; el resto
	ld a,l			;c629
	ret			;c62a
espera:		; A tandas de mil vueltas. Con A = 0, hasta que se pulse una tecla
	or a			;c62b
	jr z,espera_tecla		;c62c
espera_tandas:		; A tandas de mil vueltas
	ld b,a			;c62e
L_C62F:
	ld hl,003e8h		;c62f   ; mil vueltas
L_C632:
	dec hl			;c632
	ld a,h			;c633
	or l			;c634   ; mil
	jr nz,L_C632		;c635
	djnz L_C62F		;c637
	ret			;c639
espera_tecla:		; Espera a que no haya ninguna y luego a que se pulse una. A = su letra
	call tecla_ahora		;c63a   ; mientras haya una pulsada
	cp 0ffh		;c63d   ; ninguna?
	jr nz,espera_tecla		;c63f
L_C641:
	call tecla_ahora		;c641   ; mientras no haya ninguna
	cp 0ffh		;c644   ; ninguna?
	jr z,L_C641		;c646
	ret			;c648
tecla_ahora:		; La que este pulsada, tras una espera corta
	ld a,001h		;c649   ; mil vueltas
	call espera_tandas		;c64b
	call lee_teclado		;c64e   ; las filas
	jp que_tecla		;c651
relleno_de_ceros:		; E = lo que se escribe en los ceros de delante: 0, nada o un espacio
	ld a,(0b823h)		;c654   ; modo cifras
	ld c,a			;c657
	and 003h		;c658
	ld e,030h		;c65a   ; un 0
	cp 001h		;c65c
	ret z			;c65e
	ld e,0ffh		;c65f   ; nada
	ret c			;c661
	ld e,020h		;c662   ; un espacio
	ret			;c664

; ----------------------------------------------------------------------
; DATOS negativo_16: El menos de los numeros de 16 bits. Solo lo usa la rutina
;   de abajo
;   0xc665..0xc670  (11 bytes)
DATA_negativo_16:
	defb 0cbh,079h,0c8h,0cbh,07ch,0c8h,07ch,02fh,067h,018h,006h	; c665  .y..|.|/g..

; ======================================================================
; CODIGO 0xc670..0xc68a  (26 bytes)
; ======================================================================


si_negativo_8:		; Lo mismo con un byte
	bit 7,c		;c670   ; con signo?
	ret z			;c672
	bit 7,l		;c673   ; negativo?
	ret z			;c675
	ld a,l			;c676
	neg		;c677   ; sin signo
	ld l,a			;c679
	ld a,02dh		;c67a   ; el menos
	jp escribe_sin_mirar		;c67c
escribe_byte:		; El numero A, con dos o tres cifras
	ld l,a			;c67f
	ld h,000h		;c680
	call relleno_de_ceros		;c682   ; que hacer con los ceros
	call si_negativo_8		;c685   ; y con el signo
	jr $+20		;c688   ; desde las centenas

; ----------------------------------------------------------------------
; DATOS escribe_numero: Los numeros de cinco cifras. No la llama nadie
;   0xc68a..0xc69c  (18 bytes)
DATA_escribe_numero:
	defb 0cdh,054h,0c6h,0cdh,065h,0c6h,001h,0f0h,0d8h,0cdh,0b2h,0c6h,001h,018h,0fch,0cdh	; c68a  .T..e...........
	defb 0b2h,0c6h	; c69a

; ======================================================================
; CODIGO 0xc69c..0xc6cf  (51 bytes)
; ======================================================================


decenas_y_unidades:
	ld a,(0b823h)		;c69c   ; modo cifras
	and 004h		;c69f   ; sin decenas?
	jr nz,L_C6A9		;c6a1
	ld bc,0ff9ch		;c6a3   ; cuantas decenas
	call escribe_cifra		;c6a6
L_C6A9:
	ld bc,0fff6h		;c6a9   ; cuantas centenas
	call escribe_cifra		;c6ac
	ld a,l			;c6af
	jr L_C6BC		;c6b0
escribe_cifra:		; Cuantas veces cabe -BC en HL
	xor a			;c6b2
L_C6B3:
	add hl,bc			;c6b3   ; resta hasta pasarse
	inc a			;c6b4
	jr c,L_C6B3		;c6b5
	sbc hl,bc		;c6b7   ; devuelve la ultima
	dec a			;c6b9
	jr z,L_C6BE		;c6ba   ; un cero: puede ser de los de delante
L_C6BC:
	ld e,030h		;c6bc   ; desde aqui, ceros de verdad
L_C6BE:
	add a,e			;c6be
	ret m			;c6bf   ; nada que escribir
	jp escribe_sin_mirar		;c6c0
escribe_texto:		; El texto que va detras del call, hasta un cero
	pop hl			;c6c3   ; la vuelta apunta al texto
L_C6C4:
	ld a,(hl)			;c6c4   ; una letra
	inc hl			;c6c5
	and a			;c6c6
	jr z,L_C6CE		;c6c7
	call escribe_sin_mirar		;c6c9   ; la escribe
	jr L_C6C4		;c6cc
L_C6CE:
	jp (hl)			;c6ce   ; sigue detras de el

; ----------------------------------------------------------------------
; DATOS pita_letra: Escribir el caracter 7. No se usa
;   0xc6cf..0xc6d3  (4 bytes)
DATA_pita_letra:
	defb 03eh,007h,018h,006h	; c6cf

; ======================================================================
; CODIGO 0xc6d3..0xc6d7  (4 bytes)
; ======================================================================


baja_linea:
	ld a,00dh		;c6d3
	jr $+4		;c6d5

; ----------------------------------------------------------------------
; DATOS tabula: Escribir el 9. No se usa
;   0xc6d7..0xc6d9  (2 bytes)
DATA_tabula:
	defb 03eh,009h	; c6d7

; ======================================================================
; CODIGO 0xc6d9..0xc8de  (517 bytes)
; ======================================================================


escribe_sin_mirar:		; 7 pita, 8 vuelve atras, 9 tabula y 13 baja de linea.
	push bc			;c6d9
	push de			;c6da
	push hl			;c6db
	push af			;c6dc
	cp 007h		;c6dd   ; un pitido
	jp z,pita		;c6df
	ld hl,(0b820h)		;c6e2   ; donde
	cp 00dh		;c6e5   ; salto de linea
	jp z,L_C79E		;c6e7
	cp 009h		;c6ea   ; tabulador
	jr z,L_C704		;c6ec
	cp 008h		;c6ee   ; atras
	jr nz,L_C710		;c6f0
	ld a,h			;c6f2
	and a			;c6f3
	jr z,L_C6FA		;c6f4
	dec h			;c6f6   ; una columna
	jp L_C7A7		;c6f7
L_C6FA:
	ld h,01fh		;c6fa   ; al final de la fila anterior
	ld a,l			;c6fc
	and a			;c6fd
	jr z,L_C701		;c6fe
	dec l			;c700
L_C701:
	jp L_C7A7		;c701
L_C704:
	ld a,(0bf55h)		;c704   ; lo que salta
	add a,h			;c707
	cp 020h		;c708   ; cabe?
	jp nc,L_C79E		;c70a
	ld h,a			;c70d
	jr L_C701		;c70e
L_C710:
	cp 020h		;c710   ; el espacio
	jr z,L_C720		;c712
	cp 061h		;c714   ; minusculas...
	jr c,L_C71E		;c716
	cp 07bh		;c718   ; hasta la z
	jr nc,L_C71E		;c71a
	res 5,a		;c71c   ; ...a mayusculas
L_C71E:
	sub 00bh		;c71e   ; las letras empiezan en el +
L_C720:
	ld l,a			;c720   ; ocho bytes por letra
	ld h,000h		;c721
	add hl,hl			;c723
	add hl,hl			;c724
	add hl,hl			;c725   ; por ocho
	ld de,lc874h		;c726   ; la letra, desde 0xC974
	add hl,de			;c729
	ex de,hl			;c72a
	ld a,(0b821h)		;c72b   ; la columna x 8
	rlca			;c72e
	rlca			;c72f
	rlca			;c730
	ld l,a			;c731   ; HL = donde va
	di			;c732   ; la direccion en el VDP
	out (099h),a		;c733   ; parte baja
	ld a,(0b820h)		;c735   ; posicion
	or 040h		;c738
	ld h,a			;c73a
	out (099h),a		;c73b   ; y alta
	ei			;c73d
	ld a,(0b822h)		;c73e   ; letra doble?
	ld c,a			;c741
	ld b,008h		;c742   ; ocho lineas
L_C744:
	ld a,(de)			;c744   ; una
	out (098h),a		;c745   ; al VDP
	bit 0,c		;c747   ; doble: cada linea, dos veces
	jr z,L_C74E		;c749
	out (098h),a		;c74b   ; repetida
	dec b			;c74d
L_C74E:
	inc de			;c74e
	djnz L_C744		;c74f
	bit 0,c		;c751
	jr z,L_C769		;c753
	ld a,l			;c755   ; y sigue en el caracter de debajo
	di			;c756
	out (099h),a		;c757   ; parte baja
	ld a,h			;c759
	inc a			;c75a
	out (099h),a		;c75b   ; la fila de debajo
	ei			;c75d
	ld b,004h		;c75e   ; las otras cuatro
L_C760:
	ld a,(de)			;c760
	out (098h),a		;c761   ; dos veces
	and a			;c763
	out (098h),a		;c764   ; a la VRAM
	inc de			;c766
	djnz L_C760		;c767
L_C769:
	ld a,l			;c769   ; el color
	di			;c76a
	out (099h),a		;c76b   ; parte baja
	ld a,h			;c76d
	add a,020h		;c76e   ; en la tabla de colores
	out (099h),a		;c770   ; y alta
	ei			;c772
	ld b,008h		;c773   ; ocho lineas
	ld a,(0b81fh)		;c775   ; colores texto
L_C778:
	out (098h),a		;c778   ; al VDP
	and a			;c77a
	djnz L_C778		;c77b
	bit 0,c		;c77d
	jr z,L_C795		;c77f
	ld a,l			;c781   ; y el del caracter de debajo
	di			;c782
	out (099h),a		;c783   ; parte baja
	ld a,h			;c785
	add a,021h		;c786
	out (099h),a		;c788   ; la fila de debajo
	ei			;c78a
	ld b,008h		;c78b
	ld a,(0b81fh)		;c78d   ; colores texto
L_C790:
	out (098h),a		;c790   ; al VDP
	and a			;c792
	djnz L_C790		;c793
L_C795:
	ld hl,(0b820h)		;c795   ; la columna siguiente
	inc h			;c798
	ld a,h			;c799
	cp 020h		;c79a   ; cabe?
	jr c,L_C7A7		;c79c
L_C79E:
	ld h,000h		;c79e   ; al principio de la fila de abajo
	inc l			;c7a0
	ld a,l			;c7a1
	cp 019h		;c7a2   ; 25 filas
	jr c,L_C7A7		;c7a4
	ld l,h			;c7a6
L_C7A7:
	ld (0b820h),hl		;c7a7   ; lo guarda
L_C7AA:
	pop af			;c7aa
	pop hl			;c7ab
	pop de			;c7ac
	pop bc			;c7ad
	ret			;c7ae
pita:
	call tono_de_pitido		;c7af   ; lo toca
	jr L_C7AA		;c7b2
chasquido:		; Un tono corto al teclear
	push bc			;c7b4
	push de			;c7b5
	push hl			;c7b6
	push af			;c7b7
	ld de,0001eh		;c7b8   ; tono y espera
	ld l,001h		;c7bb   ; muy corto
	call toca_tono		;c7bd   ; lo toca
	pop af			;c7c0
	pop hl			;c7c1
	pop de			;c7c2
	pop bc			;c7c3
	ret			;c7c4
tono_de_pitido:
	ld de,0005ah		;c7c5   ; tono 90
	ld l,006h		;c7c8   ; seis tandas
toca_tono:		; E = tono, L = lo que dura
	di			;c7ca
	ld c,0b8h		;c7cb   ; solo el canal A
	ld a,007h		;c7cd
	call escribe_psg		;c7cf   ; al PSG
	call calla_todo		;c7d2   ; calla los tres
	xor a			;c7d5   ; parte baja del tono
	ld c,e			;c7d6
	call escribe_psg		;c7d7
	ld a,001h		;c7da   ; y la alta
	ld c,d			;c7dc
	call escribe_psg		;c7dd
	ld a,008h		;c7e0   ; el volumen
	ld c,00ah		;c7e2   ; volumen 10
	call escribe_psg		;c7e4
	ld a,l			;c7e7   ; lo que dura
	call espera_tandas		;c7e8
	call calla_todo		;c7eb   ; y calla
	ei			;c7ee
	ret			;c7ef
calla_todo:		; Los tres volumenes a cero
	ld a,008h		;c7f0   ; canal A
	call volumen_a_cero		;c7f2
	ld a,009h		;c7f5   ; canal B
	call volumen_a_cero		;c7f7
	ld a,00ah		;c7fa   ; canal C
volumen_a_cero:
	ld c,000h		;c7fc   ; volumen 0
	jp escribe_psg		;c7fe
prepara_sonido:		; Los tres canales parados y los efectos en la interrupcion
	di			;c801
	xor a			;c802
	ld (0c82eh),a		;c803   ; el canal que toca
	ld (0c8deh),a		;c806   ; los tres, parados
	ld (0c8e7h),a		;c809   ; el B
	ld (0c8f0h),a		;c80c   ; el C
	ld a,0b8h		;c80f   ; el mezclador
	ld (0c893h),a		;c811   ; solo tonos
	ld hl,efectos_en_marcha		;c814   ; los efectos...
	ld (0c2f8h),hl		;c817   ; ...al call de 0xC2F7
	ld a,007h		;c81a
	ld c,0b8h		;c81c
	call escribe_psg		;c81e   ; al PSG
	ld a,006h		;c821   ; el ruido, lo mas grave
	ld c,01fh		;c823
	call escribe_psg		;c825   ; al PSG
	call calla_todo		;c828   ; y calla
	ei			;c82b
	ret			;c82c
lanza_efecto:		; p1 = lo que dura cada paso, p2 = los datos. Alterna los canales A y B
	ld a,000h		;c82d   ; el canal, escrito por 0xC841
	cp 001h		;c82f
	ld iy,0c8deh		;c831   ; canal A
	jr c,L_C83B		;c835
	ld iy,0c8e7h		;c837   ; o canal B
L_C83B:
	inc a			;c83b   ; el otro, para la proxima
	cp 002h		;c83c
	jr c,L_C841		;c83e
	xor a			;c840
L_C841:
	ld (0c82eh),a		;c841   ; de los dos primeros
	ld hl,(0e206h)		;c844   ; los datos
	di			;c847
	ld (iy+000h),001h		;c848   ; en marcha
	ld (iy+001h),000h		;c84c   ; sin esperar
	ld (iy+002h),l		;c850   ; desde aqui
	ld (iy+003h),h		;c853   ; por donde va
	ld a,(0e204h)		;c856   ; interrupciones por paso
	ld (iy+008h),a		;c859   ; en su canal
	ei			;c85c
	ret			;c85d
efectos_en_marcha:		; En cada interrupcion, los tres canales
	ld iy,0c8deh		;c85e   ; el canal A
	ld b,003h		;c862   ; tres
L_C864:
	push bc			;c864
	ld a,(iy+000h)		;c865   ; parado
	or a			;c868
	jr z,L_C8CF		;c869
	ld a,(iy+001h)		;c86b   ; todavia dura el paso?
	or a			;c86e
	jr z,L_C876		;c86f
	dec (iy+001h)		;c871   ; una interrupcion menos
L_C874:
	jr L_C8CF		;c874
L_C876:
	ld a,(iy+008h)		;c876   ; la duracion
	ld (iy+001h),a		;c879   ; la espera
	ld l,(iy+002h)		;c87c   ; por donde va
	ld h,(iy+003h)		;c87f   ; por donde va
	ld a,(hl)			;c882   ; el paso
	cp 0ffh		;c883   ; 0xFF: se acabo
	jr nz,L_C88F		;c885
	ld (iy+000h),000h		;c887   ; canal parado
	ld c,000h		;c88b   ; volumen 0
	jr L_C8C9		;c88d
L_C88F:
	ld d,a			;c88f
	bit 2,d		;c890   ; bit 2: tono; si no, ruido
	ld a,0b8h		;c892   ; el mezclador, escrito por 0xC89F
	jr z,L_C89B		;c894
	and (iy+006h)		;c896   ; abre el tono
	jr L_C89E		;c899
L_C89B:
	or (iy+007h)		;c89b   ; lo cierra
L_C89E:
	ld c,a			;c89e
	ld (0c893h),a		;c89f   ; para la proxima
	ld a,007h		;c8a2
	call escribe_psg		;c8a4   ; al PSG
	inc hl			;c8a7
	ld c,(hl)			;c8a8   ; el tono, parte baja
	inc hl			;c8a9
	ld (iy+002h),l		;c8aa   ; el siguiente
	ld (iy+003h),h		;c8ad   ; para la proxima
	ld a,(iy+004h)		;c8b0   ; el registro del tono
	push af			;c8b3
	call escribe_psg		;c8b4   ; al PSG
	ld a,d			;c8b7   ; la parte alta
	and 003h		;c8b8   ; dos bits
	ld c,a			;c8ba
	pop af			;c8bb
	inc a			;c8bc
	call escribe_psg		;c8bd   ; el registro siguiente
	ld c,d			;c8c0   ; el volumen, en los cuatro bits de arriba
	srl c		;c8c1
	srl c		;c8c3
	srl c		;c8c5
	srl c		;c8c7   ; los cuatro bits altos, abajo
L_C8C9:
	ld a,(iy+005h)		;c8c9   ; su registro
	call escribe_psg		;c8cc   ; al PSG
L_C8CF:
	ld de,00009h		;c8cf   ; el canal siguiente
	add iy,de		;c8d2   ; nueve bytes por canal
	pop bc			;c8d4
	djnz L_C864		;c8d5
	ret			;c8d7
escribe_psg:		; El valor C en el registro A
	out (0a0h),a		;c8d8
	ld a,c			;c8da
	out (0a1h),a		;c8db
	ret			;c8dd

; ----------------------------------------------------------------------
; DATOS canales: Tres canales de nueve bytes: en marcha, espera, datos (2),
;   registros de tono y volumen, los dos del mezclador y cuadros por paso
;   0xc8de..0xc8f9  (27 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,000h,008h,0b0h,008h,000h	; c8de  .........
	defb 000h,000h,000h,000h,002h,009h,0a8h,010h,000h	; c8e7  .........
	defb 000h,000h,000h,000h,004h,00ah,098h,020h,000h	; c8f0  ....... .

; ----------------------------------------------------------------------
; DATOS arranque_de_desarrollo: El que usaban al programar: Q espera el
;   programa de otro ordenador por los puertos 0 a 3, E o 4 lo arrancan. Nadie
;   salta aqui
;   0xc8f9..0xc974  (123 bytes)
DATA_arranque_de_desarrollo:
	defb 0cdh,0c6h,0c1h,0cdh,001h,0c8h,0f3h,0cdh,0bdh,0c3h,03eh,027h,0cdh,090h,0c4h,028h	; c8f9  ..........>'...(
	defb 012h,03eh,025h,0cdh,090h,0c4h,0cah,022h,0c9h,03eh,01ch,0cdh,090h,0c4h,0cah,01fh	; c909  .>%....".>......
	defb 0c9h,018h,0e4h,0cdh,034h,0c9h,0c3h,064h,06dh,021h,003h,0c3h,022h,0ech,0c2h,0c3h	; c919  ....4..dm!.."...
	defb 013h,0d2h,0cdh,03ah,0c6h,0cdh,034h,0c9h,0c3h,013h,0d2h,03eh,0ffh,0d3h,001h,0d3h	; c929  ...:..4....>....
	defb 001h,0d3h,003h,03eh,03fh,0d3h,003h,03eh,0ffh,0d3h,002h,016h,000h,0f3h,0cdh,065h	; c939  ...>?..>.......e
	defb 0c9h,06bh,0cdh,065h,0c9h,063h,022h,020h,0c9h,0cdh,065h,0c9h,04bh,0cdh,065h,0c9h	; c949  .k.e.c" ..e.K.e.
	defb 043h,0cdh,065h,0c9h,073h,023h,00bh,078h,0b1h,020h,0f6h,0c9h,01eh,020h,0dbh,002h	; c959  C.e.s#.x. ... ..
	defb 0aah,0a3h,028h,0fah,07ah,0abh,057h,0dbh,000h,05fh,0c9h	; c969  ..(.z.W.._.

; ----------------------------------------------------------------------
; DATOS letra: Del espacio a la Z, ocho bytes cada una; las tildes, minusculas
;   y demas no estan
;   0xc974..0xcaf4  (384 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c974  ........
	defb 000h,000h,03ch,034h,034h,03ch,000h,000h	; c97c  ..<44<..
	defb 000h,000h,000h,03ch,03ch,000h,000h,000h	; c984  ...<<...
	defb 000h,000h,000h,000h,000h,000h,020h,000h	; c98c  ...... .
	defb 000h,002h,004h,008h,010h,020h,040h,000h	; c994  ..... @.
	defb 000h,03ch,062h,052h,04ah,046h,03ch,000h	; c99c  .<bRJF<.
	defb 000h,030h,050h,010h,010h,010h,038h,000h	; c9a4  .0P...8.
	defb 000h,03ch,042h,002h,03ch,040h,07eh,000h	; c9ac  .<B.<@~.
	defb 000h,07ch,002h,01ch,002h,002h,07ch,000h	; c9b4  .|....|.
	defb 000h,022h,022h,062h,07eh,002h,002h,000h	; c9bc  .""b~...
	defb 000h,07eh,040h,07ch,002h,042h,03ch,000h	; c9c4  .~@|.B<.
	defb 000h,03eh,040h,07ch,042h,042h,03ch,000h	; c9cc  .>@|BB<.
	defb 000h,07eh,004h,008h,010h,020h,040h,000h	; c9d4  .~... @.
	defb 000h,03ch,042h,034h,042h,042h,03ch,000h	; c9dc  .<B4BB<.
	defb 000h,03ch,042h,042h,03eh,002h,07ch,000h	; c9e4  .<BB>.|.
	defb 000h,000h,010h,000h,000h,010h,000h,000h	; c9ec  ........
	defb 000h,05ah,06ah,052h,04ah,046h,042h,000h	; c9f4  .ZjRJFB.
	defb 000h,03ch,072h,07ah,07ah,07eh,03ch,000h	; c9fc  .<rzz~<.
	defb 000h,024h,024h,000h,000h,000h,000h,000h	; ca04  .$$.....
	defb 000h,020h,020h,000h,000h,000h,000h,000h	; ca0c  .  .....
	defb 000h,03eh,042h,004h,008h,000h,008h,000h	; ca14  .>B.....
	defb 000h,03ch,062h,04eh,04eh,062h,03ch,000h	; ca1c  .<bNNb<.
	defb 000h,038h,028h,044h,05ch,082h,082h,000h	; ca24  .8(D\...
	defb 000h,07ch,042h,044h,042h,042h,05ch,000h	; ca2c  .|BDBB\.
	defb 000h,03ch,042h,040h,040h,042h,03ch,000h	; ca34  .<B@@B<.
	defb 000h,070h,048h,044h,042h,042h,05ch,000h	; ca3c  .pHDBB\.
	defb 000h,07eh,040h,05ch,040h,040h,07eh,000h	; ca44  .~@\@@~.
	defb 000h,07eh,040h,058h,040h,040h,040h,000h	; ca4c  .~@X@@@.
	defb 000h,03ch,042h,040h,046h,042h,03ah,000h	; ca54  .<B@FB:.
	defb 000h,042h,042h,05eh,042h,042h,042h,000h	; ca5c  .BB^BBB.
	defb 000h,07ch,010h,010h,010h,010h,07ch,000h	; ca64  .|....|.
	defb 000h,002h,002h,002h,042h,042h,03ch,000h	; ca6c  ....BB<.
	defb 000h,044h,048h,058h,064h,042h,042h,000h	; ca74  .DHXdBB.
	defb 000h,040h,040h,040h,040h,040h,07eh,000h	; ca7c  .@@@@@~.
	defb 000h,042h,066h,05ah,042h,042h,042h,000h	; ca84  .BfZBBB.
	defb 000h,042h,062h,052h,04ah,046h,042h,000h	; ca8c  .BbRJFB.
	defb 000h,03ch,042h,042h,042h,042h,03ch,000h	; ca94  .<BBBB<.
	defb 000h,078h,044h,042h,042h,07ch,040h,000h	; ca9c  .xDBB|@.
	defb 000h,03ch,042h,042h,04ah,044h,07ah,000h	; caa4  .<BBJDz.
	defb 000h,07ch,042h,044h,048h,044h,042h,000h	; caac  .|BDHDB.
	defb 000h,03ch,042h,038h,004h,042h,03eh,000h	; cab4  .<B8.B>.
	defb 000h,07ch,010h,010h,010h,010h,010h,000h	; cabc  .|......
	defb 000h,042h,042h,042h,042h,042h,03eh,000h	; cac4  .BBBBB>.
	defb 000h,042h,042h,024h,024h,018h,018h,000h	; cacc  .BB$$...
	defb 000h,042h,042h,042h,05ah,066h,042h,000h	; cad4  .BBBZfB.
	defb 000h,042h,024h,018h,018h,024h,042h,000h	; cadc  .B$..$B.
	defb 000h,041h,022h,014h,008h,008h,008h,000h	; cae4  .A".....
	defb 000h,07eh,004h,008h,010h,020h,07eh,000h	; caec  .~... ~.

; ----------------------------------------------------------------------
; DATOS sin_llamar_4: Llenar un trozo de linea en la pantalla. No lo llama
;   nadie
;   0xcaf4..0xcb1d  (41 bytes)
DATA_sin_llamar_4:
	defb 0e5h,0c5h,0cdh,003h,0cbh,001h,001h,000h,0afh,0cdh,068h,0c3h,0c1h,0e1h,0c9h,006h	; caf4  ..........h.....
	defb 000h,0cbh,025h,0cbh,010h,0cbh,025h,0cbh,010h,0cbh,025h,0cbh,010h,07ch,0f5h,0e6h	; cb04  ..%...%...%..|..
	defb 007h,0b5h,06fh,0f1h,0e6h,018h,0b0h,067h,0c9h	; cb14  ..o....g.

; ----------------------------------------------------------------------
; DATOS nada_2: El ret al que van las entradas sin uso de la tabla
;   0xcb1d..0xcb1e  (1 bytes)
DATA_nada_2:
	defb 0c9h	; cb1d

; ======================================================================
; CODIGO 0xcb1e..0xceff  (993 bytes)
; ======================================================================


prepara_campo:		; p1 el mapa, p2 las fichas y p3 el ancho: lo escribe dentro de la rutina que monta el campo
	ld hl,(0e204h)		;cb1e   ; el mapa
	ld (0cb7ah),hl		;cb21   ; a la instruccion de 0xCB79
	ld hl,(0e206h)		;cb24   ; las fichas
	ld (0cbb3h),hl		;cb27   ; a la de 0xCBB2
	ld a,(0e208h)		;cb2a   ; el ancho
	ld (0cb54h),a		;cb2d   ; para multiplicar
	ld (0cbe6h),a		;cb30   ; y para bajar una fila
	ret			;cb33
monta_campo:		; p1 = la linea y p2 = la columna de la esquina que se ve. Diez por diez fichas de 16 x 16 en el bufer, y lo corre lo que falte
	ld hl,(0e204h)		;cb34   ; la linea
	ld (0cf23h),hl		;cb37   ; para los dibujos
	ld a,l			;cb3a
	and 00fh		;cb3b   ; las lineas que sobran de la ficha
	ld (0cc38h),a		;cb3d   ; para luego
	srl h		;cb40   ; linea / 16: la fila de fichas
	rr l		;cb42
	srl h		;cb44
	rr l		;cb46
	srl h		;cb48
	rr l		;cb4a
	srl h		;cb4c
	rr l		;cb4e
	ex de,hl			;cb50   ; en DE
	ld b,008h		;cb51   ; por el ancho del mapa
	ld a,000h		;cb53   ; el ancho, escrito por 0xCB2D
	ld hl,00000h		;cb55
L_CB58:
	add hl,hl			;cb58
	rla			;cb59
	jr nc,L_CB5D		;cb5a   ; si toca, suma
	add hl,de			;cb5c
L_CB5D:
	djnz L_CB58		;cb5d
	ex de,hl			;cb5f
	ld hl,(0e206h)		;cb60   ; la columna
	srl h		;cb63   ; de cuatro en cuatro: caracteres
	rr l		;cb65
	srl h		;cb67
	rr l		;cb69
	ld (0cf25h),hl		;cb6b   ; para los dibujos
	ld a,l			;cb6e
	and 001h		;cb6f   ; impar: un caracter mas
	ld (L_CC46+1),a		;cb71   ; cambia la instruccion de 0xCC46
	srl h		;cb74   ; de dos en dos: fichas
	rr l		;cb76
	add hl,de			;cb78   ; mas la fila
	ld de,00000h		;cb79   ; el mapa, escrito por 0xCB21
	add hl,de			;cb7c
	ld iy,0d069h		;cb7d   ; la lista de lo que se ve: tres bytes por ficha
	ex de,hl			;cb81
	defb 0ddh,026h,00ah	;ld ixh,00ah		;cb82   ; diez filas
L_CB85:
	push de			;cb85
	push iy		;cb86
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;cb88   ; diez fichas
L_CB8B:
	ld a,(de)			;cb8b   ; la ficha
	cp 01ah		;cb8c   ; de la 26 a la 33 son todas el cesped liso
	jr c,L_CBA0		;cb8e
	cp 022h		;cb90   ; y las que siguen
	jr nc,L_CB96		;cb92
	ld a,01ah		;cb94
L_CB96:
	cp 09ah		;cb96   ; las mismas, del reves
	jr c,L_CBA0		;cb98
	cp 0a2h		;cb9a
	jr nc,L_CBA0		;cb9c
	ld a,01ah		;cb9e
L_CBA0:
	ld b,a			;cba0   ; el dibujo, sin el bit 7
	res 7,b		;cba1
	ld c,000h		;cba3   ; por 32 bytes
	inc de			;cba5
	srl b		;cba6
	rr c		;cba8
	srl b		;cbaa
	rr c		;cbac
	srl b		;cbae
	rr c		;cbb0
	ld hl,00000h		;cbb2   ; las fichas, escrito por 0xCB27
	add hl,bc			;cbb5
	bit 7,a		;cbb6   ; bit 7: hacia abajo o hacia arriba
	jr z,L_CBCA		;cbb8   ; se empieza por su primera linea
	cp 080h		;cbba   ; el 127, o de la 128 en adelante
	jr nc,L_CBC6		;cbbc
	ld bc,01000h		;cbbe   ; este trozo no llega a hacer nada: solo entra con el bit 7 puesto
	add hl,bc			;cbc1
	res 7,a		;cbc2
	jr L_CBCA		;cbc4
L_CBC6:
	ld bc,0001eh		;cbc6   ; se empieza por la ultima
	add hl,bc			;cbc9
L_CBCA:
	ld (iy+000h),l		;cbca   ; la guarda
	ld (iy+001h),h		;cbcd
	ld (iy+002h),a		;cbd0   ; y hacia donde va
	ld bc,0001eh		;cbd3   ; las fichas se apuntan por columnas
	add iy,bc		;cbd6
	defb 0ddh,02dh	;dec ixl		;cbd8   ; las que faltan de la fila
	jr nz,L_CB8B		;cbda
	pop iy		;cbdc   ; la fila siguiente de la lista
	inc iy		;cbde
	inc iy		;cbe0
	inc iy		;cbe2
	pop hl			;cbe4   ; la fila siguiente del mapa
	ld bc,00000h		;cbe5   ; el ancho, escrito por 0xCB30
	add hl,bc			;cbe8
	ex de,hl			;cbe9
	defb 0ddh,025h	;dec ixh		;cbea   ; diez filas
	jr nz,L_CB85		;cbec
	ld de,0d41dh		;cbee   ; el bufer del campo
	ld iy,0d069h		;cbf1   ; la lista
	defb 0ddh,026h,00ah	;ld ixh,00ah		;cbf5   ; diez columnas de fichas
L_CBF8:
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;cbf8   ; diez fichas hacia abajo
L_CBFB:
	ld l,(iy+000h)		;cbfb   ; de donde sale
	inc iy		;cbfe
	ld h,(iy+000h)		;cc00
	inc iy		;cc03
	bit 7,(iy+000h)		;cc05   ; del derecho o del reves
	inc iy		;cc09
	ld a,004h		;cc0b   ; 4: el jr de 0xCC19 se salta lo que retrocede
	jr z,L_CC10		;cc0d
	xor a			;cc0f   ; 0: no se lo salta
L_CC10:
	ld (0cc1ah),a		;cc10   ; lo escribe en el jr
	ld a,010h		;cc13   ; dieciseis lineas
L_CC15:
	ldi		;cc15   ; dos bytes
	ldi		;cc17
	jr L_CC1F		;cc19   ; lo escribe 0xCC10
L_CC1B:
	ld bc,0fffch		;cc1b   ; cuatro atras: la linea de encima
	add hl,bc			;cc1e
L_CC1F:
	ex de,hl			;cc1f
	ld bc,00013h		;cc20   ; la linea siguiente del bufer: 21 bytes
	add hl,bc			;cc23
	ex de,hl			;cc24
	dec a			;cc25
	jr nz,L_CC15		;cc26
	defb 0ddh,02dh	;dec ixl		;cc28   ; la ficha de abajo
	jr nz,L_CBFB		;cc2a
	ex de,hl			;cc2c
	ld bc,00d1eh		;cc2d   ; vuelve arriba, dos bytes a la derecha
	sbc hl,bc		;cc30
	ex de,hl			;cc32
	defb 0ddh,025h	;dec ixh		;cc33   ; la columna de fichas siguiente
	jr nz,L_CBF8		;cc35
	ld a,000h		;cc37   ; las lineas que sobran, escritas por 0xCB3D
	ld hl,00000h		;cc39   ; lo que hay que saltarse
	and a			;cc3c
	jr z,L_CC46		;cc3d
	ld de,00015h		;cc3f   ; 21 bytes por linea
L_CC42:
	add hl,de			;cc42
	dec a			;cc43
	jr nz,L_CC42		;cc44
L_CC46:
	ld de,00000h		;cc46   ; y un byte mas si la columna es impar, escrito por 0xCB71
	add hl,de			;cc49
	ld de,0d41dh		;cc4a   ; el bufer
	add hl,de			;cc4d
	ld (0cf27h),hl		;cc4e   ; donde empieza lo que se ve
	ld a,(0e206h)		;cc51   ; lo que falta de lado
	and 003h		;cc54   ; 0 a 3, de dos puntos
	ld (0ccbah),a		;cc56   ; para los dibujos
	ret z			;cc59   ; nada: ya esta
	cp 002h		;cc5a   ; uno, dos o tres
	jr c,L_CC71		;cc5c
	ex af,af'			;cc5e   ; cuatro puntos
	ld hl,0e13ch		;cc5f   ; desde el final del bufer
	ld c,0a0h		;cc62   ; 160 lineas
L_CC64:
	xor a			;cc64
	ld b,015h		;cc65   ; 21 bytes
L_CC67:
	rld		;cc67   ; medio byte a la izquierda
	dec hl			;cc69
	djnz L_CC67		;cc6a
	dec c			;cc6c
	jr nz,L_CC64		;cc6d
	ex af,af'			;cc6f
	ret z			;cc70
L_CC71:
	ld e,002h		;cc71   ; o de dos en dos puntos
L_CC73:
	ld hl,0e13ch		;cc73   ; desde el final
	ld c,0a0h		;cc76
L_CC78:
	ld b,015h		;cc78   ; 21 bytes
	and a			;cc7a
L_CC7B:
	rl (hl)		;cc7b   ; un punto
	dec hl			;cc7d
	djnz L_CC7B		;cc7e
	dec c			;cc80
	jr nz,L_CC78		;cc81
	dec e			;cc83   ; dos veces
	jr nz,L_CC73		;cc84
	ret			;cc86
pinta_dibujo:		; p1 = linea, p2 = columna, p3 = el dibujo (lineas, bytes y datos: cada byte de mascara lleva detras el suyo), p4 bit 7: de abajo arriba; bits 0 y 6: camiseta del color del campo. Lo recorta por los cuatro lados y lo escribe todo dentro de sus instrucciones
	ld hl,(0e208h)		;cc87   ; el dibujo
	ld c,(hl)			;cc8a   ; lineas
	inc hl			;cc8b
	ld b,(hl)			;cc8c   ; bytes, contando la mascara
	inc hl			;cc8d
	ld (0cde3h),hl		;cc8e   ; donde empiezan los datos
	ld a,c			;cc91
	dec a			;cc92   ; lineas menos una
	ld (0cdfch),a		;cc93   ; para empezar por la ultima
	ld a,b			;cc96
	ld (linea_sin_correr+1),a		;cc97   ; a los ldir
	ld (0cde6h),a		;cc9a   ; y a las cuentas
	add a,a			;cc9d
	neg		;cc9e   ; dos lineas atras
	ld (linea_anterior+1),a		;cca0   ; cambia la instruccion de 0xCE39
	ld (linea_anterior_corrida+1),a		;cca3   ; cambia la instruccion de 0xCE54
	srl b		;cca6   ; la mitad: bytes de ancho
	ld a,b			;cca8
	ld (linea_corrida+1),a		;cca9   ; cambia la instruccion de 0xCE41
	ld (0ce4bh),a		;ccac   ; el salto de la mascara al dibujo
	ld hl,(0e206h)		;ccaf   ; la columna
	ld a,l			;ccb2
	and 0feh		;ccb3   ; par: los dibujos van de cuatro en cuatro puntos
	ld l,a			;ccb5
	ld (0e206h),hl		;ccb6   ; p2
	ld de,00000h		;ccb9   ; lo que se ha corrido el campo, escrito por 0xCC56
	and a			;ccbc
	sbc hl,de		;ccbd
	ld (0cd75h),hl		;ccbf   ; cambia la instruccion de 0xCD74
	ld a,l			;ccc2   ; lo que hay que correrlo
	and 003h		;ccc3
	ld (0ce5ah),a		;ccc5   ; cambia la instruccion de 0xCE59
	ld hl,linea_sin_correr		;ccc8   ; sin correr
	jr z,L_CCDD		;cccb
	inc b			;cccd   ; corrido: un byte mas de ancho
	ld hl,linea_corrida		;ccce   ; la otra copia
	cp 002h		;ccd1   ; uno, dos o tres
	ld a,003h		;ccd3   ; la mascara de lo que entra por la izquierda
	jr c,L_CCDD		;ccd5
	ld a,00fh		;ccd7
	jr z,L_CCDD		;ccd9
	ld a,03fh		;ccdb
L_CCDD:
	ld (0ce2fh),hl		;ccdd   ; el jp de 0xCE2E
	ld (0ce47h),a		;cce0   ; y su mascara
	ld a,b			;cce3
	ld (0ce93h),a		;cce4   ; el ancho, a la cuenta del bufer
	ld a,(0e20ah)		;cce7   ; la camiseta: blanca, o del color del campo
	and 041h		;ccea   ; los dos bits que cuentan
	ld a,b			;ccec
	jr nz,L_CCF0		;cced   ; la otra camiseta: el and de 0xCE8A mira tambien la mascara, y donde el dibujo es blanco se ve el campo
	xor a			;ccef
L_CCF0:
	ld (0ce8ch),a		;ccf0   ; al and de 0xCE8A
	ld a,b			;ccf3
	add a,a			;ccf4   ; bytes en total
	ld (0ce65h),a		;ccf5   ; cambia la instruccion de 0xCE64
	ld (0ce74h),a		;ccf8   ; cambia la instruccion de 0xCE73
	ld a,(0e20ah)		;ccfb   ; bit 7: del reves
	bit 7,a		;ccfe
	ld hl,a_mezclar		;cd00   ; del derecho
	ld de,corre_la_linea		;cd03   ; la otra rama
	ld a,05ah		;cd06
	jr z,L_CD12		;cd08   ; si el bit 7 de p4 es 0
	ld hl,linea_anterior		;cd0a   ; del reves
	ld de,linea_anterior_corrida		;cd0d
	ld a,052h		;cd10
L_CD12:
	ld (0ce37h),hl		;cd12   ; el jp de 0xCE36
	ld (0ce52h),de		;cd15   ; y el de 0xCE51
	ld (0cdedh),a		;cd19   ; sumar o restar
	ld ix,0ceffh		;cd1c   ; el recuadro que se ve
	ld hl,(0e204h)		;cd20   ; la linea
	ld de,(0cf23h)		;cd23   ; menos la de la camara
	and a			;cd27
	sbc hl,de		;cd28
	jp p,L_CD37		;cd2a   ; cae por encima?
	inc h			;cd2d
	ret nz			;cd2e   ; del todo fuera
	ld a,l			;cd2f
	and a			;cd30
	ret z			;cd31
	dec a			;cd32
	add a,c			;cd33   ; asoma algo?
	ret nc			;cd34
	jr L_CD4A		;cd35
L_CD37:
	ld a,h			;cd37   ; por debajo?
	and a			;cd38
	ret nz			;cd39
	ld a,l			;cd3a   ; la linea dentro de lo que se ve
	cp (ix+000h)		;cd3b   ; por encima del recuadro?
	jr c,L_CD48		;cd3e
	cp (ix+001h)		;cd40   ; por debajo?
	jr z,L_CD58		;cd43
	jr c,L_CD58		;cd45
	ret			;cd47
L_CD48:
	dec a			;cd48   ; recorta por arriba
	add a,c			;cd49
L_CD4A:
	sub (ix+000h)		;cd4a   ; la primera linea que se ve
	ret c			;cd4d   ; nada a la vista
	inc a			;cd4e
	ld h,a			;cd4f
	ld a,c			;cd50
	sub h			;cd51   ; las que se pierden
	ld c,h			;cd52
	ld h,a			;cd53
	ld a,(0ceffh)		;cd54   ; empieza en el borde
	ld l,a			;cd57   ; L = la primera linea
L_CD58:
	add a,c			;cd58   ; y por abajo
	dec a			;cd59
	jr nc,L_CD61		;cd5a
	sub (ix+001h)		;cd5c   ; lo que se sale
	jr L_CD68		;cd5f
L_CD61:
	sub (ix+001h)		;cd61   ; la ultima linea que se ve
	jr z,L_CD6C		;cd64
	jr c,L_CD6C		;cd66
L_CD68:
	sub c			;cd68   ; lo quita
	neg		;cd69
	ld c,a			;cd6b
L_CD6C:
	ld a,l			;cd6c
	ld (L_CDC3+1),a		;cd6d   ; la primera linea, a 0xCDC3
	ld a,h			;cd70
	ld (0cdc6h),a		;cd71   ; las que se saltan, a 0xCDC5
	ld hl,00000h		;cd74   ; la columna, escrita por 0xCCBF
	ld de,(0cf25h)		;cd77   ; menos la de la camara
	sra h		;cd7b   ; de cuatro en cuatro: caracteres
	rr l		;cd7d
	sra h		;cd7f
	rr l		;cd81
	and a			;cd83
	sbc hl,de		;cd84
	jp p,L_CD93		;cd86   ; cae a la izquierda?
	inc h			;cd89
	ret nz			;cd8a   ; del todo fuera
	ld a,l			;cd8b
	and a			;cd8c
	ret z			;cd8d
	dec a			;cd8e
	add a,b			;cd8f
	ret nc			;cd90
	jr L_CDA8		;cd91
L_CD93:
	ld a,h			;cd93   ; a la derecha?
	and a			;cd94
	ret nz			;cd95
	ld d,h			;cd96
	ld a,l			;cd97
	ld h,a			;cd98
	cp (ix+002h)		;cd99   ; por la izquierda del recuadro?
	jr c,L_CDA6		;cd9c
	cp (ix+003h)		;cd9e   ; o por la derecha?
	jr z,L_CDB6		;cda1
	jr c,L_CDB6		;cda3
	ret			;cda5
L_CDA6:
	dec a			;cda6   ; recorta por la izquierda
	add a,b			;cda7
L_CDA8:
	sub (ix+002h)		;cda8   ; la primera columna que se ve
	ret c			;cdab   ; nada a la vista
	inc a			;cdac
	ld d,a			;cdad
	ld a,b			;cdae
	sub d			;cdaf
	ld b,d			;cdb0
	ld d,a			;cdb1
	ld a,(0cf01h)		;cdb2   ; empieza en el borde
	ld h,a			;cdb5
L_CDB6:
	add a,b			;cdb6   ; y por la derecha
	dec a			;cdb7
	sub (ix+003h)		;cdb8   ; la ultima columna que se ve
	jr z,L_CDC3		;cdbb
	jr c,L_CDC3		;cdbd
	sub b			;cdbf   ; lo quita
	neg		;cdc0
	ld b,a			;cdc2
L_CDC3:
	ld l,000h		;cdc3   ; la primera linea, escrita por 0xCD6D
	ld e,000h		;cdc5   ; las que se saltan, escritas por 0xCD71
	ld a,h			;cdc7
	ld (0ce21h),a		;cdc8   ; la columna, a 0xCE20
	ld a,b			;cdcb
	ld (0ce86h),a		;cdcc   ; el ancho, a 0xCE85
	ld a,c			;cdcf
	ld (0ce29h),a		;cdd0   ; las lineas, a 0xCE28
	ld a,l			;cdd3
	ld (0ce0bh),a		;cdd4   ; y la linea, a 0xCE0A
	ld c,e			;cdd7
	ld hl,0cf03h		;cdd8   ; el trozo de dibujo
	ld e,d			;cddb
	ld d,000h		;cddc
	add hl,de			;cdde
	ld (0ce83h),hl		;cddf   ; su principio, en 0xCE81
	ld hl,00000h		;cde2   ; los datos, escritos por 0xCC8E
	ld e,000h		;cde5   ; bytes por linea
	ld a,c			;cde7   ; las lineas que se saltan
	and a			;cde8
	jr z,L_CDF1		;cde9
L_CDEB:
	and a			;cdeb
	adc hl,de		;cdec   ; add o sbc, lo que haya puesto 0xCD19
	dec a			;cdee
	jr nz,L_CDEB		;cdef
L_CDF1:
	ld a,(0e20ah)		;cdf1   ; del reves?
	bit 7,a		;cdf4
	jr z,L_CE09		;cdf6   ; si el bit 7 de p4 es 0
	push hl			;cdf8   ; empieza por la ultima linea
	ld b,008h		;cdf9
	ld a,000h		;cdfb   ; lineas menos una, escrito por 0xCC93
	ld hl,00000h		;cdfd
L_CE00:
	add hl,hl			;ce00   ; por el ancho
	rla			;ce01
	jr nc,L_CE05		;ce02
	add hl,de			;ce04
L_CE05:
	djnz L_CE00		;ce05
	pop de			;ce07
	add hl,de			;ce08
L_CE09:
	push hl			;ce09
	ld de,00000h		;ce0a   ; la linea x 21
	ld b,008h		;ce0d
	ld a,015h		;ce0f   ; 21 bytes por linea
	ld hl,00000h		;ce11
L_CE14:
	add hl,hl			;ce14
	rla			;ce15
	jr nc,L_CE19		;ce16
	add hl,de			;ce18
L_CE19:
	djnz L_CE14		;ce19
	ld bc,(0cf27h)		;ce1b   ; lo que se ve del bufer
	add hl,bc			;ce1f
	ld bc,00000h		;ce20   ; mas la columna
	add hl,bc			;ce23
	push hl			;ce24
	pop ix		;ce25
	pop hl			;ce27
	ld b,000h		;ce28   ; las lineas
L_CE2A:
	push bc			;ce2a
	ld de,0cf03h		;ce2b   ; la linea se prepara aparte
	jp linea_sin_correr		;ce2e   ; el salto lo escribe 0xCCDD: con o sin correr
linea_sin_correr:
	ld bc,00000h		;ce31   ; el ancho
	ldir		;ce34
	jp a_mezclar		;ce36   ; el salto lo escribe 0xCD12: del derecho o del reves
linea_anterior:
	ld bc,0ffffh		;ce39   ; dos lineas atras
	add hl,bc			;ce3c
a_mezclar:
	ex de,hl			;ce3d
	jp mezcla		;ce3e
linea_corrida:		; La mascara y el dibujo, con un byte mas cada uno
	ld bc,00000h		;ce41   ; media linea: la mascara
	ldir		;ce44
	ld a,000h		;ce46   ; lo que entra por la izquierda, sin tapar
	ld (de),a			;ce48
	inc de			;ce49
	ld c,000h		;ce4a   ; la otra media: el dibujo
	ldir		;ce4c
	ld a,0ffh		;ce4e   ; y su byte de mas
	ld (de),a			;ce50
	jp corre_la_linea		;ce51   ; el salto lo escribe 0xCD15
linea_anterior_corrida:
	ld bc,0ffffh		;ce54   ; lo escribe 0xCCA3
	add hl,bc			;ce57
corre_la_linea:
	ex de,hl			;ce58
	ld a,000h		;ce59   ; cuanto, escrito por 0xCCC5
	cp 002h		;ce5b   ; uno, dos o tres
	jr c,L_CE6E		;ce5d
	ex af,af'			;ce5f   ; cuatro puntos
	ld hl,0cf03h		;ce60   ; linea preparada
	xor a			;ce63
	ld b,000h		;ce64   ; lo escribe 0xCCF5
L_CE66:
	rrd		;ce66   ; medio byte a la derecha
	inc hl			;ce68
	djnz L_CE66		;ce69
	ex af,af'			;ce6b
	jr z,mezcla		;ce6c   ; y ya esta?
L_CE6E:
	ld b,002h		;ce6e   ; dos puntos
L_CE70:
	ld hl,0cf03h		;ce70   ; linea preparada
	ld a,000h		;ce73   ; lo escribe 0xCCF8
	and a			;ce75
L_CE76:
	rr (hl)		;ce76   ; uno
	inc hl			;ce78
	dec a			;ce79
	jr nz,L_CE76		;ce7a
	djnz L_CE70		;ce7c
mezcla:		; Lo que hay en el bufer, por la mascara, mas el dibujo
	push ix		;ce7e
	pop hl			;ce80
	ld iy,0cf03h		;ce81   ; la linea preparada, escrita por 0xCDDF
	ld b,000h		;ce85   ; el ancho que se ve
L_CE87:
	ld a,(iy+000h)		;ce87   ; la mascara del color, escrita por 0xCCF0: la misma o la siguiente
	and (iy+000h)		;ce8a   ; lo escribe 0xCCF0
	ld (0ce95h),a		;ce8d   ; el dibujo con su camiseta
	ld a,(hl)			;ce90   ; lo que hay
	and (iy+000h)		;ce91   ; por la mascara
	or 000h		;ce94   ; mas el dibujo
	ld (hl),a			;ce96
	inc iy		;ce97
	inc hl			;ce99
	djnz L_CE87		;ce9a
	ex de,hl			;ce9c
	ld c,015h		;ce9d   ; la linea de abajo del bufer
	add ix,bc		;ce9f
	pop bc			;cea1
	dec b			;cea2   ; las que quedan
	jp nz,L_CE2A		;cea3
	ret			;cea6
vuelca_campo:		; 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, desde la fila 1 y la columna 5
	ld hl,(0cf27h)		;cea7   ; lo que se ve
	ld (0cef1h),hl		;ceaa   ; cambia la instruccion de 0xCEF0
	ld de,00015h		;cead   ; 21 bytes por linea
	ld b,012h		;ceb0   ; 18 filas
	ld c,001h		;ceb2   ; la fila 1
L_CEB4:
	push bc			;ceb4
	di			;ceb5
	ld a,005h		;ceb6   ; la columna 5
	rlca			;ceb8   ; x 8
	rlca			;ceb9
	rlca			;ceba
	out (099h),a		;cebb   ; la direccion
	ld a,c			;cebd
	or 040h		;cebe
	out (099h),a		;cec0   ; y el alto, o el numero de registro
	ei			;cec2
	ld bc,(0cef1h)		;cec3   ; donde va por el bufer
	ld a,012h		;cec7   ; 18 caracteres
L_CEC9:
	ex af,af'			;cec9
	ld h,b			;ceca
	ld l,c			;cecb
	ld a,(hl)			;cecc   ; sus ocho lineas, seguidas
	out (098h),a		;cecd   ; a la VRAM
	add hl,de			;cecf
	ld a,(hl)			;ced0
	out (098h),a		;ced1   ; a la VRAM
	add hl,de			;ced3
	ld a,(hl)			;ced4
	out (098h),a		;ced5   ; a la VRAM
	add hl,de			;ced7
	ld a,(hl)			;ced8
	out (098h),a		;ced9   ; a la VRAM
	add hl,de			;cedb
	ld a,(hl)			;cedc
	out (098h),a		;cedd   ; a la VRAM
	add hl,de			;cedf
	ld a,(hl)			;cee0
	out (098h),a		;cee1   ; a la VRAM
	add hl,de			;cee3
	ld a,(hl)			;cee4
	out (098h),a		;cee5   ; a la VRAM
	add hl,de			;cee7
	ld a,(hl)			;cee8
	out (098h),a		;cee9   ; a la VRAM
	inc bc			;ceeb   ; el caracter de la derecha
	ex af,af'			;ceec
	dec a			;ceed
	jr nz,L_CEC9		;ceee
	ld hl,00000h		;cef0   ; la fila siguiente
	ld bc,000a8h		;cef3   ; ocho lineas
	add hl,bc			;cef6
	ld (0cef1h),hl		;cef7   ; cambia la instruccion de 0xCEF0
	pop bc			;cefa
	inc c			;cefb
	djnz L_CEB4		;cefc
	ret			;cefe

; ----------------------------------------------------------------------
; DATOS recuadro_visible: Primera y ultima linea y primera y ultima columna de
;   lo que se ve
;   0xceff..0xcf03  (4 bytes)
DATA_recuadro_visible:
	defb 000h,08fh,000h,011h	; ceff

; ----------------------------------------------------------------------
; DATOS linea_preparada: La linea del dibujo que se esta mezclando
;   0xcf03..0xcf23  (32 bytes)
DATA_linea_preparada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf13  ................

; ----------------------------------------------------------------------
; DATOS camara_linea
;   0xcf23..0xcf25  (2 bytes)
DATA_camara_linea:
	defw 00000h	; cf23

; ----------------------------------------------------------------------
; DATOS camara_columna
;   0xcf25..0xcf27  (2 bytes)
DATA_camara_columna:
	defw 00000h	; cf25

; ----------------------------------------------------------------------
; DATOS principio_visible: Donde empieza en el bufer lo que se ve
;   0xcf27..0xcf29  (2 bytes)
DATA_principio_visible:
	defw 00000h	; cf27

; ----------------------------------------------------------------------
; DATOS sin_escribir: Relleno
;   0xcf29..0xd069  (320 bytes)
DATA_sin_escribir:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfe9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cff9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d009  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d019  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d029  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d039  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d049  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d059  ................

; ----------------------------------------------------------------------
; DATOS lista_de_fichas: Las cien fichas que se ven: de donde sale cada una
;   (2) y si va hacia abajo o hacia arriba
;   0xd069..0xd195  (300 bytes)
DATA_lista_de_fichas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d069  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d078  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d087  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d096  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0a5  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0b4  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0c3  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0d2  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0e1  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0f0  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0ff  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d10e  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d11d  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d12c  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d13b  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d14a  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d159  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d168  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d177  ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d186  ...............

; ----------------------------------------------------------------------
; DATOS resto_dos: Un trozo de los mensajes del MS-DOS ("Bad command or file
;   name"), de lo que hubiera en la memoria del ordenador con el que lo
;   hicieron
;   0xd195..0xd1c4  (47 bytes)
DATA_resto_dos:
	defb 065h,063h,069h,066h,069h,063h,061h,074h,069h,06fh,06eh,024h,042h,061h,064h,020h,063h,06fh,06dh,06dh,061h,06eh,064h,020h,06fh,072h,020h,066h,069h,06ch,065h,020h,06eh,061h,06dh,065h,024h,050h,072h,06fh,067h,072h,061h,06dh,020h,074h,06fh	; d195  ecification$Bad command or file name$Program to

; ----------------------------------------------------------------------
; DATOS enlace_desarrollo: El enlace con ese otro ordenador: recibe memoria,
;   la manda y para el programa en un punto. Se comunica por los puertos 0 a
;   3. Nada lo llama
;   0xd1c4..0xd41c  (600 bytes)
DATA_enlace_desarrollo:
	defb 0c3h,013h,0d2h,0c3h,0fah,0d1h,0c3h,0f9h,0d1h,016h,040h,0dbh,002h,0aah,00fh,038h	; d1c4  ..........@....8
	defb 01ch,0dbh,000h,05fh,07ah,0d3h,002h,0eeh,081h,057h,07bh,0d6h,0b4h,0cah,074h,0d2h	; d1d4  ..._z....W{...t.
	defb 03dh,0cah,0f9h,0d2h,03dh,0cah,008h,0d3h,0feh,005h,0cah,0e8h,0d2h,07ah,032h,0ceh	; d1e4  =...=........z2.
	defb 0d1h,032h,03ah,0d2h,0c9h,0c9h,0f5h,03eh,0ffh,0d3h,001h,0d3h,001h,00ch,0d3h,003h	; d1f4  .2:....>........
	defb 0d3h,002h,03eh,03fh,0d3h,003h,03ch,032h,0ceh,0d1h,032h,03ah,0d2h,0f1h,0c9h,0cdh	; d204  ..>?..<2..2:....
	defb 0fah,0d1h,0f3h,022h,08ah,0d3h,0edh,073h,08eh,0d3h,0e1h,022h,08ch,0d3h,031h,08ah	; d214  ..."...s..."..1.
	defb 0d3h,0d5h,0c5h,0d9h,0e5h,0d5h,0c5h,0ddh,0e5h,0fdh,0e5h,0f5h,0edh,057h,067h,0edh	; d224  .............Wg.
	defb 05fh,06fh,0e5h,008h,0f5h,016h,040h,0cdh,051h,0d3h,07bh,0feh,0b4h,028h,02ch,0feh	; d234  _o....@.Q.{..(,.
	defb 0bah,0cah,0abh,0d2h,0feh,0b8h,0cah,095h,0d2h,0feh,0b9h,0cah,0a0h,0d2h,0feh,0b6h	; d244  ................
	defb 0cah,002h,0d3h,0feh,0b5h,020h,0e0h,0cdh,051h,0d3h,063h,0cdh,051h,0d3h,06bh,022h	; d254  ..... ..Q.c.Q.k"
	defb 0e3h,0d2h,021h,000h,0cdh,022h,0e1h,0d2h,0c3h,0c1h,0d2h,0cdh,07ah,0d2h,018h,0c7h	; d264  ..!.."......z...
	defb 0cdh,07ah,0d2h,0c3h,0f1h,0d1h,0cdh,051h,0d3h,063h,0cdh,051h,0d3h,06bh,0cdh,051h	; d274  .z.....Q.c.Q.k.Q
	defb 0d3h,043h,0cdh,051h,0d3h,04bh,0cdh,051h,0d3h,073h,023h,00bh,078h,0b1h,020h,0f6h	; d284  .C.Q.K.Q.s#.x. .
	defb 0c9h,021h,076h,0d3h,001h,01ah,000h,0cdh,01eh,0d3h,018h,09bh,021h,076h,0d3h,001h	; d294  .!v.........!v..
	defb 01ah,000h,0cdh,08ah,0d2h,018h,090h,0cdh,051h,0d3h,06bh,0cdh,051h,0d3h,063h,022h	; d2a4  ........Q.k.Q.c"
	defb 0e1h,0d2h,0cdh,051h,0d3h,06bh,0cdh,051h,0d3h,063h,022h,0e3h,0d2h,07ah,032h,03ah	; d2b4  ...Q.k.Q.c"..z2:
	defb 0d2h,032h,0ceh,0d1h,0f1h,008h,0e1h,07ch,0edh,047h,07dh,0edh,04fh,0f1h,0fdh,0e1h	; d2c4  .2.....|.G}.O...
	defb 0ddh,0e1h,0c1h,0d1h,0e1h,0d9h,0c1h,0d1h,0e1h,0edh,07bh,08eh,0d3h,000h,000h,000h	; d2d4  ..........{.....
	defb 000h,0c3h,016h,0d2h,0cdh,02fh,0d3h,07dh,0cdh,061h,0d3h,07ch,0cdh,061h,0d3h,0cdh	; d2e4  ...../.}.a.|.a..
	defb 041h,0d3h,0c3h,0f1h,0d1h,0cdh,051h,0d3h,063h,0cdh,051h,0d3h,06bh,0e9h,0cdh,00eh	; d2f4  A.....Q.c.Q.k...
	defb 0d3h,0c3h,03bh,0d2h,0cdh,00eh,0d3h,0c3h,0f1h,0d1h,0cdh,051h,0d3h,063h,0cdh,051h	; d304  ..;........Q.c.Q
	defb 0d3h,06bh,0cdh,051h,0d3h,043h,0cdh,051h,0d3h,04bh,0cdh,02fh,0d3h,07eh,0cdh,061h	; d314  .k.Q.C.Q.K./.~.a
	defb 0d3h,023h,00bh,078h,0b1h,020h,0f6h,0cdh,041h,0d3h,0c9h,0dbh,002h,0aah,00fh,038h	; d324  .#.x. ..A......8
	defb 0fah,03eh,0ffh,0d3h,001h,03ch,0d3h,001h,07ah,0eeh,041h,057h,0c9h,03eh,0ffh,0d3h	; d334  .>...<..z.AW.>..
	defb 001h,0d3h,001h,00dh,07ah,0eeh,040h,0d3h,002h,0eeh,080h,057h,0c9h,0dbh,002h,0aah	; d344  ....z.@....W....
	defb 00fh,038h,0fah,0dbh,000h,05fh,07ah,0d3h,002h,0eeh,081h,057h,0c9h,0d3h,000h,07ah	; d354  .8..._z....W...z
	defb 0d3h,002h,0eeh,081h,057h,0dbh,002h,0aah,00fh,030h,0fah,0c9h,000h,000h,025h,0d3h	; d364  ....W....0....%.
	defb 005h,0d3h,044h,000h,028h,000h,044h,08bh,014h,003h,028h,073h,0c0h,0f0h,0a2h,0f3h	; d374  ..D.(.D...(s....
	defb 0c8h,0fch,002h,000h,007h,040h,08dh,09eh,023h,09dh,0f9h,0fdh,000h,000h,000h,000h	; d384  .....@..#.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d394  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,00ch,000h,000h	; d3c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,000h,000h,000h,000h	; d3d4  ................
	defb 000h,000h,042h,041h,053h,049h,043h,020h,020h,020h,020h,020h,020h,000h,000h,000h	; d3e4  ..BASIC      ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d404  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d414  ........
