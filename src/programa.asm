; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - dibujos, biblioteca y dibujante de las pruebas (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08800


; ----------------------------------------------------------------------
; Lo que este listado usa de fuera: rutinas de los otros y variables que no estan en este fichero.
; ----------------------------------------------------------------------
pruebas:	equ 0x04000	; pruebas
de_nuevo:	equ 0x0400c	; pruebas
escribe:	equ 0x04eb9	; pruebas: Un texto con sus ordenes dentro: 1 y 2, letra normal y doble; 16, tinta; 17, papel; 18, brillo; 20, el color entero; 21, el de siempre; 31, fila y columna; 0, el final
escribe_aciertos:	equ 0x05fca	; pruebas

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lc104h:	equ 0x0c104

; ----------------------------------------------------------------------
; DATOS dibujos_campo_grande_2: El 40, desde su byte 44, y los que siguen
;   hasta el 50. Lo que falta delante, 0x87D0-0x87FF, no lo trae la cinta
;   0x8800..0x8ef2  (1778 bytes)

; ----------------------------------------------------------------------
; ===== LAS PRUEBAS: DIBUJOS, BIBLIOTECA Y DIBUJANTE =====
; El fichero skill2, que no se mueve. Delante, los dibujos; en 0xB98A, la biblioteca de la casa (la misma del partido, con algun nop de
; mas para el VDP) y el dibujante del campo; detras, el marco, que se muda a 0xDC9A al arrancar.
; ----------------------------------------------------------------------
DATA_dibujos_campo_grande_2:
	defb 002h,000h,000h,0ffh,0ffh,0f8h,03fh,0ffh,000h,000h,003h,000h,000h,0ffh,0ffh,0f8h	; 8800  ......?.........
	defb 07fh,0ffh,000h,000h,003h,000h,000h,0ffh,0ffh,0f8h,07fh,0ffh,000h,000h,007h,000h	; 8810  ................
	defb 000h,0ffh,0ffh,0f0h,043h,0ffh,000h,000h,007h,000h,000h,0ffh,0ffh,0f0h,001h,0ffh	; 8820  ....C...........
	defb 000h,000h,00eh,038h,000h,0ffh,0ffh,0e0h,001h,0ffh,000h,000h,00eh,07ch,000h,0ffh	; 8830  ...8.........|..
	defb 0ffh,0e0h,001h,0ffh,000h,000h,01ah,070h,000h,0ffh,0ffh,0c0h,001h,0ffh,000h,000h	; 8840  .......p........
	defb 037h,000h,000h,0ffh,0ffh,080h,007h,0ffh,000h,000h,073h,000h,000h,0ffh,0ffh,000h	; 8850  7.........s.....
	defb 01fh,0ffh,000h,000h,03fh,0e0h,000h,0ffh,0ffh,000h,007h,0f7h,000h,000h,07fh,0d8h	; 8860  ....?...........
	defb 008h,0ffh,0feh,000h,003h,0c3h,000h,001h,03fh,0ach,02ch,0ffh,0f8h,000h,000h,001h	; 8870  ........?.,.....
	defb 000h,006h,01dh,017h,0b8h,0ffh,0e0h,000h,000h,003h,000h,018h,008h,005h,040h,0ffh	; 8880  ..............@.
	defb 0c0h,000h,0e0h,007h,000h,020h,000h,000h,000h,0ffh,080h,007h,0f8h,03fh,000h,013h	; 8890  ..... .......?..
	defb 090h,000h,000h,0ffh,000h,007h,0ffh,0ffh,000h,0cdh,010h,000h,000h,0feh,000h,007h	; 88a0  ................
	defb 0ffh,0ffh,001h,0f1h,030h,000h,000h,0f0h,000h,007h,0ffh,0ffh,00fh,040h,0c0h,000h	; 88b0  ....0........@..
	defb 000h,0c0h,00eh,007h,0ffh,0ffh,00eh,000h,030h,000h,000h,080h,03ch,007h,0ffh,0ffh	; 88c0  ........0...<...
	defb 030h,003h,070h,000h,000h,000h,0f8h,007h,0ffh,0ffh,060h,007h,0c0h,000h,000h,007h	; 88d0  0.p.......`.....
	defb 0c0h,00fh,0ffh,0ffh,060h,016h,000h,000h,000h,00fh,080h,03fh,0ffh,0ffh,020h,020h	; 88e0  ....`......?..  
	defb 000h,000h,000h,00fh,081h,0ffh,0ffh,0ffh,000h,020h,000h,000h,000h,09fh,087h,0ffh	; 88f0  ......... ......
	defb 0ffh,0ffh,000h,020h,000h,000h,000h,0ffh,08fh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8900  ... ............
	defb 000h,0ffh,09fh,0ffh,0ffh,0ffh,018h,00ch,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8910  ................
	defb 0ffh,0ffh,0f8h,0ffh,000h,000h,000h,000h,007h,000h,0ffh,0ffh,0ffh,0ffh,0f0h,07fh	; 8920  ................
	defb 000h,000h,000h,000h,004h,000h,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,000h,000h,000h,000h	; 8930  ................
	defb 00eh,000h,0ffh,0ffh,0ffh,0ffh,0e0h,0ffh,000h,000h,000h,000h,014h,000h,0ffh,0ffh	; 8940  ................
	defb 0ffh,0ffh,001h,0fbh,000h,000h,000h,000h,0f0h,004h,0ffh,0ffh,0ffh,0fch,003h,0e1h	; 8950  ................
	defb 000h,000h,000h,003h,0c0h,014h,0ffh,0ffh,0ffh,0f8h,00fh,0c1h,000h,000h,000h,007h	; 8960  ................
	defb 080h,01ch,0ffh,0ffh,0ffh,0f0h,003h,0c1h,000h,000h,000h,00ah,030h,008h,0ffh,0ffh	; 8970  ............0...
	defb 0ffh,0c0h,001h,083h,000h,000h,000h,034h,078h,030h,0ffh,0ffh,0ffh,080h,003h,007h	; 8980  .......4x0......
	defb 000h,000h,000h,02ch,0e0h,0e0h,0ffh,0ffh,0feh,000h,000h,00fh,000h,000h,000h,066h	; 8990  ...,...........f
	defb 003h,0c0h,0ffh,0ffh,0e0h,000h,000h,01fh,000h,000h,01eh,07fh,057h,080h,0ffh,0ffh	; 89a0  ............W...
	defb 000h,000h,000h,03fh,000h,000h,0e0h,07fh,0aeh,000h,0c1h,0f8h,000h,000h,000h,07fh	; 89b0  ...?............
	defb 02eh,003h,000h,035h,050h,000h,080h,000h,000h,000h,001h,0ffh,02fh,0e7h,040h,02ah	; 89c0  ...5P......./.@*
	defb 000h,000h,000h,000h,000h,000h,00fh,0ffh,043h,0ffh,0ach,010h,000h,000h,000h,000h	; 89d0  ........C.......
	defb 000h,000h,0ffh,0ffh,0a0h,03eh,010h,040h,000h,000h,00ch,000h,000h,00fh,0ffh,0ffh	; 89e0  .....>.@........
	defb 0c0h,000h,040h,080h,000h,000h,01fh,000h,000h,01fh,0ffh,0ffh,000h,0d8h,0e9h,000h	; 89f0  ..@.............
	defb 000h,000h,03ch,000h,000h,03fh,0ffh,0ffh,003h,04fh,0f4h,000h,000h,000h,0f8h,000h	; 8a00  ..<..?...O......
	defb 000h,0ffh,0ffh,0ffh,003h,087h,080h,000h,000h,000h,0f8h,030h,003h,0ffh,0ffh,0ffh	; 8a10  ...........0....
	defb 000h,000h,000h,000h,000h,000h,0f8h,078h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8a20  .......x........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,00eh,000h,000h,000h,000h,000h,000h	; 8a30  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh	; 8a40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 8a50  ................
	defb 0ffh,0ffh,083h,0ffh,000h,000h,000h,000h,000h,07ch,000h,0ffh,0ffh,0ffh,0ffh,0fch	; 8a60  .........|......
	defb 000h,00fh,000h,000h,000h,000h,003h,0ffh,070h,0ffh,0ffh,0ffh,0ffh,030h,000h,007h	; 8a70  ........p....0..
	defb 000h,000h,000h,000h,0cfh,0c1h,050h,0ffh,0ffh,0ffh,0f8h,000h,000h,007h,000h,000h	; 8a80  ......P.........
	defb 000h,007h,0f3h,080h,010h,0ffh,0ffh,0fch,000h,000h,00eh,007h,000h,000h,003h,0f7h	; 8a90  ................
	defb 0efh,000h,000h,0ffh,0ffh,0f0h,000h,000h,003h,0efh,000h,000h,004h,03bh,0f6h,070h	; 8aa0  .............;.p
	defb 000h,0ffh,0ffh,0c0h,000h,000h,001h,0cfh,000h,000h,034h,003h,0feh,078h,030h,0e0h	; 8ab0  ..........4..x0.
	defb 07fh,000h,000h,000h,001h,087h,00eh,000h,0f4h,001h,0feh,0e0h,010h,0c0h,000h,000h	; 8ac0  ................
	defb 000h,000h,000h,007h,01dh,0fdh,0f0h,060h,0aeh,003h,070h,080h,000h,000h,000h,000h	; 8ad0  .......`..p.....
	defb 000h,007h,000h,0ffh,0e7h,081h,055h,0cdh,040h,080h,000h,000h,000h,000h,000h,00fh	; 8ae0  ......U.@.......
	defb 000h,01fh,092h,03ch,0cah,0aah,000h,0feh,000h,000h,000h,000h,000h,03fh,000h,000h	; 8af0  ...<.........?..
	defb 0f3h,0c0h,000h,050h,000h,0ffh,0e0h,000h,002h,000h,001h,0ffh,000h,000h,000h,000h	; 8b00  ...P............
	defb 000h,000h,000h,0ffh,0ffh,000h,03fh,0ffh,00fh,0ffh,008h,00ah,000h,000h,007h,000h	; 8b10  ......?.........
	defb 000h,0ffh,0ffh,0f0h,043h,0ffh,000h,000h,007h,000h,000h,0ffh,0ffh,0f0h,001h,0ffh	; 8b20  ....C...........
	defb 000h,000h,00eh,038h,000h,0ffh,0ffh,0e0h,001h,0ffh,000h,000h,00eh,07ch,000h,0ffh	; 8b30  ...8.........|..
	defb 0ffh,0e0h,001h,0ffh,000h,000h,01ah,070h,000h,0ffh,0ffh,0c0h,001h,0ffh,000h,000h	; 8b40  .......p........
	defb 037h,000h,000h,0ffh,0ffh,080h,007h,0ffh,000h,000h,073h,000h,000h,0ffh,0ffh,000h	; 8b50  7.........s.....
	defb 01fh,0ffh,000h,000h,03fh,0e0h,000h,0ffh,0ffh,000h,007h,0f7h,000h,000h,000h,000h	; 8b60  ....?...........
	defb 000h,000h,000h,000h,028h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8b70  ....(...........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0f8h,0ffh,0f1h,0ffh,005h,000h	; 8b80  ................
	defb 00ah,000h,0f0h,07fh,0e0h,0ffh,006h,000h,006h,000h,0f0h,07fh,0f0h,0ffh,003h,000h	; 8b90  ................
	defb 00ch,000h,0f8h,07fh,0e1h,0ffh,000h,000h,000h,000h,0f8h,0ffh,0f0h,0ffh,003h,000h	; 8ba0  ................
	defb 006h,000h,0f8h,07ch,030h,0ffh,003h,000h,006h,000h,0f8h,078h,010h,0ffh,001h,081h	; 8bb0  ...|0......x....
	defb 086h,000h,0fch,038h,010h,0ffh,001h,083h,0c6h,000h,0fch,030h,010h,0ffh,001h,0c3h	; 8bc0  ...8.......0....
	defb 0c6h,000h,0fch,018h,000h,0ffh,000h,0e1h,0ceh,000h,0feh,008h,000h,0ffh,000h,0f1h	; 8bd0  ................
	defb 09ch,000h,0feh,000h,000h,0ffh,000h,06ch,03ch,000h,0ffh,000h,001h,0ffh,000h,017h	; 8be0  .......l<.......
	defb 0f8h,000h,0ffh,080h,001h,0ffh,000h,00fh,0d8h,000h,0ffh,0c0h,003h,0ffh,000h,007h	; 8bf0  ................
	defb 050h,000h,0ffh,0e0h,007h,0ffh,000h,00fh,0b0h,000h,0ffh,0e0h,007h,0ffh,000h,007h	; 8c00  P...............
	defb 0f0h,000h,0ffh,0e0h,007h,0ffh,000h,00fh,0e0h,000h,0ffh,0e0h,00fh,0ffh,000h,007h	; 8c10  ................
	defb 0e0h,000h,0ffh,0f0h,00fh,0ffh,000h,007h,0e0h,000h,0ffh,0f0h,00fh,0ffh,000h,003h	; 8c20  ................
	defb 080h,000h,0ffh,0f0h,00fh,0ffh,000h,000h,020h,000h,0ffh,0f0h,007h,0ffh,000h,004h	; 8c30  ........ .......
	defb 030h,000h,0ffh,0f0h,003h,0ffh,000h,004h,018h,000h,0ffh,0f0h,001h,0ffh,000h,004h	; 8c40  0...............
	defb 004h,000h,0ffh,0e0h,001h,0ffh,000h,008h,048h,000h,0ffh,0e0h,000h,0ffh,000h,008h	; 8c50  ........H.......
	defb 0b3h,000h,0ffh,0e0h,000h,07fh,000h,00ch,08fh,080h,0ffh,0e0h,000h,00fh,000h,003h	; 8c60  ................
	defb 002h,0f0h,0ffh,0e0h,070h,003h,000h,00ch,000h,070h,0ffh,0e0h,03ch,001h,000h,00eh	; 8c70  ....p....p..<...
	defb 0c0h,00ch,0ffh,0e0h,01fh,000h,000h,003h,0e0h,006h,0ffh,0f0h,003h,0e0h,000h,000h	; 8c80  ................
	defb 068h,006h,0ffh,0fch,001h,0f0h,000h,000h,004h,004h,0ffh,0ffh,081h,0f0h,000h,000h	; 8c90  h...............
	defb 004h,000h,0ffh,0ffh,0e1h,0f9h,000h,000h,004h,000h,0ffh,0ffh,0f1h,0ffh,000h,000h	; 8ca0  ................
	defb 000h,000h,0ffh,0ffh,0f9h,0ffh,028h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 8cb0  ......(.........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,08fh,0ffh,01fh	; 8cc0  ................
	defb 000h,050h,000h,0a0h,0ffh,007h,0feh,00fh,000h,060h,000h,060h,0ffh,00fh,0feh,00fh	; 8cd0  .P.......`.`....
	defb 000h,030h,000h,0c0h,0ffh,087h,0feh,01fh,000h,000h,000h,000h,0ffh,00fh,0ffh,01fh	; 8ce0  .0..............
	defb 000h,060h,000h,0c0h,0ffh,00ch,03eh,01fh,000h,060h,000h,0c0h,0ffh,008h,01eh,01fh	; 8cf0  .`....>..`......
	defb 000h,061h,081h,080h,0ffh,008h,01ch,03fh,000h,063h,0c1h,080h,0ffh,008h,00ch,03fh	; 8d00  .a.....?.c.....?
	defb 000h,063h,0c3h,080h,0ffh,000h,018h,03fh,000h,073h,087h,000h,0ffh,000h,010h,07fh	; 8d10  .c.....?.s......
	defb 000h,039h,08fh,000h,0ffh,000h,000h,07fh,000h,03ch,036h,000h,0ffh,080h,000h,0ffh	; 8d20  .9.......<6.....
	defb 000h,01fh,0e8h,000h,0ffh,080h,001h,0ffh,000h,01bh,0f0h,000h,0ffh,0c0h,003h,0ffh	; 8d30  ................
	defb 000h,00ah,0e0h,000h,0ffh,0e0h,007h,0ffh,000h,00dh,0f0h,000h,0ffh,0e0h,007h,0ffh	; 8d40  ................
	defb 000h,00fh,0e0h,000h,0ffh,0e0h,007h,0ffh,000h,007h,0f0h,000h,0ffh,0f0h,007h,0ffh	; 8d50  ................
	defb 000h,007h,0e0h,000h,0ffh,0f0h,00fh,0ffh,000h,007h,0e0h,000h,0ffh,0f0h,00fh,0ffh	; 8d60  ................
	defb 000h,001h,0c0h,000h,0ffh,0f0h,00fh,0ffh,000h,004h,000h,000h,0ffh,0e0h,00fh,0ffh	; 8d70  ................
	defb 000h,00ch,020h,000h,0ffh,0c0h,00fh,0ffh,000h,018h,020h,000h,0ffh,080h,00fh,0ffh	; 8d80  .. ....... .....
	defb 000h,020h,020h,000h,0ffh,080h,007h,0ffh,000h,012h,010h,000h,0ffh,000h,007h,0ffh	; 8d90  .  .............
	defb 000h,0cdh,010h,000h,0feh,000h,007h,0ffh,001h,0f1h,030h,000h,0f0h,000h,007h,0ffh	; 8da0  ..........0.....
	defb 00fh,040h,0c0h,000h,0c0h,00eh,007h,0ffh,00eh,000h,030h,000h,080h,03ch,007h,0ffh	; 8db0  .@........0..<..
	defb 030h,003h,070h,000h,000h,0f8h,007h,0ffh,060h,007h,0c0h,000h,007h,0c0h,00fh,0ffh	; 8dc0  0.p.....`.......
	defb 060h,016h,000h,000h,00fh,080h,03fh,0ffh,020h,020h,000h,000h,00fh,081h,0ffh,0ffh	; 8dd0  `.....?.  ......
	defb 000h,020h,000h,000h,09fh,087h,0ffh,0ffh,000h,020h,000h,000h,0ffh,08fh,0ffh,0ffh	; 8de0  . ....... ......
	defb 000h,000h,000h,000h,0ffh,09fh,0ffh,0ffh,008h,008h,000h,000h,000h,000h,0feh,000h	; 8df0  ................
	defb 007h,0ffh,000h,000h,000h,000h,0f0h,000h,000h,0ffh,000h,000h,000h,000h,0e0h,000h	; 8e00  ................
	defb 000h,07fh,000h,000h,000h,000h,0f0h,000h,000h,0ffh,000h,000h,000h,000h,0feh,000h	; 8e10  ................
	defb 007h,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh	; 8e20  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,008h,006h,000h,000h,000h,0feh	; 8e30  ................
	defb 001h,0ffh,000h,000h,000h,0f0h,000h,03fh,000h,000h,000h,0e0h,000h,01fh,000h,000h	; 8e40  .......?........
	defb 000h,0f0h,000h,03fh,000h,000h,000h,0feh,001h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; 8e50  ...?............
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,008h,004h,000h,000h	; 8e60  ................
	defb 0f0h,00fh,000h,000h,0c0h,003h,000h,000h,0f0h,00fh,000h,000h,0ffh,0ffh,000h,000h	; 8e70  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,008h,002h	; 8e80  ................
	defb 000h,0c3h,000h,081h,000h,0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 8e90  ................
	defb 008h,00ah,000h,000h,000h,000h,000h,0ffh,0b7h,0f1h,0bah,0ffh,000h,000h,000h,000h	; 8ea0  ................
	defb 000h,0fah,082h,000h,004h,03fh,000h,000h,000h,000h,000h,0f0h,000h,000h,000h,007h	; 8eb0  .....?..........
	defb 000h,000h,000h,000h,000h,0c0h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,0f4h	; 8ec0  ................
	defb 000h,000h,010h,02fh,000h,000h,000h,000h,000h,0fah,0cbh,085h,0adh,07fh,000h,000h	; 8ed0  .../............
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 8ee0  ................
	defb 0ffh,0ffh	; 8ef0

; ----------------------------------------------------------------------
; DATOS fichas: 40 fichas de 16 x 16 puntos de los dos campos
;   0x8ef2..0x93f2  (1280 bytes)
DATA_fichas:
	defb 07fh,0ffh,0ffh,0feh,0fbh,077h,0ffh,07fh,0feh,0ddh,0ffh,0ffh,0dfh,0ffh,0afh,0ffh	; 8ef2  .....w..........
	defb 0cfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0efh,0dfh,0f7h,0ffh,07fh,0f5h,0feh,0fch,0ffh	; 8f02  ................
	defb 07bh,0b7h,0bdh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0efh,0f7h,0ffh	; 8f12  {...............
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,06fh,0deh,0bfh,0bfh,07fh,0ffh,0ffh	; 8f22  .........o......
	defb 066h,0f7h,06fh,0feh,06fh,0ffh,06eh,0fdh,06fh,07fh,06fh,0ffh,06fh,07fh,06fh,0ffh	; 8f32  f.o.o.n.o.o.o.o.
	defb 067h,0ffh,06fh,0edh,06fh,0d7h,06fh,0efh,06fh,0bfh,06fh,0ffh,06bh,0ffh,06fh,0efh	; 8f42  g.o.o.o.o.o.k.o.
	defb 0bdh,057h,0f7h,0bfh,0fbh,0feh,0afh,07dh,0bfh,0efh,072h,0deh,0dfh,06fh,0f9h,0fbh	; 8f52  .W.....}..r..o..
	defb 0ffh,0f7h,0dbh,06bh,0f7h,0feh,0fdh,0fbh,0afh,0bfh,0bfh,077h,0f7h,0bdh,0cah,0e7h	; 8f62  ...k.......w....
	defb 0ddh,06dh,0aeh,0dfh,03fh,0fbh,057h,0efh,0ebh,0dfh,07fh,07bh,0ffh,0f5h,0efh,0ffh	; 8f72  .m..?.W....{....
	defb 03eh,0fdh,05bh,0efh,0bdh,0bfh,0ffh,057h,039h,0bdh,075h,06fh,0dbh,0ffh,0ffh,0beh	; 8f82  >.[....W9.uo....
	defb 06bh,075h,066h,0bbh,06ch,0ffh,06dh,05fh,06fh,0afh,06dh,0fdh,06fh,0ffh,06fh,0bfh	; 8f92  kuf.l.m_o.m.o.o.
	defb 06ch,0fbh,06dh,06fh,066h,0f6h,06fh,0fdh,06ch,0e6h,06dh,0d5h,067h,06fh,06fh,0feh	; 8fa2  l.mof.o.l.m.goo.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,00bh,0ffh,00fh,004h	; 8fb2  ................
	defb 00fh,006h,00dh,0c3h,00ch,070h,00ch,03ch,00ch,0c7h,00dh,083h,00ch,00dh,00ch,0c1h	; 8fc2  .....p.<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,004h	; 8fd2  ................
	defb 018h,01ch,024h,033h,0c1h,0c0h,033h,003h,01ch,01ch,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8fe2  ..$3..3.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0f0h,0ffh,0f0h,008h,0f0h	; 8ff2  ................
	defb 0c5h,0b0h,033h,030h,00eh,030h,02ch,030h,0f9h,0b0h,0f7h,030h,0ech,030h,023h,030h	; 9002  ..30.0,0...0.0#0
	defb 0edh,07dh,0edh,09dh,0edh,0d1h,0adh,03dh,0edh,0f5h,0ech,04dh,0edh,025h,0edh,0fdh	; 9012  .}.....=...M.%..
	defb 0ech,07dh,0edh,095h,0edh,0cdh,06dh,035h,0edh,0f9h,0edh,075h,0edh,08dh,0edh,0cdh	; 9022  .}....m5...u....
	defb 0d3h,0e7h,03dh,0d3h,07ch,03ch,07eh,0fdh,0b9h,03bh,0c7h,0c7h,0d3h,0efh,03bh,0d3h	; 9032  ..=.|<~..;....;.
	defb 07eh,03eh,0bdh,0cdh,0cbh,0f3h,0d3h,0cch,03ch,0beh,07fh,07fh,03ch,0deh,0cbh,0cdh	; 9042  ~>......<...<...
	defb 013h,0b7h,0d3h,037h,054h,0b7h,0d7h,0b7h,013h,037h,0d4h,0b6h,0d7h,037h,093h,0b7h	; 9052  ...7T....7...7..
	defb 013h,0b5h,0d3h,032h,054h,0b7h,0d7h,0b7h,013h,0b7h,0d4h,0b7h,0d7h,0b7h,093h,0b7h	; 9062  ...2T...........
	defb 0cdh,0d3h,0edh,0b3h,0adh,07fh,0edh,0ffh,0edh,0ffh,0edh,0ffh,000h,000h,0ffh,0ffh	; 9072  ................
	defb 0bdh,057h,0f7h,0bfh,0fbh,0feh,0afh,07dh,0bfh,0efh,072h,0deh,0dfh,06fh,0f9h,0fbh	; 9082  .W.....}..r..o..
	defb 038h,0e3h,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh	; 9092  8...............
	defb 0ddh,06dh,0aeh,0dfh,03fh,0fbh,057h,0efh,0ebh,0dfh,07fh,07bh,0ffh,0f5h,0efh,0ffh	; 90a2  .m..?.W....{....
	defb 0f2h,0b7h,0f7h,0b7h,0fbh,0b7h,0fdh,0b7h,0ffh,0b7h,0ffh,033h,000h,000h,0ffh,0ffh	; 90b2  ...........3....
	defb 0bdh,057h,0f7h,0bfh,0fbh,0feh,0afh,07dh,0bfh,0efh,072h,0deh,0dfh,06fh,0f9h,0fbh	; 90c2  .W.....}..r..o..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90e2  ................
	defb 0cfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0fbh,0ffh,0f7h,0f5h,0ffh,0ffh,0ffh	; 90f2  ................
	defb 0aeh,05dh,0cdh,0eeh,07fh,0ffh,0f7h,0d7h,0fbh,0ebh,0dbh,0bfh,0bfh,0ffh,0ffh,06fh	; 9102  .].............o
	defb 0ffh,0feh,0ffh,0ffh,077h,0ffh,0dfh,0feh,0afh,0fdh,0fbh,0deh,0efh,0bfh,0ffh,0ffh	; 9112  ....w...........
	defb 06dh,0d9h,0dfh,07fh,0fbh,0afh,0efh,0fdh,0dfh,0feh,07bh,0ebh,0f5h,075h,0ffh,0fbh	; 9122  m.........{..u..
	defb 000h,000h,0ffh,0ffh,040h,000h,05fh,0ffh,05eh,0ffh,05fh,0ffh,05dh,0ffh,05fh,07bh	; 9132  ....@._.^._.]._{
	defb 05dh,0f7h,05fh,0ffh,04dh,0b3h,05bh,0f7h,05fh,07fh,05dh,0eeh,05bh,0ebh,04fh,07fh	; 9142  ]._.M.[._.].[.O.
	defb 000h,000h,0ffh,0ffh,000h,002h,0f7h,0fah,0ffh,0aah,0dfh,07ah,0ffh,0bah,0fbh,0eah	; 9152  ...........z....
	defb 0afh,0fah,0f7h,0fah,076h,0eah,06dh,072h,0f9h,0fah,0bah,0bah,0dfh,05ah,0dbh,0fah	; 9162  ....v.mr.....Z..
	defb 05fh,0feh,04fh,0ffh,05eh,0fdh,05fh,0ffh,05fh,0efh,05fh,0ffh,040h,000h,07fh,0ffh	; 9172  _.O.^._._._.@...
	defb 000h,000h,0aeh,0fah,0cdh,07dh,07fh,0efh,0f7h,0bdh,0fbh,07eh,0dbh,0fbh,0bfh,065h	; 9182  .....}.....~...e
	defb 0f7h,0eah,0ffh,0fah,0fdh,0fah,0ffh,0eah,0ffh,0fah,06fh,0fah,000h,002h,0ffh,0feh	; 9192  ..........o.....
	defb 000h,000h,0bdh,077h,0f7h,0afh,0fbh,0fbh,0afh,07eh,0bfh,0edh,072h,0ddh,0dfh,07fh	; 91a2  ...w.....~..r...
	defb 059h,0fbh,04fh,0ffh,05eh,0ffh,05fh,0ffh,05fh,0efh,05fh,0f7h,05fh,07fh,055h,0feh	; 91b2  Y.O.^._._._._.U.
	defb 05fh,0ffh,04eh,0d9h,04dh,07fh,05fh,0afh,057h,0fdh,05bh,0feh,05bh,0ebh,05fh,075h	; 91c2  _.N.M._.W.[.[._u
	defb 0fbh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,06fh,000h,000h,0ffh,0ffh	; 91d2  ...........o....
	defb 000h,000h,09dh,0bdh,0beh,0f7h,0fdh,0fbh,077h,0afh,05bh,0bfh,0ffh,072h,0dbh,0dfh	; 91e2  ........w.[..r..
	defb 0ffh,07fh,000h,000h,0fdh,0f5h,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0feh,06fh,07fh	; 91f2  ..............o.
	defb 0dfh,0bfh,05dh,06dh,0eeh,0dfh,0ffh,0fbh,0d7h,0efh,0ebh,0dfh,0bfh,07bh,0ffh,0f5h	; 9202  ..]m.........{..
	defb 07fh,0fah,0f7h,0fah,0ffh,0fah,0ffh,07ah,0ffh,0bah,0fbh,0fah,0afh,0f2h,0ffh,0fah	; 9212  .......z........
	defb 07fh,0bah,0b5h,07ah,0dfh,0dah,07bh,0f2h,07fh,06ah,0f6h,0eah,0dbh,0fah,0ffh,0dah	; 9222  ...z..{..j......
	defb 0ffh,0ffh,0feh,0ffh,077h,0f7h,0dfh,0bfh,0afh,0dfh,0fbh,0f8h,000h,007h,0ffh,0fdh	; 9232  ....w...........
	defb 000h,007h,0dfh,078h,0fbh,0afh,0eeh,0fdh,0dfh,0feh,07eh,0ebh,0f5h,075h,0ffh,0ffh	; 9242  ...x......~..u..
	defb 0ffh,0ffh,0ffh,0ffh,0deh,0ffh,0bfh,0dfh,0ffh,0bdh,0ffh,0dfh,000h,000h,0ffh,0ffh	; 9252  ................
	defb 000h,000h,04fh,0feh,0b0h,0fbh,0cfh,00fh,070h,0f0h,0bbh,00fh,0f7h,0f0h,0bfh,05eh	; 9262  ..O.....p......^
	defb 0feh,0ffh,0fbh,0ffh,0f7h,0feh,0ffh,0ddh,0dfh,0ffh,0ffh,07fh,000h,000h,0ffh,0ffh	; 9272  ................
	defb 000h,000h,0edh,0f2h,0dfh,00dh,0f0h,0f2h,00fh,00fh,0f0h,0fch,00eh,0dbh,0fdh,06fh	; 9282  ...............o
	defb 059h,0fbh,04fh,0ffh,05eh,0ffh,05fh,0ffh,05fh,0efh,05fh,0f7h,040h,000h,07fh,0ffh	; 9292  Y.O.^._._._.@...
	defb 040h,000h,04eh,0d9h,04dh,07fh,05fh,0afh,057h,0fdh,05bh,0feh,05bh,0ebh,05fh,075h	; 92a2  @.N.M._.W.[.[._u
	defb 07fh,0fah,0f7h,0fah,0ffh,0fah,0ffh,07ah,0ffh,0bah,0fbh,0fah,000h,002h,0ffh,0feh	; 92b2  .......z........
	defb 000h,002h,0b5h,07ah,0dfh,0dah,07bh,0f2h,07fh,06ah,0f6h,0eah,0dbh,0fah,0ffh,0dah	; 92c2  ...z..{..j......
	defb 0ffh,0ffh,0ffh,0fdh,07fh,077h,0ffh,0dfh,0fbh,0afh,0f7h,0fbh,0ffh,0efh,0ffh,0ffh	; 92d2  .....w..........
	defb 0ebh,06fh,0f7h,0ffh,0ffh,0f0h,0bch,00fh,073h,0f0h,0cch,00eh,033h,0fbh,0cfh,0b5h	; 92e2  .o......s...3...
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,06fh,0deh,0bfh,0bfh,07fh,0ffh,0ffh	; 92f2  .........o......
	defb 075h,07bh,0fah,0efh,03fh,0edh,0c0h,0f7h,03fh,00fh,0c0h,0f3h,0ffh,00ch,0a7h,0f3h	; 9302  u{..?...?.......
	defb 0ffh,0f9h,0feh,0e6h,0fdh,0e9h,0bfh,0d7h,0ffh,0afh,0fbh,05dh,0feh,0bfh,0feh,07fh	; 9312  ...........]....
	defb 05dh,055h,0bah,0fbh,0eah,0bfh,07ah,0eeh,0f5h,0ddh,0abh,07eh,06bh,0b4h,0e9h,0ffh	; 9322  ]U....z....~k...
	defb 0eah,0ffh,0d7h,0fbh,0d7h,0d7h,0d7h,0ffh,0d6h,0fbh,0d7h,0ffh,010h,000h,0ffh,0ffh	; 9332  ................
	defb 090h,000h,0d7h,0efh,0d7h,0bfh,0d6h,0fdh,0d7h,073h,0d7h,0ffh,0eah,0edh,06bh,0d7h	; 9342  .........s....k.
	defb 09fh,0ffh,06fh,07fh,097h,0bfh,0ebh,0ffh,0f5h,0f7h,0fah,0ffh,0fdh,07fh,0fdh,07fh	; 9352  ..o.............
	defb 0aeh,0b5h,0dah,0bbh,0ffh,05eh,0bdh,057h,073h,0afh,0ffh,02fh,0edh,0d5h,0feh,0d3h	; 9362  .....^.Ws../....
	defb 0ffh,0d7h,0ffh,0d7h,0efh,0ebh,0ffh,0ebh,0feh,0ebh,0ffh,0ebh,000h,008h,0ffh,0ffh	; 9372  ................
	defb 000h,008h,0efh,0ebh,0feh,0ebh,0bdh,06bh,0feh,0eah,0f7h,0d7h,0e6h,0d7h,07dh,0d7h	; 9382  .......k......}.
	defb 0ffh,0ffh,0ffh,0fdh,0fbh,0ffh,0ffh,0ffh,0ffh,06fh,0deh,0bfh,0bfh,07fh,0ffh,0ffh	; 9392  .........o......
	defb 0ddh,06dh,0aeh,0dfh,03fh,0fbh,057h,0efh,0ebh,0deh,07fh,07bh,0fbh,0f5h,0efh,0ffh	; 93a2  .m..?.W....{....
	defb 07bh,0b7h,0bdh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0efh,0f7h,0ffh	; 93b2  {...............
	defb 0bdh,057h,0f7h,0bfh,0fbh,0feh,0afh,07dh,0bfh,0efh,072h,0deh,0dfh,06fh,0fbh,0fbh	; 93c2  .W.....}..r..o..
	defb 0d3h,0e7h,0bdh,0d3h,07ch,03ch,0feh,0fdh,03fh,0fbh,0c7h,0f7h,0d3h,0efh,0b3h,0e7h	; 93d2  ....|<..?.......
	defb 07fh,0ceh,03fh,0cdh,0cfh,0fbh,0dfh,0fch,0bfh,03eh,07eh,07fh,03ch,0deh,0cbh,0cdh	; 93e2  ..?......>~.<...

; ----------------------------------------------------------------------
; DATOS tabla_avisos: Donde empieza cada dibujo de los lados
;   0x93f2..0x93fe  (12 bytes)
DATA_tabla_avisos:
	defw 00000h,00082h,00104h,00146h,00188h,001cah	; 93f2

; ----------------------------------------------------------------------
; DATOS dibujos_avisos: 0, el balon (hay que tocarlo ya); 1, el angulo; 2, el
;   reloj de arena; 3 y 4, las flechas a la izquierda y a la derecha: lineas,
;   bytes de ancho y puntos
;   0x93fe..0x95c8  (458 bytes)
DATA_dibujos_avisos:
	defb 020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f8h,000h,000h,07fh	; 93fe   ...............
	defb 0feh,000h,001h,087h,087h,080h,002h,01fh,001h,0c0h,004h,01fh,0c7h,0a0h,00ah,07fh	; 940e  ................
	defb 0e7h,080h,017h,0ffh,0ffh,0c8h,013h,0ffh,0f7h,0d8h,021h,0ffh,0f3h,0fch,022h,0ffh	; 941e  ..........!...".
	defb 0e3h,0fch,041h,0ffh,0e0h,0feh,020h,0ffh,0e0h,07eh,040h,07fh,0c0h,03eh,000h,067h	; 942e  ..A... ..~@..>.g
	defb 0e6h,06eh,046h,0e0h,03fh,0c2h,003h,0c0h,03fh,0c2h,041h,0f8h,07fh,0e2h,022h,0fch	; 943e  .nF.?...?.A...".
	defb 0ffh,0e4h,021h,05ch,0ffh,0c4h,000h,0afh,0ffh,0a8h,010h,015h,0ffh,018h,000h,008h	; 944e  ..!\............
	defb 0beh,090h,000h,014h,055h,020h,002h,000h,008h,000h,001h,040h,014h,080h,000h,028h	; 945e  ....U .....@...(
	defb 00ah,000h,000h,005h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 946e  ....P...........
	defb 000h,000h,020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0c0h,000h	; 947e  .. .............
	defb 000h,0e0h,03ch,000h,003h,000h,003h,000h,00ch,000h,000h,0c0h,008h,000h,000h,000h	; 948e  ..<.............
	defb 010h,000h,000h,060h,020h,000h,000h,090h,020h,078h,0fch,090h,040h,0cch,0cch,060h	; 949e  ...` ... x..@..`
	defb 040h,00ch,00ch,008h,040h,00ch,00ch,004h,080h,00ch,00ch,004h,080h,018h,018h,004h	; 94ae  @...@...........
	defb 080h,030h,030h,004h,000h,060h,030h,004h,080h,0c0h,060h,004h,080h,0c0h,060h,004h	; 94be  .00..`0...`...`.
	defb 040h,0c0h,0c0h,004h,040h,0c0h,0c0h,008h,020h,0cch,0c0h,008h,020h,0fch,0c0h,010h	; 94ce  @...@... ... ...
	defb 010h,000h,000h,030h,008h,040h,000h,040h,004h,0c0h,000h,0c0h,003h,0c0h,003h,000h	; 94de  ...0.@.@........
	defb 003h,0c0h,01ch,000h,007h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94ee  ................
	defb 000h,000h,000h,000h,020h,002h,000h,000h,000h,000h,0dfh,07ch,000h,000h,0c5h,0fch	; 94fe  .... ......|....
	defb 083h,0ech,083h,0ech,087h,0fch,047h,0d8h,047h,0b8h,023h,0f0h,033h,0f0h,019h,0e0h	; 950e  ......G.G.#.3...
	defb 025h,090h,035h,090h,023h,020h,013h,010h,025h,0b0h,02bh,0d0h,013h,0e0h,027h,0f0h	; 951e  %.5.# ..%.+...'.
	defb 027h,0f0h,04fh,0b8h,04fh,0d8h,0c7h,0fch,083h,0ech,0c1h,0ech,0aah,0fch,000h,000h	; 952e  '.O.O...........
	defb 0aeh,0fch,000h,000h,000h,000h,020h,002h,000h,040h,000h,0c0h,000h,0c0h,001h,0c0h	; 953e  ...... ..@......
	defb 001h,0c0h,003h,0c0h,003h,0c0h,007h,0c0h,007h,0c0h,00fh,0fch,00fh,0fch,01fh,0fch	; 954e  ................
	defb 01fh,0fch,03fh,0fch,03fh,0fch,07fh,0fch,07fh,0fch,03fh,0fch,03fh,0fch,01fh,0fch	; 955e  ..?.?.....?.?...
	defb 01fh,0fch,00fh,0fch,00fh,0fch,007h,0c0h,007h,0c0h,003h,0c0h,003h,0c0h,001h,0c0h	; 956e  ................
	defb 001h,0c0h,000h,0c0h,000h,0c0h,000h,040h,020h,002h,002h,000h,003h,000h,003h,000h	; 957e  .......@ .......
	defb 003h,080h,003h,080h,003h,0c0h,003h,0c0h,003h,0e0h,003h,0e0h,03fh,0f0h,03fh,0f0h	; 958e  ............?.?.
	defb 03fh,0f8h,03fh,0f8h,03fh,0fch,03fh,0fch,03fh,0feh,03fh,0feh,03fh,0fch,03fh,0fch	; 959e  ?.?.?.?.?.?.?.?.
	defb 03fh,0f8h,03fh,0f8h,03fh,0f0h,03fh,0f0h,003h,0e0h,003h,0e0h,003h,0c0h,003h,0c0h	; 95ae  ?.?.?.?.........
	defb 003h,080h,003h,080h,003h,000h,003h,000h,002h,000h	; 95be  ..........

; ----------------------------------------------------------------------
; DATOS sonido_toque: El toque de balon. Dos bytes por paso: volumen, tono o
;   ruido y tono; acaba en 0xFF
;   0x95c8..0x95d5  (13 bytes)
DATA_sonido_toque:
	defb 0f7h,0e8h	; 95c8
	defb 0c3h,0f2h	; 95ca
	defb 093h,0fch	; 95cc
	defb 064h,006h	; 95ce
	defb 034h,010h	; 95d0
	defb 004h,01ah	; 95d2
	defb 0ffh	; 95d4

; ----------------------------------------------------------------------
; DATOS sonido_tecla: Redefinir una tecla, y el cono que cae
;   0x95d5..0x95e6  (17 bytes)
DATA_sonido_tecla:
	defb 0f0h,032h	; 95d5
	defb 0f0h,04bh	; 95d7
	defb 0f0h,064h	; 95d9
	defb 0f0h,07dh	; 95db
	defb 0f0h,096h	; 95dd
	defb 0f0h,0afh	; 95df
	defb 0f0h,0c8h	; 95e1
	defb 0f0h,0e1h	; 95e3
	defb 0ffh	; 95e5

; ----------------------------------------------------------------------
; DATOS sin_uso_95e6: Otro sonido: no lo pide nadie. Es el de la entrada al
;   suelo del partido
;   0x95e6..0x95fc  (22 bytes)
DATA_sin_uso_95e6:
	defb 044h,0c8h	; 95e6
	defb 055h,090h	; 95e8
	defb 066h,058h	; 95ea
	defb 077h,020h	; 95ec
	defb 087h,0e8h	; 95ee
	defb 094h,0b0h	; 95f0
	defb 0a5h,078h	; 95f2
	defb 0b6h,040h	; 95f4
	defb 0c7h,008h	; 95f6
	defb 0d7h,0d0h	; 95f8
	defb 0ech,098h	; 95fa

; ----------------------------------------------------------------------
; DATOS sonido_fuerza: La fuerza que sube: el tono lo cambia 0x563E
;   0x95fc..0x95ff  (3 bytes)
DATA_sonido_fuerza:
	defb 0f0h,065h	; 95fc
	defb 0ffh	; 95fe

; ----------------------------------------------------------------------
; DATOS sonido_apuntar: Girar la flecha, las vidas, los intentos y los puntos
;   0x95ff..0x9604  (5 bytes)
DATA_sonido_apuntar:
	defb 0f1h,0f4h	; 95ff
	defb 0fbh,0b8h	; 9601
	defb 0ffh	; 9603

; ----------------------------------------------------------------------
; DATOS sonido_parada: El balon en las manos del portero
;   0x9604..0x9613  (15 bytes)
DATA_sonido_parada:
	defb 0a1h,02ch	; 9604
	defb 0b1h,090h	; 9606
	defb 0c1h,0f4h	; 9608
	defb 0d2h,058h	; 960a
	defb 0e2h,0bch	; 960c
	defb 0f3h,020h	; 960e
	defb 0f3h,084h	; 9610
	defb 0ffh	; 9612

; ----------------------------------------------------------------------
; DATOS sonido_tiro: El tiro del penalti
;   0x9613..0x9634  (33 bytes)
DATA_sonido_tiro:
	defb 004h,064h	; 9613
	defb 014h,06eh	; 9615
	defb 024h,078h	; 9617
	defb 034h,082h	; 9619
	defb 044h,08ch	; 961b
	defb 054h,096h	; 961d
	defb 064h,0a0h	; 961f
	defb 074h,0aah	; 9621
	defb 084h,0b4h	; 9623
	defb 094h,0beh	; 9625
	defb 0a4h,0c8h	; 9627
	defb 0b4h,0d2h	; 9629
	defb 0c4h,0dch	; 962b
	defb 0d4h,0e6h	; 962d
	defb 0e4h,0f0h	; 962f
	defb 0f4h,0fah	; 9631
	defb 0ffh	; 9633

; ----------------------------------------------------------------------
; DATOS sin_uso_9634: Un sonido sin pedir
;   0x9634..0x9661  (45 bytes)
DATA_sin_uso_9634:
	defb 0a7h,020h	; 9634
	defb 0b6h,0bch	; 9636
	defb 0c6h,058h	; 9638
	defb 0d5h,0f4h	; 963a
	defb 0e5h,090h	; 963c
	defb 0f5h,02ch	; 963e
	defb 0d5h,02ch	; 9640
	defb 0b5h,02ch	; 9642
	defb 095h,02ch	; 9644
	defb 075h,02ch	; 9646
	defb 055h,02ch	; 9648
	defb 035h,02ch	; 964a
	defb 0f7h,0d0h	; 964c
	defb 0f7h,0d0h	; 964e
	defb 0f7h,0d0h	; 9650
	defb 0f7h,0d0h	; 9652
	defb 0f7h,0d0h	; 9654
	defb 0f7h,0d0h	; 9656
	defb 0f7h,0d0h	; 9658
	defb 0f7h,0d0h	; 965a
	defb 0f7h,0d0h	; 965c
	defb 0f7h,0d0h	; 965e
	defb 0ffh	; 9660

; ----------------------------------------------------------------------
; DATOS sonido_silbato
;   0x9661..0x968e  (45 bytes)
DATA_sonido_silbato:
	defb 0f0h,026h,050h,03ch	; 9661
	defb 0f0h,026h,050h,03ch	; 9665
	defb 0f0h,026h,050h,03ch	; 9669
	defb 0f0h,026h,050h,03ch	; 966d
	defb 0f0h,026h,050h,03ch	; 9671
	defb 0f0h,026h,050h,03ch	; 9675
	defb 0f0h,026h,050h,03ch	; 9679
	defb 0f0h,026h,050h,03ch	; 967d
	defb 0f0h,026h,050h,03ch	; 9681
	defb 0f0h,026h,050h,03ch	; 9685
	defb 0f0h,026h,050h,03ch	; 9689
	defb 0ffh	; 968d

; ----------------------------------------------------------------------
; DATOS sonido_golpe: El balon golpeado
;   0x968e..0x969d  (15 bytes)
DATA_sonido_golpe:
	defb 0f4h,0c8h	; 968e
	defb 0e5h,05eh	; 9690
	defb 0d5h,0f4h	; 9692
	defb 0c6h,08ah	; 9694
	defb 0b7h,020h	; 9696
	defb 0a7h,0b6h	; 9698
	defb 094h,04ch	; 969a
	defb 0ffh	; 969c

; ----------------------------------------------------------------------
; DATOS sonido_superada: El rugido de prueba superada y de gol
;   0x969d..0x9730  (147 bytes)
DATA_sonido_superada:
	defb 085h,0f4h,095h,0feh,0a6h,008h,0b6h,012h,0c6h,01ch,0d6h,026h,0e6h,030h,0f6h,03ah	; 969d  ...........&.0.:
	defb 0e6h,030h,0d6h,026h,0c6h,01ch,0b6h,012h,0a6h,008h,095h,0feh,0a6h,008h,0b6h,012h	; 96ad  .0.&............
	defb 0c6h,01ch,0d6h,026h,0e6h,030h,0f6h,03ah,0e6h,030h,0d6h,026h,0c6h,01ch,0b6h,012h	; 96bd  ...&.0.:.0.&....
	defb 0a6h,008h,095h,0feh,0a6h,008h,0b6h,012h,0c6h,01ch,0d6h,026h,0e6h,030h,0f6h,03ah	; 96cd  ...........&.0.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 96dd  .:.:.:.:.:.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 96ed  .:.:.:.:.:.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah,0f6h,03ah	; 96fd  .:.:.:.:.:.:.:.:
	defb 0f6h,03ah,0f6h,03ah,0e6h,044h,0d6h,04eh,0c6h,058h,0b6h,062h,0a6h,06ch,096h,076h	; 970d  .:.:.D.N.X.b.l.v
	defb 086h,080h,076h,08ah,066h,094h,056h,09eh,046h,0a8h,036h,0b2h,026h,0bch,016h,0c6h	; 971d  ..v.f.V.F.6.&...
	defb 006h,0d0h,0ffh	; 972d

; ----------------------------------------------------------------------
; DATOS mandos_a_pose: Que pose pide cada combinacion de mandos: sin nada, 0;
;   arriba, 3; abajo, 1...
;   0x9730..0x9750  (32 bytes)
DATA_mandos_a_pose:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9730  ................
	defb 003h,001h,007h,003h,000h,001h,007h,000h,000h,001h,007h,000h,003h,001h,007h,003h	; 9740  ................

; ----------------------------------------------------------------------
; DATOS tabla_poses: Las catorce poses del control de balon
;   0x9750..0x976c  (28 bytes)
DATA_tabla_poses:
	defw 09770h,097a6h,097dch,0981ah,09858h,09858h,0989eh	; 9750
	defw 0989eh,098e4h,098e4h,098e4h,098e4h,098e4h,0991ah	; 975e

; ----------------------------------------------------------------------
; DATOS resto_976c: Dos punteros mas a la ultima pose
;   0x976c..0x9770  (4 bytes)
DATA_resto_976c:
	defw 09950h,09950h	; 976c

; ----------------------------------------------------------------------
; DATOS poses: De cada pose: cuantos trozos, 0, linea y columna; y ocho bytes
;   por trozo: dibujo, 0xC0, linea y columna desde ahi, y dos a cero
;   0x9770..0x998e  (542 bytes)
DATA_poses:
	defb 006h,000h,039h,000h,015h,000h	; 9770
	defb 01fh,0c0h,044h,000h,008h,000h,000h,000h	; 9776  ..D.....
	defb 008h,0c0h,000h,000h,00ch,000h,000h,000h	; 977e  ........
	defb 012h,0c0h,00eh,000h,004h,000h,000h,000h	; 9786  ........
	defb 013h,0c0h,009h,000h,014h,000h,000h,000h	; 978e  ........
	defb 003h,0c0h,01fh,000h,00ch,000h,000h,000h	; 9796  ........
	defb 002h,0c0h,01fh,000h,010h,000h,000h,000h	; 979e  ........
	defb 006h,000h,040h,000h,014h,000h,01fh,0c0h	; 97a6  ..@.....
	defb 03ch,000h,007h,000h,000h,000h,009h,0c0h	; 97ae  <.......
	defb 000h,000h,00ch,000h,000h,000h,015h,0c0h	; 97b6  ........
	defb 010h,000h,001h,000h,000h,000h,014h,0c0h	; 97be  ........
	defb 010h,000h,015h,000h,000h,000h,004h,0c0h	; 97c6  ........
	defb 020h,000h,009h,000h,000h,000h,005h,0c0h	; 97ce   .......
	defb 020h,000h,010h,000h,000h,000h,007h,000h	; 97d6   .......
	defb 03bh,000h,014h,000h,01fh,0c0h,042h,000h	; 97de  ;.....B.
	defb 007h,000h,000h,000h,01ah,0c0h,002h,000h	; 97e6  ........
	defb 00dh,000h,000h,000h,015h,0c0h,00fh,000h	; 97ee  ........
	defb 001h,000h,000h,000h,00ch,0c0h,00eh,000h	; 97f6  ........
	defb 00bh,000h,000h,000h,010h,0c0h,00fh,000h	; 97fe  ........
	defb 015h,000h,000h,000h,004h,0c0h,01eh,000h	; 9806  ........
	defb 007h,000h,000h,000h,000h,0c0h,01fh,000h	; 980e  ........
	defb 00eh,000h,000h,000h,007h,000h,03bh,000h	; 9816  ......;.
	defb 013h,000h,01fh,0c0h,042h,000h,00ah,000h	; 981e  ....B...
	defb 000h,000h,01bh,0c0h,002h,000h,00fh,000h	; 9826  ........
	defb 000h,000h,014h,0c0h,010h,000h,017h,000h	; 982e  ........
	defb 000h,000h,00dh,0c0h,00eh,000h,00dh,000h	; 9836  ........
	defb 000h,000h,011h,0c0h,00fh,000h,007h,000h	; 983e  ........
	defb 000h,000h,005h,0c0h,01eh,000h,015h,000h	; 9846  ........
	defb 000h,000h,001h,0c0h,01fh,000h,00ah,000h	; 984e  ........
	defb 000h,000h,008h,000h,03ah,000h,00dh,000h	; 9856  ....:...
	defb 01fh,0c0h,043h,000h,002h,000h,000h,000h	; 985e  ..C.....
	defb 01fh,0c0h,043h,000h,00fh,000h,000h,000h	; 9866  ..C.....
	defb 015h,0c0h,010h,000h,008h,000h,000h,000h	; 986e  ........
	defb 01ah,0c0h,003h,000h,014h,000h,000h,000h	; 9876  ........
	defb 00ch,0c0h,00fh,000h,012h,000h,000h,000h	; 987e  ........
	defb 010h,0c0h,010h,000h,01ch,000h,000h,000h	; 9886  ........
	defb 006h,0c0h,01fh,000h,001h,000h,000h,000h	; 988e  ........
	defb 000h,0c0h,020h,000h,015h,000h,000h,000h	; 9896  .. .....
	defb 008h,000h,03ah,000h,01ah,000h,01fh,0c0h	; 989e  ..:.....
	defb 043h,000h,004h,000h,000h,000h,01fh,0c0h	; 98a6  C.......
	defb 043h,000h,010h,000h,000h,000h,014h,0c0h	; 98ae  C.......
	defb 010h,000h,013h,000h,000h,000h,01bh,0c0h	; 98b6  ........
	defb 003h,000h,00ah,000h,000h,000h,00dh,0c0h	; 98be  ........
	defb 00fh,000h,008h,000h,000h,000h,011h,0c0h	; 98c6  ........
	defb 010h,000h,002h,000h,000h,000h,007h,0c0h	; 98ce  ........
	defb 01fh,000h,011h,000h,000h,000h,001h,0c0h	; 98d6  ........
	defb 020h,000h,005h,000h,000h,000h,006h,000h	; 98de   .......
	defb 03bh,000h,01ch,000h,01fh,0c0h,041h,000h	; 98e6  ;.....A.
	defb 001h,000h,000h,000h,00ah,0c0h,000h,000h	; 98ee  ........
	defb 004h,000h,000h,000h,00eh,0c0h,007h,000h	; 98f6  ........
	defb 001h,000h,000h,000h,010h,0c0h,00eh,000h	; 98fe  ........
	defb 00ch,000h,000h,000h,003h,0c0h,01dh,000h	; 9906  ........
	defb 004h,000h,000h,000h,000h,0c0h,01eh,000h	; 990e  ........
	defb 008h,000h,000h,000h,006h,000h,03bh,000h	; 9916  ......;.
	defb 01bh,000h,01fh,0c0h,042h,000h,003h,000h	; 991e  ....B...
	defb 000h,000h,00bh,0c0h,000h,000h,00ah,000h	; 9926  ........
	defb 000h,000h,00fh,0c0h,007h,000h,011h,000h	; 992e  ........
	defb 000h,000h,011h,0c0h,00fh,000h,002h,000h	; 9936  ........
	defb 000h,000h,002h,0c0h,01dh,000h,00dh,000h	; 993e  ........
	defb 000h,000h,001h,0c0h,01eh,000h,002h,000h	; 9946  ........
	defb 000h,000h,007h,000h,038h,000h,015h,000h	; 994e  ....8...
	defb 01fh,0c0h,044h,000h,008h,000h,000h,000h	; 9956  ..D.....
	defb 008h,0c0h,000h,000h,00ch,000h,000h,000h	; 995e  ........
	defb 012h,0c0h,00eh,000h,004h,000h,000h,000h	; 9966  ........
	defb 013h,0c0h,009h,000h,014h,000h,000h,000h	; 996e  ........
	defb 003h,0c0h,01fh,000h,00ch,000h,000h,000h	; 9976  ........
	defb 01ch,0c0h,03ah,000h,012h,000h,000h,000h	; 997e  ..:.....
	defb 005h,0c0h,01fh,000h,010h,000h,000h,000h	; 9986  ........

; ----------------------------------------------------------------------
; DATOS balon_por_lado: La columna del balon del penalti, cuadro a cuadro,
;   para los cinco sitios
;   0x998e..0x99bb  (45 bytes)
DATA_balon_por_lado:
	defb 01ch,019h,016h,016h,014h,012h,012h,011h,010h	; 998e  .........
	defb 01eh,01ch,01ah,01bh,01ah,019h,01ah,019h,018h	; 9997  .........
	defb 020h,020h,020h,022h,022h,022h,024h,024h,024h	; 99a0     """$$$
	defb 022h,024h,026h,029h,02ah,02bh,02eh,02fh,030h	; 99a9  "$&)*+./0
	defb 024h,028h,02ch,030h,032h,035h,039h,03bh,03ch	; 99b2  $(,0259;<

; ----------------------------------------------------------------------
; DATOS balon_por_potencia: Que lista de lineas toca a cada potencia
;   0x99bb..0x99d5  (26 bytes)
DATA_balon_por_potencia:
	defw 099d5h,099d5h,099deh,099deh,099deh,099e7h,099e7h,099f0h,099f0h,099f9h,099f9h,099f9h,09a02h	; 99bb

; ----------------------------------------------------------------------
; DATOS balon_en_altura: Seis listas de nueve lineas
;   0x99d5..0x9a0b  (54 bytes)
DATA_balon_en_altura:
	defb 080h,05bh,048h,039h,02ch,021h,017h,00fh,008h	; 99d5  .[H9,!...
	defb 080h,05fh,04fh,042h,037h,02dh,025h,01eh,018h	; 99de  ._OB7-%..
	defb 080h,060h,052h,047h,03dh,034h,02ah,026h,020h	; 99e7  .`RG=4*& 
	defb 080h,062h,055h,04bh,042h,03ah,033h,02dh,028h	; 99f0  .bUKB:3-(
	defb 080h,063h,057h,04dh,045h,03ch,037h,031h,02ch	; 99f9  .cWME<71,
	defb 080h,066h,05ch,054h,04dh,047h,041h,03ch,038h	; 9a02  .f\TMGA<8

; ----------------------------------------------------------------------
; DATOS balon_en_las_manos: Donde se queda el balon segun la pose con que lo
;   para
;   0x9a0b..0x9a25  (26 bytes)
DATA_balon_en_las_manos:
	defb 020h,006h	; 9a0b
	defb 020h,006h	; 9a0d
	defb 002h,006h	; 9a0f
	defb 010h,006h	; 9a11
	defb 000h,005h	; 9a13
	defb 000h,000h	; 9a15
	defb 006h,001h	; 9a17
	defb 000h,00bh	; 9a19
	defb 000h,014h	; 9a1b
	defb 006h,018h	; 9a1d
	defb 000h,000h	; 9a1f
	defb 000h,004h	; 9a21
	defb 000h,008h	; 9a23

; ----------------------------------------------------------------------
; DATOS estiradas: Que lista toca a cada potencia
;   0x9a25..0x9a3f  (26 bytes)
DATA_estiradas:
	defw 09a3fh,09a3fh,09b2fh,09b2fh,09b2fh,0b110h,0b110h,0b200h,0b200h,0b2f0h,0b2f0h,0b2f0h,0b3e0h	; 9a25

; ----------------------------------------------------------------------
; DATOS estirada_floja: Potencia de 0 a 7: el portero ni se mueve y el balon
;   no llega. Linea, columna, pose y si puede parar; doce cuadros por cada uno
;   de los cinco lados
;   0x9a3f..0x9b2f  (240 bytes)
DATA_estirada_floja:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9a3f  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,01bh,00bh,000h,01fh,019h,004h,000h,01dh,015h,004h,000h	; 9a4f  ! ..!...........
	defb 024h,012h,005h,000h,02dh,00eh,005h,000h,03ah,00bh,006h,000h,03ah,00ah,006h,000h	; 9a5f  $...-...:...:...
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; 9a6f  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,01fh,01bh,00bh,000h	; 9a7f  ) ..) ..! ......
	defb 01eh,015h,004h,000h,02ah,014h,005h,000h,030h,011h,005h,000h,03ah,00ch,006h,000h	; 9a8f  ....*...0...:...
	defb 029h,020h,000h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9a9f  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,02ah,020h,001h,000h,022h,020h,002h,000h	; 9aaf  ) ..) ..* .." ..
	defb 01ch,020h,002h,000h,022h,020h,002h,000h,022h,020h,002h,000h,022h,020h,002h,000h	; 9abf  . .." .." .." ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; 9acf  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,01fh,025h,00ch,000h	; 9adf  ) ..) ..! ...%..
	defb 01eh,027h,007h,000h,02ah,028h,008h,000h,030h,02bh,008h,000h,03ah,02ch,009h,000h	; 9aef  .'..*(..0+..:,..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9aff  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,025h,00ch,000h,01fh,026h,007h,000h,01dh,02ch,007h,000h	; 9b0f  ! ..!%...&...,..
	defb 024h,02ah,008h,000h,02dh,02ah,008h,000h,03ah,02bh,009h,000h,03ah,02ch,009h,000h	; 9b1f  $*..-*..:+..:,..

; ----------------------------------------------------------------------
; DATOS estirada_1: Potencia de 8 a 19: a los extremos llega tarde (un 2)
;   0x9b2f..0x9c1f  (240 bytes)
DATA_estirada_1:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9b2f  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,01bh,00bh,000h,01fh,019h,004h,000h,01dh,015h,004h,000h	; 9b3f  ! ..!...........
	defb 024h,012h,005h,002h,02dh,00eh,005h,002h,03ah,00bh,006h,002h,03ah,00ah,006h,002h	; 9b4f  $...-...:...:...
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; 9b5f  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,01fh,01bh,00bh,000h	; 9b6f  ) ..) ..! ......
	defb 01eh,015h,004h,001h,02ah,014h,005h,001h,030h,011h,005h,001h,03ah,00ch,006h,001h	; 9b7f  ....*...0...:...
	defb 029h,020h,000h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9b8f  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,02ah,020h,001h,000h,022h,020h,002h,000h	; 9b9f  ) ..) ..* .." ..
	defb 01ch,020h,002h,001h,022h,020h,002h,001h,022h,020h,002h,001h,022h,020h,002h,001h	; 9baf  . .." .." .." ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; 9bbf  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,01fh,025h,00ch,000h	; 9bcf  ) ..) ..! ...%..
	defb 01eh,027h,007h,001h,02ah,028h,008h,001h,030h,02bh,008h,001h,03ah,02ch,009h,001h	; 9bdf  .'..*(..0+..:,..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; 9bef  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,025h,00ch,000h,01fh,026h,007h,000h,01dh,02ch,007h,000h	; 9bff  ! ..!%...&...,..
	defb 024h,02ah,008h,002h,02dh,02ah,008h,002h,03ah,02bh,009h,002h,03ah,02ch,009h,002h	; 9c0f  $*..-*..:+..:,..

; ----------------------------------------------------------------------
; DATOS resto_9c1f: El final de otra lista y relleno
;   0x9c1f..0x9c42  (35 bytes)
DATA_resto_9c1f:
	defb 02ah,008h,002h,02dh,02ah,008h,002h,03ah,02bh,009h,002h,03ah,02ch,009h,002h,03ah	; 9c1f  *..-*..:+..:,..:
	defb 02bh,009h,002h,03ah,02ch,009h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c2f  +..:,...........
	defb 0ffh,0fbh,0c9h	; 9c3f

; ----------------------------------------------------------------------
; DATOS enlace_desarrollo: El enlace con el ordenador en que lo programaban,
;   por los puertos 0 a 3, y las variables de otra copia de la biblioteca. No
;   lo llama nadie
;   0x9c42..0x9ea2  (608 bytes)
DATA_enlace_desarrollo:
	defb 0f5h,03eh,0ffh,0d3h,001h,0d3h,001h,00ch,0d3h,003h,0d3h,002h,03eh,03fh,0d3h,003h	; 9c42  .>..........>?..
	defb 03ch,032h,07bh,09ch,0f1h,0f3h,022h,0cdh,09dh,0edh,073h,0d1h,09dh,0e1h,022h,0cfh	; 9c52  <2{..."...s...".
	defb 09dh,031h,0cdh,09dh,0d5h,0c5h,0d9h,0e5h,0d5h,0c5h,0ddh,0e5h,0fdh,0e5h,0f5h,0edh	; 9c62  .1..............
	defb 057h,067h,0edh,05fh,06fh,0e5h,008h,0f5h,016h,040h,0cdh,08fh,09dh,07bh,0feh,0b4h	; 9c72  Wg._o....@...{..
	defb 028h,02ch,0feh,0bah,0cah,0ech,09ch,0feh,0b8h,0cah,0d6h,09ch,0feh,0b9h,0cah,0e1h	; 9c82  (,..............
	defb 09ch,0feh,0b6h,0cah,040h,09dh,0feh,0b5h,020h,0e0h,0cdh,08fh,09dh,063h,0cdh,08fh	; 9c92  ....@... ....c..
	defb 09dh,06bh,022h,021h,09dh,021h,000h,0cdh,022h,01fh,09dh,0c3h,002h,09dh,0cdh,0bbh	; 9ca2  .k"!.!..".......
	defb 09ch,018h,0c7h,0cdh,0bbh,09ch,0c3h,0aeh,09dh,0cdh,08fh,09dh,063h,0cdh,08fh,09dh	; 9cb2  ............c...
	defb 06bh,0cdh,08fh,09dh,043h,0cdh,08fh,09dh,04bh,0cdh,08fh,09dh,073h,023h,00bh,078h	; 9cc2  k...C...K...s#.x
	defb 0b1h,020h,0f6h,0c9h,021h,0b9h,09dh,001h,01ah,000h,0cdh,05ch,09dh,018h,09bh,021h	; 9cd2  . ..!......\...!
	defb 0b9h,09dh,001h,01ah,000h,0cdh,0cbh,09ch,018h,090h,0cdh,08fh,09dh,06bh,0cdh,08fh	; 9ce2  .............k..
	defb 09dh,063h,022h,01fh,09dh,0cdh,08fh,09dh,06bh,0cdh,08fh,09dh,063h,022h,021h,09dh	; 9cf2  .c".....k...c"!.
	defb 07ah,032h,07bh,09ch,0f1h,008h,0e1h,07ch,0edh,047h,07dh,0edh,04fh,0f1h,0fdh,0e1h	; 9d02  z2{....|.G}.O...
	defb 0ddh,0e1h,0c1h,0d1h,0e1h,0d9h,0c1h,0d1h,0e1h,0edh,07bh,0d1h,09dh,000h,000h,000h	; 9d12  ..........{.....
	defb 000h,0c3h,057h,09ch,0cdh,06dh,09dh,07dh,0cdh,09fh,09dh,07ch,0cdh,09fh,09dh,0cdh	; 9d22  ..W..m.}...|....
	defb 07fh,09dh,0c3h,0aeh,09dh,0cdh,08fh,09dh,063h,0cdh,08fh,09dh,06bh,0e9h,0cdh,04ch	; 9d32  ........c...k..L
	defb 09dh,0c3h,07ch,09ch,0cdh,04ch,09dh,0c3h,0aeh,09dh,0cdh,08fh,09dh,063h,0cdh,08fh	; 9d42  ..|..L.......c..
	defb 09dh,06bh,0cdh,08fh,09dh,043h,0cdh,08fh,09dh,04bh,0cdh,06dh,09dh,07eh,0cdh,09fh	; 9d52  .k...C...K.m.~..
	defb 09dh,023h,00bh,078h,0b1h,020h,0f6h,0cdh,07fh,09dh,0c9h,0dbh,002h,0aah,00fh,038h	; 9d62  .#.x. .........8
	defb 0fah,03eh,0ffh,0d3h,001h,03ch,0d3h,001h,07ah,0eeh,041h,057h,0c9h,03eh,0ffh,0d3h	; 9d72  .>...<..z.AW.>..
	defb 001h,0d3h,001h,00dh,07ah,0eeh,040h,0d3h,002h,0eeh,080h,057h,0c9h,0dbh,002h,0aah	; 9d82  ....z.@....W....
	defb 00fh,038h,0fah,0dbh,000h,05fh,07ah,0d3h,002h,0eeh,081h,057h,0c9h,0d3h,000h,07ah	; 9d92  .8..._z....W...z
	defb 0d3h,002h,0eeh,081h,057h,0dbh,002h,0aah,00fh,030h,0fah,0c9h,07ah,032h,07bh,09ch	; 9da2  ....W....0..z2{.
	defb 0c9h,000h,000h,063h,09dh,043h,09dh,010h,0f0h,024h,000h,044h,003h,091h,0deh,08bh	; 9db2  ...c.C...$.D....
	defb 0f3h,0f3h,008h,00ch,0aah,0d0h,068h,001h,000h,007h,040h,08dh,09eh,097h,032h,0fbh	; 9dc2  ......h...@...2.
	defb 0fdh,0f1h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dd2  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9de2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9df2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e02  ................
	defb 000h,000h,000h,000h,000h,000h,00ah,000h,000h,0c7h,000h,04fh,000h,0c7h,000h,04fh	; 9e12  ...........O...O
	defb 020h,000h,000h,000h,000h,0ffh,01eh,0ffh,002h,000h,000h,000h,002h,0e0h,006h,0ffh	; 9e22   ...............
	defb 003h,036h,007h,001h,0bfh,01bh,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h	; 9e32  .6....0123456789
	defb 02dh,03dh,05ch,028h,029h,03ah,02ch,03bh,02ch,026h,02fh,040h,041h,042h,043h,044h	; 9e42  -=\():,;,&/@ABCD
	defb 045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h	; 9e52  EFGHIJKLMNOPQRST
	defb 055h,056h,057h,058h,059h,05ah,001h,002h,003h,004h,006h,031h,032h,033h,034h,035h	; 9e62  UVWXYZ.....12345
	defb 000h,009h,00ah,010h,00bh,00dh,020h,014h,015h,016h,010h,002h,001h,009h,000h,003h	; 9e72  ...... .........
	defb 003h,000h,040h,003h,044h,069h,04eh,061h,04dh,069h,043h,00dh,049h,06eh,073h,075h	; 9e82  ..@.DiNaMiC.Insu
	defb 066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h,04dh,021h,0ffh,0f3h,0dbh	; 9e92  ficiente RAM!...

; ----------------------------------------------------------------------
; DATOS tabla_michel: Los 33 trozos con los que se monta el jugador del
;   control de balon
;   0x9ea2..0x9ee4  (66 bytes)
DATA_tabla_michel:
	defw 00000h,000f2h,001e4h,00286h,002d8h,0035ah,003dch,004ceh	; 9ea2
	defw 005c0h,00642h,00704h,00786h,00808h,0086ah,008cch,0090eh	; 9eb2
	defw 00950h,009b2h,00a14h,00a96h,00b18h,00baah,00c3ch,00c7eh	; 9ec2
	defw 00cc0h,00d02h,00d44h,00d86h,00dc8h,00e0ah,00e4ch,00e8eh	; 9ed2
	defw 00ee0h	; 9ee2

; ----------------------------------------------------------------------
; DATOS dibujos_michel: Piernas, cuerpos, brazos, cabezas, el balon y su
;   sombra
;   0x9ee4..0xade6  (3842 bytes)
DATA_dibujos_michel:
	defb 028h,006h,003h,000h,000h,000h,07fh,0ffh,001h,080h,000h,000h,03fh,0ffh,000h,080h	; 9ee4  (...........?...
	defb 000h,000h,03fh,0ffh,003h,080h,000h,000h,03fh,0ffh,02ch,000h,000h,000h,07fh,0ffh	; 9ef4  ..?.....?.,.....
	defb 039h,000h,000h,000h,07fh,0ffh,043h,000h,000h,000h,07fh,0ffh,08fh,000h,000h,000h	; 9f04  9.....C.........
	defb 07fh,0ffh,01fh,080h,000h,000h,03fh,0ffh,02fh,080h,000h,000h,03fh,0ffh,017h,080h	; 9f14  ......?./...?...
	defb 000h,0c0h,03fh,0ffh,00fh,080h,000h,0c0h,03fh,0ffh,017h,0c0h,000h,0c0h,01fh,0ffh	; 9f24  ..?.....?.......
	defb 00bh,0c0h,000h,0c0h,01fh,0ffh,007h,0c0h,000h,0e0h,01fh,0ffh,003h,0c0h,000h,0f0h	; 9f34  ................
	defb 00fh,0ffh,005h,020h,000h,0f0h,00fh,0ffh,002h,0c0h,000h,0f8h,007h,0ffh,003h,0e0h	; 9f44  ... ............
	defb 000h,0f8h,007h,0ffh,001h,0e0h,000h,0f8h,007h,0ffh,000h,0d0h,000h,0fch,007h,0ffh	; 9f54  ................
	defb 000h,0f8h,000h,0fch,003h,0ffh,001h,070h,000h,0fch,003h,0ffh,000h,008h,000h,0feh	; 9f64  .......p........
	defb 003h,0ffh,000h,0f0h,000h,0feh,001h,0ffh,000h,00ch,000h,0feh,001h,0ffh,000h,05ch	; 9f74  ...............\
	defb 000h,0ffh,001h,0ffh,000h,03ch,000h,0ffh,081h,0ffh,000h,01eh,000h,0ffh,0c0h,0ffh	; 9f84  .....<..........
	defb 000h,00eh,000h,0ffh,0e0h,0ffh,000h,00fh,000h,0ffh,0e0h,07fh,000h,000h,000h,0ffh	; 9f94  ................
	defb 0e0h,07fh,000h,001h,000h,0ffh,0f0h,07fh,000h,00dh,080h,0ffh,0e0h,03fh,000h,005h	; 9fa4  .............?..
	defb 080h,0ffh,0e0h,03fh,000h,006h,0c0h,0ffh,0e0h,01fh,000h,00fh,0c0h,0ffh,0e0h,01fh	; 9fb4  ...?............
	defb 000h,00fh,0c0h,0ffh,0e0h,01fh,000h,007h,0c0h,0ffh,0f0h,01fh,000h,000h,000h,0ffh	; 9fc4  ................
	defb 0f8h,03fh,028h,006h,000h,000h,0c0h,0ffh,0feh,000h,000h,001h,080h,0ffh,0fch,000h	; 9fd4  .?(.............
	defb 000h,001h,000h,0ffh,0fch,000h,000h,001h,0c0h,0ffh,0fch,000h,000h,000h,034h,0ffh	; 9fe4  ..............4.
	defb 0feh,000h,000h,000h,09ch,0ffh,0feh,000h,000h,000h,0c2h,0ffh,0feh,000h,000h,000h	; 9ff4  ................
	defb 0f1h,0ffh,0feh,000h,000h,001h,0f8h,0ffh,0fch,000h,000h,001h,0f4h,0ffh,0fch,000h	; a004  ................
	defb 000h,001h,0e8h,0ffh,0fch,003h,000h,001h,0f0h,0ffh,0fch,003h,000h,003h,0e8h,0ffh	; a014  ................
	defb 0f8h,003h,000h,003h,0d0h,0ffh,0f8h,003h,000h,003h,0e0h,0ffh,0f8h,007h,000h,003h	; a024  ................
	defb 0c0h,0ffh,0f0h,00fh,000h,004h,0a0h,0ffh,0f0h,00fh,000h,003h,040h,0ffh,0e0h,01fh	; a034  ............@...
	defb 000h,007h,0c0h,0ffh,0e0h,01fh,000h,007h,080h,0ffh,0e0h,01fh,000h,00bh,000h,0ffh	; a044  ................
	defb 0e0h,03fh,000h,01fh,000h,0ffh,0c0h,03fh,000h,00eh,080h,0ffh,0c0h,03fh,000h,010h	; a054  .?.....?.....?..
	defb 000h,0ffh,0c0h,07fh,000h,00fh,000h,0ffh,080h,07fh,000h,030h,000h,0ffh,080h,07fh	; a064  ...........0....
	defb 000h,03ah,000h,0ffh,080h,0ffh,000h,03ch,000h,0ffh,081h,0ffh,000h,078h,000h,0ffh	; a074  .:.....<.....x..
	defb 003h,0ffh,000h,070h,000h,0ffh,007h,0ffh,000h,0f0h,000h,0feh,007h,0ffh,000h,000h	; a084  ...p............
	defb 000h,0feh,007h,0ffh,000h,080h,000h,0feh,00fh,0ffh,001h,0b0h,000h,0fch,007h,0ffh	; a094  ................
	defb 001h,0a0h,000h,0fch,007h,0ffh,003h,060h,000h,0f8h,007h,0ffh,003h,0f0h,000h,0f8h	; a0a4  .......`........
	defb 007h,0ffh,003h,0f0h,000h,0f8h,007h,0ffh,003h,0e0h,000h,0f8h,00fh,0ffh,000h,000h	; a0b4  ................
	defb 000h,0fch,01fh,0ffh,028h,004h,000h,000h,003h,0ffh,00ch,000h,001h,0ffh,004h,000h	; a0c4  ....(...........
	defb 001h,0ffh,006h,000h,000h,0ffh,006h,000h,000h,0ffh,003h,000h,000h,07fh,023h,000h	; a0d4  ..............#.
	defb 000h,07fh,0c6h,000h,000h,0ffh,038h,000h,000h,0ffh,007h,000h,000h,07fh,03fh,000h	; a0e4  ......8.......?.
	defb 000h,07fh,03fh,000h,080h,07fh,01fh,000h,0c0h,07fh,01fh,080h,0c0h,03fh,01fh,080h	; a0f4  ..?..........?..
	defb 0c0h,03fh,00fh,080h,0e0h,03fh,00fh,080h,0e0h,03fh,00eh,000h,0e0h,07fh,005h,000h	; a104  .?...?...?......
	defb 0f0h,07fh,003h,080h,0f0h,03fh,007h,080h,0f0h,03fh,000h,0c0h,0f8h,01fh,005h,0c0h	; a114  .....?...?......
	defb 0f0h,01fh,007h,0c0h,0f0h,01fh,003h,0c0h,0f8h,01fh,000h,020h,0f8h,00fh,005h,0c0h	; a124  ........... ....
	defb 0f0h,01fh,000h,020h,0f8h,00fh,002h,0e0h,0f8h,00fh,001h,060h,0fch,00fh,000h,0c0h	; a134  ... .......`....
	defb 0fch,01fh,001h,040h,0fch,01fh,000h,0c0h,0feh,01fh,000h,0e0h,0feh,00fh,000h,060h	; a144  ...@...........`
	defb 0ffh,00fh,000h,0f0h,0feh,007h,000h,0a0h,0feh,007h,001h,010h,0fch,007h,001h,0a8h	; a154  ................
	defb 0fch,003h,001h,0f8h,0fch,003h,028h,002h,000h,0c0h,030h,080h,030h,080h,030h,080h	; a164  ......(...0.0.0.
	defb 060h,000h,060h,000h,062h,000h,031h,080h,00eh,0c0h,030h,080h,03fh,080h,03eh,080h	; a174  `.`.b.1...0.?.>.
	defb 03eh,080h,03dh,080h,03fh,080h,03fh,080h,03eh,080h,02eh,080h,01eh,0c0h,01ch,0c1h	; a184  >.=.?.?.>.......
	defb 01eh,0c0h,022h,080h,016h,0c0h,01eh,0c0h,03fh,080h,00fh,0c0h,030h,080h,00dh,0c0h	; a194  ..".....?...0...
	defb 010h,0c0h,02eh,080h,01eh,0c0h,01eh,0c0h,00ch,0e1h,01ch,0c1h,00ch,0e1h,00ch,0e1h	; a1a4  ................
	defb 00eh,0e0h,015h,0c0h,023h,080h,03fh,080h,020h,004h,000h,060h,0ffh,000h,000h,0c0h	; a1b4  ....#.?. ..`....
	defb 0feh,000h,001h,080h,0fch,000h,000h,040h,0fch,000h,003h,028h,0f8h,000h,007h,094h	; a1c4  .......@...(....
	defb 0f8h,000h,007h,0ceh,0f0h,000h,00fh,0c3h,0f0h,000h,00fh,0e0h,0e0h,00eh,01fh,0c0h	; a1d4  ................
	defb 0e0h,00fh,01fh,080h,0c0h,01fh,017h,080h,0c0h,03fh,03fh,000h,080h,07fh,02ah,000h	; a1e4  .........??...*.
	defb 080h,0ffh,02eh,000h,080h,0ffh,016h,000h,0c0h,07fh,00fh,000h,0c0h,07fh,01ch,080h	; a1f4  ................
	defb 0c0h,03fh,003h,040h,0e0h,01fh,00ch,040h,0e0h,01fh,003h,0c0h,0f0h,01fh,007h,0c0h	; a204  .?.@...@........
	defb 0f0h,01fh,003h,0c0h,0f8h,01fh,001h,0e0h,0fch,01fh,001h,0e0h,0feh,00fh,000h,0f0h	; a214  ................
	defb 0feh,00fh,000h,060h,0ffh,00fh,000h,098h,0ffh,007h,007h,078h,0fch,003h,00dh,0f0h	; a224  ...`.......x....
	defb 0f0h,003h,00eh,0f8h,0e0h,007h,000h,000h,0e0h,00fh,020h,004h,006h,000h,000h,0ffh	; a234  .......... .....
	defb 003h,000h,000h,07fh,001h,080h,000h,03fh,002h,000h,000h,03fh,014h,0c0h,000h,01fh	; a244  .......?...?....
	defb 029h,0e0h,000h,01fh,073h,0e0h,000h,00fh,0c3h,0f0h,000h,00fh,007h,0f0h,070h,007h	; a254  )...s.........p.
	defb 003h,0f8h,0f0h,007h,001h,0f8h,0f8h,003h,001h,0e8h,0fch,003h,000h,0fch,0feh,001h	; a264  ................
	defb 000h,054h,0ffh,001h,000h,074h,0ffh,001h,000h,068h,0feh,003h,000h,0f0h,0feh,003h	; a274  .T...t...h......
	defb 001h,038h,0fch,003h,002h,0c0h,0f8h,007h,002h,030h,0f8h,007h,003h,0c0h,0f8h,00fh	; a284  .8.......0......
	defb 003h,0e0h,0f8h,00fh,003h,0c0h,0f8h,01fh,007h,080h,0f8h,03fh,007h,080h,0f0h,07fh	; a294  ...........?....
	defb 00fh,000h,0f0h,07fh,006h,000h,0f0h,0ffh,019h,000h,0e0h,0ffh,01eh,0e0h,0c0h,03fh	; a2a4  ...............?
	defb 00fh,0b0h,0c0h,00fh,01fh,070h,0e0h,007h,000h,000h,0f0h,007h,018h,00ah,000h,000h	; a2b4  .....p..........
	defb 000h,000h,00ch,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,038h,0ffh,0ffh,0ffh	; a2c4  ............8...
	defb 0ffh,080h,000h,000h,000h,000h,018h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h	; a2d4  ................
	defb 064h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0f2h,0ffh,0ffh,0ffh,0fch,000h	; a2e4  d...............
	defb 000h,000h,000h,003h,0fah,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,00fh,0f9h,0ffh	; a2f4  ................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,01fh,0f5h,0ffh,0ffh,0ffh,080h,000h,000h,000h	; a304  ................
	defb 000h,07fh,0a8h,0ffh,0ffh,0ffh,000h,002h,000h,000h,000h,0ffh,040h,0ffh,0ffh,0feh	; a314  ............@...
	defb 000h,007h,000h,000h,000h,0feh,000h,0ffh,0ffh,0fch,000h,01fh,000h,000h,003h,0d8h	; a324  ................
	defb 000h,0ffh,0ffh,0f8h,000h,0ffh,000h,000h,007h,0e0h,000h,0ffh,0ffh,0f0h,007h,0ffh	; a334  ................
	defb 000h,000h,003h,0f0h,000h,0ffh,0ffh,0e0h,007h,0ffh,000h,000h,01fh,0e0h,000h,0fbh	; a344  ................
	defb 0ffh,080h,00fh,0ffh,004h,000h,06fh,080h,000h,0e0h,0feh,000h,01fh,0ffh,01bh,001h	; a354  ......o.........
	defb 0b4h,000h,000h,0c0h,07ch,000h,07fh,0ffh,00bh,083h,0d8h,000h,000h,0e0h,018h,003h	; a364  ....|...........
	defb 0ffh,0ffh,005h,0e7h,0c8h,000h,000h,0f0h,000h,003h,0ffh,0ffh,001h,0efh,0a0h,000h	; a374  ................
	defb 000h,0f8h,000h,007h,0ffh,0ffh,002h,0e7h,000h,000h,000h,0f8h,000h,01fh,0ffh,0ffh	; a384  ................
	defb 001h,078h,000h,000h,000h,0fch,000h,0ffh,0ffh,0ffh,000h,0b0h,000h,000h,000h,0feh	; a394  .x..............
	defb 007h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,04fh,0ffh,0ffh,0ffh,018h,00ah	; a3a4  ..........O.....
	defb 030h,000h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0ffh,01ch,000h,000h,000h,000h,001h	; a3b4  0...............
	defb 0ffh,0ffh,0ffh,0ffh,018h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,026h,000h	; a3c4  ..............&.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,04fh,000h,000h,000h,000h,000h,03fh,0ffh	; a3d4  ........O.....?.
	defb 0ffh,0ffh,05fh,0c0h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh,09fh,0f0h,000h,000h	; a3e4  .._.............
	defb 000h,000h,007h,0ffh,0ffh,0ffh,0afh,0f8h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; a3f4  ................
	defb 015h,0feh,000h,000h,000h,040h,000h,0ffh,0ffh,0ffh,002h,0ffh,000h,000h,000h,0e0h	; a404  .....@..........
	defb 000h,07fh,0ffh,0ffh,000h,07fh,000h,000h,000h,0f8h,000h,03fh,0ffh,0ffh,000h,01bh	; a414  ...........?....
	defb 0c0h,000h,000h,0ffh,000h,01fh,0ffh,0ffh,000h,007h,0e0h,000h,000h,0ffh,0e0h,00fh	; a424  ................
	defb 0ffh,0ffh,000h,00fh,0c0h,000h,000h,0ffh,0e0h,007h,0ffh,0ffh,000h,007h,0f8h,000h	; a434  ................
	defb 000h,0ffh,0f0h,001h,0ffh,0dfh,000h,001h,0f6h,000h,020h,0ffh,0f8h,000h,07fh,007h	; a444  .......... .....
	defb 000h,000h,02dh,080h,0d8h,0ffh,0feh,000h,03eh,003h,000h,000h,01bh,0c1h,0d0h,0ffh	; a454  ..-.....>.......
	defb 0ffh,0c0h,018h,007h,000h,000h,013h,0e7h,0a0h,0ffh,0ffh,0c0h,000h,00fh,000h,000h	; a464  ................
	defb 005h,0f7h,080h,0ffh,0ffh,0e0h,000h,01fh,000h,000h,000h,0e7h,040h,0ffh,0ffh,0f8h	; a474  ............@...
	defb 000h,01fh,000h,000h,000h,01eh,080h,0ffh,0ffh,0ffh,000h,03fh,000h,000h,000h,00dh	; a484  ...........?....
	defb 000h,0ffh,0ffh,0ffh,0e0h,07fh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0f2h,0ffh	; a494  ................
	defb 020h,004h,000h,000h,0feh,0afh,000h,000h,0f8h,01fh,000h,000h,0f8h,00fh,001h,0c0h	; a4a4   ...............
	defb 0f0h,00fh,003h,0e0h,0f8h,00fh,000h,080h,0f8h,00fh,003h,0e0h,0f8h,00fh,003h,0e0h	; a4b4  ................
	defb 0f8h,00fh,003h,0e0h,0f8h,00fh,001h,0e0h,0fch,00fh,001h,0c0h,0fch,01fh,000h,030h	; a4c4  ...............0
	defb 0e0h,000h,01bh,0f7h,000h,000h,0fdh,0efh,000h,000h,0feh,01fh,000h,000h,0f7h,0f6h	; a4d4  ................
	defb 000h,000h,0efh,0fbh,000h,000h,07fh,0eeh,000h,000h,03fh,0d4h,080h,000h,03fh,0d5h	; a4e4  ..........?...?.
	defb 080h,000h,00fh,0c0h,0c0h,000h,017h,0f1h,0c0h,000h,00ah,0a3h,0c0h,000h,011h,014h	; a4f4  ................
	defb 080h,000h,02fh,0f2h,080h,000h,017h,046h,0c0h,000h,02ah,0beh,080h,000h,03fh,0fch	; a504  ../....F..*...?.
	defb 080h,001h,00fh,0ceh,0c0h,000h,02fh,05ch,080h,000h,014h,0b8h,0c0h,001h,01bh,0d4h	; a514  ....../\........
	defb 0c0h,001h,020h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; a524  .. .............
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; a534  ................
	defb 0ffh,0ffh,000h,000h,000h,0feh,00fh,0ffh,000h,000h,000h,0fch,007h,0ffh,000h,0e0h	; a544  ................
	defb 000h,0f8h,00fh,0ffh,000h,040h,000h,0fch,007h,0ffh,001h,0f0h,000h,0fch,007h,0ffh	; a554  .....@..........
	defb 001h,0f0h,000h,0f8h,007h,0ffh,001h,0f0h,000h,0fch,007h,0ffh,001h,030h,000h,0fch	; a564  .............0..
	defb 007h,0ffh,000h,0e0h,000h,0feh,00fh,0ffh,001h,0f0h,000h,0c0h,004h,03fh,03dh,0fbh	; a574  .............?=.
	defb 0c0h,0c0h,000h,03fh,03eh,077h,0c0h,0c0h,000h,03fh,03eh,00dh,0c0h,0c0h,000h,03fh	; a584  ...?>w...?>....?
	defb 03bh,0feh,0c0h,0c0h,000h,03fh,037h,0fbh,0c0h,0c0h,000h,03fh,01fh,0f5h,080h,0c0h	; a594  ;....?7....?....
	defb 000h,03fh,01fh,0f5h,080h,0c0h,000h,03fh,00fh,0f1h,040h,0e0h,000h,01fh,01bh,0feh	; a5a4  .?.....?..@.....
	defb 080h,0c0h,000h,03fh,005h,054h,000h,0e0h,000h,07fh,00ah,0a1h,000h,0e0h,000h,07fh	; a5b4  ...?.T..........
	defb 014h,04fh,000h,0c0h,000h,07fh,01fh,0feh,000h,0c0h,000h,07fh,00fh,0fdh,000h,0e0h	; a5c4  .O..............
	defb 000h,07fh,00ah,0f2h,000h,0e0h,000h,0ffh,00dh,04ch,000h,0e0h,000h,0ffh,000h,000h	; a5d4  .........L......
	defb 000h,0f2h,0b3h,0ffh,020h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,09fh,000h,000h	; a5e4  .... ...........
	defb 0ffh,007h,000h,000h,0ffh,001h,000h,040h,0ffh,001h,000h,0f0h,0feh,000h,000h,07ch	; a5f4  .......@.......|
	defb 0ffh,000h,000h,0c8h,0feh,001h,000h,0fch,0feh,001h,000h,0fch,0feh,001h,000h,068h	; a604  ...............h
	defb 006h,003h,0f9h,018h,000h,003h,0fbh,0f8h,000h,003h,0e9h,0fch,000h,001h,05dh,052h	; a614  ..............]R
	defb 000h,000h,07eh,007h,000h,000h,02fh,0ffh,080h,000h,05fh,0fbh,000h,000h,03fh,0e5h	; a624  ..~.../..._...?.
	defb 080h,000h,01fh,0d2h,080h,000h,02fh,0d4h,080h,001h,05fh,0cah,000h,000h,04fh,0fch	; a634  ....../..._...O.
	defb 000h,000h,047h,0fch,000h,001h,063h,0feh,000h,000h,075h,0fch,000h,000h,03ah,0f4h	; a644  ..G...c...u...:.
	defb 080h,001h,02dh,038h,080h,001h,017h,0feh,000h,000h,04bh,0b4h,000h,000h,015h,05ch	; a654  ..-8......K....\
	defb 080h,001h,000h,00eh,0eah,0a0h,020h,004h,000h,000h,0ffh,0ffh,000h,000h,0f9h,0ffh	; a664  ...... .........
	defb 000h,000h,0e0h,0ffh,000h,000h,080h,0ffh,002h,000h,080h,0ffh,00fh,000h,000h,07fh	; a674  ................
	defb 03eh,000h,000h,0ffh,013h,000h,080h,07fh,03fh,000h,080h,07fh,03fh,000h,080h,07fh	; a684  >.......?...?...
	defb 016h,000h,0c0h,060h,018h,09fh,0c0h,000h,01fh,0dfh,0c0h,000h,03fh,097h,080h,000h	; a694  ...`........?...
	defb 04ah,0bah,000h,000h,0e0h,07eh,000h,000h,0ffh,0f4h,000h,001h,0dfh,0fah,000h,000h	; a6a4  J....~..........
	defb 0a7h,0fch,000h,001h,04bh,0f8h,000h,001h,02bh,0f4h,080h,001h,053h,0fah,000h,000h	; a6b4  ....K...+...S...
	defb 03fh,0f2h,000h,000h,03fh,0e2h,080h,000h,07fh,0c6h,000h,000h,03fh,0aeh,000h,000h	; a6c4  ?...?.......?...
	defb 02fh,05ch,080h,001h,01ch,0b4h,080h,001h,07fh,0e8h,000h,000h,02dh,0d2h,000h,000h	; a6d4  /\..........-...
	defb 03ah,0a8h,080h,001h,070h,000h,005h,057h,010h,006h,000h,000h,000h,0c5h,0ffh,08fh	; a6e4  :...p..W........
	defb 03ah,000h,070h,080h,07eh,007h,05fh,081h,0f0h,000h,000h,007h,0bfh,0ffh,0f0h,000h	; a6f4  :.p.~._.........
	defb 000h,007h,0dfh,0ffh,0d0h,000h,000h,007h,0bfh,0fbh,0e0h,000h,000h,00fh,00fh,0f5h	; a704  ................
	defb 050h,000h,000h,007h,01fh,0f5h,0e0h,0c0h,000h,00fh,00fh,0f1h,000h,080h,000h,00fh	; a714  P...............
	defb 03fh,0fah,080h,080h,000h,01fh,01fh,055h,040h,080h,000h,01fh,02ah,0a2h,080h,080h	; a724  ?......U@...*...
	defb 000h,03fh,035h,05fh,000h,000h,000h,03fh,0ffh,0feh,000h,000h,000h,07fh,07fh,0d4h	; a734  .?5_...?........
	defb 000h,000h,000h,07fh,003h,0aah,000h,080h,000h,0ffh,010h,006h,000h,000h,000h,0f1h	; a744  ................
	defb 0ffh,0a3h,00eh,000h,05ch,0e0h,07eh,001h,00fh,081h,0fah,0e0h,000h,000h,00fh,0ffh	; a754  ....\.~.........
	defb 0fdh,0e0h,000h,000h,00bh,0ffh,0fbh,0e0h,000h,000h,007h,0dfh,0fdh,0f0h,000h,000h	; a764  ................
	defb 00ah,0afh,0f0h,0e0h,000h,000h,007h,0afh,0f8h,0f0h,000h,003h,000h,08fh,0f0h,0f0h	; a774  ................
	defb 000h,001h,001h,05fh,0fch,0f8h,000h,001h,002h,0aah,0f8h,0f8h,000h,001h,001h,045h	; a784  ..._...........E
	defb 054h,0fch,000h,001h,000h,0fah,0ach,0fch,000h,000h,000h,07fh,0ffh,0feh,000h,000h	; a794  T...............
	defb 000h,02bh,0feh,0feh,000h,000h,000h,055h,0c0h,0ffh,000h,001h,020h,002h,000h,0ffh	; a7a4  .+.....U.... ...
	defb 000h,0ffh,000h,0ffh,000h,0feh,001h,0fch,002h,0f8h,005h,0f0h,006h,0f0h,007h,0f0h	; a7b4  ................
	defb 00eh,0e0h,000h,0e0h,006h,0f0h,007h,0f0h,006h,0f0h,007h,0f0h,007h,0f0h,006h,0f0h	; a7c4  ................
	defb 00ch,0e0h,00ah,0e0h,00eh,0e0h,00ch,0e1h,00ch,0e1h,00ch,0e1h,000h,0e1h,000h,0e1h	; a7d4  ................
	defb 000h,0e3h,01ch,0c1h,034h,081h,024h,081h,020h,08bh,020h,08fh,000h,0dfh,020h,002h	; a7e4  ....4.$. . ... .
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,080h,03fh,040h,01fh,0a0h,00fh,060h,00fh	; a7f4  .........?@...`.
	defb 0e0h,00fh,070h,007h,000h,007h,060h,00fh,0e0h,00fh,060h,00fh,0e0h,00fh,0e0h,00fh	; a804  ..p...`...`.....
	defb 060h,00fh,030h,007h,050h,007h,070h,007h,030h,087h,030h,087h,030h,087h,000h,087h	; a814  `.0.P.p.0.0.0...
	defb 000h,087h,000h,0c7h,038h,083h,02ch,081h,024h,081h,004h,0d1h,004h,0f1h,000h,0fbh	; a824  ....8.,.$.......
	defb 018h,004h,000h,000h,07fh,0ffh,080h,000h,03fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h	; a834  ........?.......
	defb 00fh,0ffh,0d0h,000h,007h,0ffh,0e0h,000h,00fh,0ffh,050h,000h,007h,0ffh,0d8h,000h	; a844  ..........P.....
	defb 003h,0ffh,038h,000h,003h,0ffh,078h,000h,001h,0ffh,00eh,000h,000h,0ffh,01fh,000h	; a854  ..8...x.........
	defb 0c0h,07fh,00ch,000h,0e0h,07fh,000h,000h,0f0h,01fh,000h,0e0h,0fch,00fh,000h,0f0h	; a864  ................
	defb 0feh,007h,001h,088h,0fch,003h,000h,014h,0feh,041h,000h,000h,0ffh,0ebh,000h,000h	; a874  .........A......
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; a884  ................
	defb 0ffh,0ffh,018h,004h,000h,000h,0ffh,0feh,000h,001h,0ffh,0fch,000h,003h,0ffh,0f8h	; a894  ................
	defb 000h,007h,0ffh,0f0h,000h,00bh,0ffh,0e0h,000h,007h,0ffh,0f0h,000h,00ah,0ffh,0e0h	; a8a4  ................
	defb 000h,01bh,0ffh,0c0h,000h,01ch,0ffh,0c0h,000h,01eh,0ffh,080h,000h,070h,0ffh,000h	; a8b4  .............p..
	defb 000h,0f8h,0feh,003h,000h,030h,0feh,007h,000h,000h,0f8h,00fh,007h,000h,0f0h,03fh	; a8c4  .....0.........?
	defb 00fh,000h,0e0h,07fh,011h,080h,0c0h,03fh,028h,000h,082h,07fh,000h,000h,0d7h,0ffh	; a8d4  .......?(.......
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; a8e4  ................
	defb 000h,000h,0ffh,0ffh,020h,004h,000h,000h,0ffh,0feh,000h,001h,0ffh,0fch,000h,001h	; a8f4  .... ...........
	defb 0ffh,0fch,000h,002h,0ffh,0f8h,000h,003h,0ffh,0f8h,000h,003h,0ffh,0f8h,000h,007h	; a904  ................
	defb 0ffh,0f0h,000h,001h,0ffh,0f8h,000h,006h,0ffh,0f0h,000h,007h,0ffh,0f0h,000h,007h	; a914  ................
	defb 0ffh,0f0h,000h,00fh,0ffh,0e0h,000h,007h,0ffh,0f0h,000h,002h,0ffh,0f0h,000h,00fh	; a924  ................
	defb 0ffh,0e0h,000h,00fh,0ffh,0e0h,000h,01eh,0ffh,0c0h,000h,01eh,0ffh,0c0h,000h,01ch	; a934  ................
	defb 0ffh,0c1h,000h,004h,0ffh,0c1h,000h,000h,0ffh,0c3h,000h,000h,0ffh,0c3h,000h,000h	; a944  ................
	defb 0ffh,083h,000h,038h,0ffh,083h,000h,074h,0ffh,001h,000h,0c4h,0feh,001h,000h,080h	; a954  ...8...t........
	defb 0feh,03bh,000h,080h,0feh,03fh,000h,000h,0ffh,07fh,000h,000h,0ffh,0ffh,000h,000h	; a964  .;...?..........
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,020h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; a974  ...... .........
	defb 000h,000h,0ffh,0ffh,000h,000h,03fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h,00fh,0ffh	; a984  ......?.........
	defb 0e0h,000h,00fh,0ffh,0d0h,000h,007h,0ffh,0d0h,000h,007h,0ffh,0f0h,000h,007h,0ffh	; a994  ................
	defb 0f8h,000h,003h,0ffh,0e0h,000h,007h,0ffh,018h,000h,003h,0ffh,078h,000h,003h,0ffh	; a9a4  ............x...
	defb 07ch,000h,001h,0ffh,03ch,000h,081h,0ffh,038h,000h,083h,0ffh,010h,000h,0c3h,0ffh	; a9b4  |...<...8.......
	defb 03ch,000h,081h,0ffh,03eh,000h,080h,0ffh,01eh,000h,0c0h,0ffh,01eh,000h,0c0h,0ffh	; a9c4  <...>...........
	defb 00eh,000h,0e0h,0ffh,008h,000h,0e0h,0ffh,000h,000h,0f0h,0ffh,000h,000h,0f0h,0ffh	; a9d4  ................
	defb 000h,000h,0f8h,0ffh,007h,000h,0f0h,07fh,00bh,080h,0e0h,03fh,008h,0c0h,0e0h,01fh	; a9e4  ...........?....
	defb 010h,040h,0c7h,01fh,000h,040h,0efh,01fh,018h,006h,000h,000h,000h,07fh,0ffh,0ffh	; a9f4  .@...@..........
	defb 000h,000h,000h,03fh,0ffh,0ffh,0c0h,000h,000h,00fh,0ffh,0ffh,0f0h,000h,000h,007h	; aa04  ...?............
	defb 0ffh,0ffh,0c0h,000h,000h,007h,0ffh,0ffh,098h,000h,000h,003h,0ffh,0ffh,03ch,000h	; aa14  ..............<.
	defb 000h,000h,0ffh,0ffh,07dh,000h,000h,000h,07fh,0ffh,01fh,080h,000h,080h,03fh,0ffh	; aa24  ....}.........?.
	defb 007h,0c0h,000h,0e0h,01fh,0ffh,001h,0e0h,000h,0f8h,007h,0ffh,000h,040h,000h,0feh	; aa34  .............@..
	defb 003h,0ffh,000h,000h,000h,0ffh,081h,0ffh,000h,002h,000h,0ffh,0e0h,07fh,000h,007h	; aa44  ................
	defb 080h,0ffh,0f0h,03fh,000h,005h,040h,0ffh,0f0h,01fh,000h,008h,0a0h,0ffh,0e2h,00fh	; aa54  ...?..@.........
	defb 000h,000h,000h,0ffh,0f7h,01fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh	; aa64  ................
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; aa74  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,018h,006h,000h,000h,000h,0ffh	; aa84  ................
	defb 0ffh,0feh,000h,000h,001h,0ffh,0ffh,0fch,000h,000h,003h,0ffh,0ffh,0f0h,000h,000h	; aa94  ................
	defb 00fh,0ffh,0ffh,0e0h,000h,000h,003h,0ffh,0ffh,0e0h,000h,000h,019h,0ffh,0ffh,0c0h	; aaa4  ................
	defb 000h,000h,03ch,0ffh,0ffh,000h,000h,000h,0beh,0ffh,0feh,000h,000h,001h,0f8h,0ffh	; aab4  ..<.............
	defb 0fch,001h,000h,003h,0e0h,0ffh,0f8h,007h,000h,007h,0c0h,0ffh,0f0h,01fh,000h,001h	; aac4  ................
	defb 000h,0ffh,0e0h,03fh,000h,000h,000h,0ffh,080h,07fh,000h,060h,000h,0feh,001h,0ffh	; aad4  ...?.......`....
	defb 001h,0f0h,000h,0fch,003h,0ffh,002h,090h,000h,0f8h,007h,0ffh,005h,008h,000h,0f0h	; aae4  ................
	defb 063h,0ffh,000h,000h,000h,0f8h,0f7h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; aaf4  c...............
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh	; ab04  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,010h,004h,000h,000h	; ab14  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0fch,08fh,000h,000h,0f8h,007h,000h,000h	; ab24  ................
	defb 0f8h,00fh,001h,0e0h,0f0h,00fh,001h,0e0h,0f0h,00fh,002h,040h,0f8h,01fh,003h,0e0h	; ab34  ...........@....
	defb 0f8h,00fh,003h,0e0h,0f8h,00fh,002h,0e0h,0f8h,00fh,003h,000h,0f8h,01fh,003h,0c0h	; ab44  ................
	defb 0f0h,01fh,001h,0e0h,0f0h,00fh,000h,000h,0f8h,01fh,000h,000h,0ffh,0ffh,010h,004h	; ab54  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f1h,03fh,000h,000h,0e0h,01fh	; ab64  ...........?....
	defb 000h,000h,0f0h,01fh,007h,080h,0f0h,00fh,007h,080h,0f0h,00fh,002h,040h,0f8h,01fh	; ab74  .............@..
	defb 007h,0c0h,0f0h,01fh,007h,0c0h,0f0h,01fh,007h,040h,0f0h,01fh,000h,0c0h,0f8h,01fh	; ab84  .........@......
	defb 003h,0c0h,0f8h,00fh,007h,080h,0f0h,00fh,000h,000h,0f8h,01fh,000h,000h,0ffh,0ffh	; ab94  ................
	defb 010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f1h,03fh,000h,000h	; aba4  .............?..
	defb 0e0h,01fh,000h,000h,0f0h,01fh,007h,080h,0f0h,00fh,007h,080h,0f0h,00fh,002h,040h	; abb4  ...............@
	defb 0f8h,01fh,007h,0c0h,0f0h,01fh,007h,0c0h,0f0h,01fh,007h,040h,0f0h,01fh,000h,0c0h	; abc4  ...........@....
	defb 0f8h,01fh,003h,0c0h,0f8h,00fh,007h,080h,0f0h,00fh,000h,000h,0f8h,01fh,000h,000h	; abd4  ................
	defb 0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0fch,08fh	; abe4  ................
	defb 000h,000h,0f8h,007h,000h,000h,0f8h,00fh,001h,0e0h,0f0h,00fh,001h,0e0h,0f0h,00fh	; abf4  ................
	defb 002h,040h,0f8h,01fh,003h,0e0h,0f8h,00fh,003h,0e0h,0f8h,00fh,002h,0e0h,0f8h,00fh	; ac04  .@..............
	defb 003h,000h,0f8h,01fh,003h,0c0h,0f0h,01fh,001h,0e0h,0f0h,00fh,000h,000h,0f8h,01fh	; ac14  ................
	defb 000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; ac24  ................
	defb 0f1h,03fh,000h,000h,0e0h,01fh,000h,000h,0f0h,01fh,007h,080h,0f0h,00fh,007h,080h	; ac34  .?..............
	defb 0f0h,00fh,002h,040h,0f8h,01fh,007h,0c0h,0f0h,01fh,007h,0c0h,0f0h,01fh,007h,040h	; ac44  ...@...........@
	defb 0f0h,01fh,000h,0c0h,0f8h,01fh,003h,0c0h,0f8h,00fh,007h,080h,0f0h,00fh,000h,000h	; ac54  ................
	defb 0f8h,01fh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; ac64  ................
	defb 000h,000h,0fch,08fh,000h,000h,0f8h,007h,000h,000h,0f8h,00fh,001h,0e0h,0f0h,00fh	; ac74  ................
	defb 001h,0e0h,0f0h,00fh,002h,040h,0f8h,01fh,003h,0e0h,0f8h,00fh,003h,0e0h,0f8h,00fh	; ac84  .....@..........
	defb 002h,0e0h,0f8h,00fh,003h,000h,0f8h,01fh,003h,0c0h,0f0h,01fh,001h,0e0h,0f0h,00fh	; ac94  ................
	defb 000h,000h,0f8h,01fh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh,000h,000h	; aca4  ................
	defb 0ffh,0ffh,000h,000h,0f8h,0ffh,007h,000h,0e0h,03fh,011h,0c0h,0c0h,01fh,023h,0a0h	; acb4  .........?....#.
	defb 080h,00fh,024h,060h,080h,00fh,05ch,070h,000h,007h,044h,0f0h,000h,007h,00ah,020h	; acc4  ..$`..\p..D.... 
	defb 080h,00fh,022h,0a0h,080h,00fh,001h,0c0h,0c0h,01fh,005h,000h,0e0h,03fh,000h,000h	; acd4  .."..........?..
	defb 0f8h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h,0ffh,0ffh	; ace4  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,0f8h,0ffh,007h,000h,0e0h,03fh,014h,0c0h,0c0h,01fh	; acf4  ...........?....
	defb 03ch,060h,080h,00fh,03ch,0e0h,080h,00fh,053h,090h,000h,007h,043h,090h,000h,007h	; ad04  <`..<...S...C...
	defb 00ah,060h,080h,00fh,02ch,0e0h,080h,00fh,000h,0c0h,0c0h,01fh,005h,000h,0e0h,03fh	; ad14  .`..,..........?
	defb 000h,000h,0f8h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,010h,004h,000h,000h	; ad24  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f8h,0ffh,007h,000h,0e0h,03fh,01ch,0c0h	; ad34  .............?..
	defb 0c0h,01fh,037h,0a0h,080h,00fh,023h,0a0h,080h,00fh,053h,050h,000h,007h,044h,070h	; ad44  ..7...#...SP..Dp
	defb 000h,007h,00ch,020h,080h,00fh,002h,0a0h,080h,00fh,011h,0c0h,0c0h,01fh,005h,000h	; ad54  ... ............
	defb 0e0h,03fh,000h,000h,0f8h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,008h,00ah	; ad64  .?..............
	defb 000h,000h,000h,000h,000h,0ffh,0b7h,0f1h,0bah,0ffh,000h,000h,000h,000h,000h,0fah	; ad74  ................
	defb 082h,000h,004h,03fh,000h,000h,000h,000h,000h,0f0h,000h,000h,000h,007h,000h,000h	; ad84  ...?............
	defb 000h,000h,000h,0c0h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,0f4h,000h,000h	; ad94  ................
	defb 010h,02fh,000h,000h,000h,000h,000h,0fah,0cbh,085h,0adh,07fh,000h,000h,000h,000h	; ada4  ./..............
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; adb4  ................
	defb 008h,004h,000h,000h,0f0h,00fh,000h,000h,0c0h,003h,000h,000h,0f0h,00fh,000h,000h	; adc4  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; add4  ................
	defb 0ffh,0ffh	; ade4

; ----------------------------------------------------------------------
; DATOS conos: Los 18: dibujo, estado (bit 0, pasado; 6, quitado; 7, a la
;   vista), linea y columna
;   0xade6..0xae76  (144 bytes)
DATA_conos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ade6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; adee  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; adf6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; adfe  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae06  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae0e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae16  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae1e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae26  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae2e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae36  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae3e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae46  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae4e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae56  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae5e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae66  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae6e  ........

; ----------------------------------------------------------------------
; DATOS sombras_de_conos: Sus sombras
;   0xae76..0xaf06  (144 bytes)
DATA_sombras_de_conos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae76  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae7e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae86  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae8e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae96  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae9e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aea6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aeae  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aeb6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aebe  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aec6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aece  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aed6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aede  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aee6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aeee  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aef6  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aefe  ........

; ----------------------------------------------------------------------
; DATOS marcas_del_suelo: Las tres de la salida
;   0xaf06..0xaf1e  (24 bytes)
DATA_marcas_del_suelo:
	defb 008h,000h,096h,000h,036h,000h,000h,000h	; af06  ....6...
	defb 008h,000h,096h,000h,04eh,000h,000h,000h	; af0e  ....N...
	defb 008h,000h,096h,000h,066h,000h,000h,000h	; af16  ....f...

; ----------------------------------------------------------------------
; DATOS balon_segun_mira: De cada direccion, columna y linea del balon en los
;   pies
;   0xaf1e..0xaf3e  (32 bytes)
DATA_balon_segun_mira:
	defw 0fff9h,00008h	; af1e
	defw 0fffeh,00000h	; af22
	defw 00006h,0fffbh	; af26
	defw 0000eh,00000h	; af2a
	defw 00013h,00008h	; af2e
	defw 0000eh,0000eh	; af32
	defw 00006h,00011h	; af36
	defw 0fffeh,0000fh	; af3a

; ----------------------------------------------------------------------
; DATOS balon_al_tocarlo: Lo mismo justo al tocarlo
;   0xaf3e..0xaf5e  (32 bytes)
DATA_balon_al_tocarlo:
	defw 0fff2h,00008h	; af3e
	defw 0fff9h,0fffbh	; af42
	defw 00006h,0fff4h	; af46
	defw 00013h,0fffbh	; af4a
	defw 0001eh,00008h	; af4e
	defw 00013h,00013h	; af52
	defw 00006h,00018h	; af56
	defw 0fff9h,00014h	; af5a

; ----------------------------------------------------------------------
; DATOS impulso_del_toque: Lo que se mueve en los primeros pasos
;   0xaf5e..0xaf7e  (32 bytes)
DATA_impulso_del_toque:
	defw 0fff7h,00000h	; af5e
	defw 0fffah,0fffah	; af62
	defw 00000h,0fff7h	; af66
	defw 00006h,0fffah	; af6a
	defw 00009h,00000h	; af6e
	defw 00006h,00006h	; af72
	defw 00000h,00009h	; af76
	defw 0fffah,00006h	; af7a

; ----------------------------------------------------------------------
; DATOS impulso_despues: Y luego
;   0xaf7e..0xaf9e  (32 bytes)
DATA_impulso_despues:
	defw 0ffffh,00000h	; af7e
	defw 0ffffh,0ffffh	; af82
	defw 00000h,0ffffh	; af86
	defw 00001h,0ffffh	; af8a
	defw 00001h,00000h	; af8e
	defw 00001h,00001h	; af92
	defw 00000h,00001h	; af96
	defw 0ffffh,00001h	; af9a

; ----------------------------------------------------------------------
; DATOS fichas_del_toque: El balon y su sombra en el control
;   0xaf9e..0xafae  (16 bytes)
DATA_fichas_del_toque:
	defb 01ch,0c0h,000h,000h,000h,000h,000h,000h	; af9e  ........
	defb 020h,0c0h,000h,000h,000h,000h,000h,000h	; afa6   .......

; ----------------------------------------------------------------------
; DATOS poses_por_sitio: La pose que hace falta en cada sitio: 1, 5; 2, 2; 3,
;   12; 4, 1; 5, 13; 6, 3; 7, 7
;   0xafae..0xafb6  (8 bytes)
DATA_poses_por_sitio:
	defb 000h,005h,002h,00ch,001h,00dh,003h,007h	; afae  ........

; ----------------------------------------------------------------------
; DATOS tabla_recorridos: De cada sitio (del 1 al 7) a cada otro, el recorrido
;   del balon
;   0xafb6..0xb026  (112 bytes)
DATA_tabla_recorridos:
	defw 0b040h,0b0a4h,0b044h,0b040h,0b040h,0b040h,0b040h,0b040h	; afb6
	defw 0b040h,0b05ah,0b0b4h,0b064h,0b040h,0b040h,0b040h,0b040h	; afc6
	defw 0b040h,0b040h,0b07ah,0b0c4h,0b084h,0b040h,0b040h,0b040h	; afd6
	defw 0b026h,0b040h,0b040h,0b09ah,0b0d2h,0b09eh,0b040h,0b040h	; afe6
	defw 0b040h,0b040h,0b040h,0b040h,0b082h,0b0c2h,0b07eh,0b040h	; aff6
	defw 0b040h,0b040h,0b040h,0b040h,0b040h,0b062h,0b0b2h,0b05eh	; b006
	defw 0b0e0h,0b040h,0b040h,0b040h,0b026h,0b040h,0b042h,0b0a2h	; b016

; ----------------------------------------------------------------------
; DATOS recorridos: Parejas de linea y columna. Con el bit 7, el balon ya esta
;   del otro lado; 255, acaba, y 0, 200 y los demas dicen como seguir
;   0xb026..0xb110  (234 bytes)
DATA_recorridos:
	defb 000h,023h,001h,023h,002h,023h,003h,023h,004h,023h,006h,023h,00ah,023h,00dh,023h	; b026  .#.#.#.#.#.#.#.#
	defb 013h,023h,01bh,023h,027h,023h,038h,023h,0ffh,000h,0ffh,0c8h,0ffh,000h,05dh,00fh	; b036  .#.#'#8#......].
	defb 03ch,00fh,02fh,011h,02bh,012h,029h,013h,028h,094h,029h,015h,02bh,016h,02fh,017h	; b046  <./.+.).(.).+./.
	defb 039h,018h,054h,019h,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,054h,019h	; b056  9.T...........T.
	defb 032h,019h,025h,01ah,021h,01ah,01fh,01bh,01eh,09bh,01fh,01ch,020h,01dh,023h,01dh	; b066  2.%.!....... .#.
	defb 02ah,01eh,039h,01eh,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,039h,01eh	; b076  *.9...........9.
	defb 02ah,01fh,01fh,01fh,01bh,020h,01ah,020h,019h,0a1h,01ah,022h,01bh,022h,01fh,023h	; b086  *.... . ...".".#
	defb 02ah,023h,038h,023h,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,05dh,00fh	; b096  *#8#..........].
	defb 03ch,00fh,02fh,00fh,02bh,00fh,029h,00fh,028h,08fh,0ffh,0ffh,0ffh,000h,054h,019h	; b0a6  <./.+.).(.....T.
	defb 032h,019h,025h,019h,021h,019h,01fh,019h,01eh,099h,0ffh,0ffh,0ffh,000h,039h,01eh	; b0b6  2.%.!.........9.
	defb 02ah,01eh,01fh,01eh,01bh,01eh,01ah,01eh,019h,09eh,0ffh,0ffh,038h,023h,02ah,023h	; b0c6  *...........8#*#
	defb 01fh,023h,01bh,023h,01ah,023h,019h,0a3h,0ffh,0ffh,037h,000h,04fh,000h,078h,000h	; b0d6  .#.#.#....7.O.x.
	defb 06bh,000h,067h,000h,065h,000h,064h,000h,065h,000h,067h,000h,06bh,000h,078h,000h	; b0e6  k.g.e.d.e.g.k.x.
	defb 071h,000h,06fh,000h,06eh,000h,06fh,000h,071h,000h,078h,000h,074h,000h,073h,000h	; b0f6  q.o.n.o.q.x.t.s.
	defb 074h,000h,078h,000h,076h,000h,078h,000h,0ffh,000h	; b106  t.x.v.x...

; ----------------------------------------------------------------------
; DATOS estirada_2: Potencia de 20 a 27
;   0xb110..0xb200  (240 bytes)
DATA_estirada_2:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b110  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,01bh,00bh,000h,01fh,019h,004h,000h,01dh,015h,004h,000h	; b120  ! ..!...........
	defb 024h,012h,005h,001h,02dh,00eh,005h,001h,03ah,00bh,006h,001h,03ah,00ah,006h,001h	; b130  $...-...:...:...
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; b140  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,021h,01bh,00bh,000h	; b150  ) ..) ..! ..!...
	defb 025h,015h,004h,001h,030h,013h,005h,001h,03ah,00fh,006h,001h,03ah,010h,006h,001h	; b160  %...0...:...:...
	defb 029h,020h,000h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b170  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,02ah,020h,001h,000h,022h,020h,002h,000h	; b180  ) ..) ..* .." ..
	defb 022h,020h,002h,001h,022h,020h,002h,001h,022h,020h,002h,001h,022h,020h,002h,001h	; b190  " .." .." .." ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h	; b1a0  ) ..) ..) ..) ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,021h,020h,002h,000h,021h,025h,00ch,000h	; b1b0  ) ..) ..! ..!%..
	defb 025h,027h,007h,001h,030h,026h,008h,001h,03ah,026h,009h,001h,03ah,028h,009h,001h	; b1c0  %'..0&..:&..:(..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b1d0  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,025h,00ch,000h,01fh,026h,007h,000h,01dh,02ch,007h,000h	; b1e0  ! ..!%...&...,..
	defb 024h,02ah,008h,001h,02dh,02ah,008h,001h,03ah,02bh,009h,001h,03ah,02ch,009h,001h	; b1f0  $*..-*..:+..:,..

; ----------------------------------------------------------------------
; DATOS estirada_3: Potencia de 28 a 35
;   0xb200..0xb2f0  (240 bytes)
DATA_estirada_3:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b200  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,01bh,00bh,000h,01fh,018h,004h,000h,025h,015h,004h,000h	; b210  ! ..!.......%...
	defb 02ch,012h,005h,001h,034h,00eh,006h,001h,03ah,00dh,006h,001h,03ah,00ch,006h,001h	; b220  ,...4...:...:...
	defb 029h,020h,001h,000h,029h,020h,000h,000h,02ah,01fh,001h,000h,02bh,01eh,000h,000h	; b230  ) ..) ..*...+...
	defb 02ch,01ch,001h,000h,02eh,01ah,000h,000h,030h,018h,001h,000h,02ah,016h,002h,000h	; b240  ,.......0...*...
	defb 02ah,014h,002h,001h,02ah,014h,002h,001h,02ah,014h,002h,001h,02ah,014h,002h,001h	; b250  *...*...*...*...
	defb 029h,020h,000h,000h,029h,020h,000h,000h,02ah,020h,001h,000h,02bh,020h,000h,000h	; b260  ) ..) ..* ..+ ..
	defb 02ch,020h,001h,000h,02eh,020h,000h,000h,030h,020h,001h,000h,02ah,020h,002h,000h	; b270  , ... ..0 ..* ..
	defb 02ah,020h,002h,001h,02ah,020h,002h,001h,02ah,020h,002h,001h,02ah,020h,002h,001h	; b280  * ..* ..* ..* ..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,02ah,021h,001h,000h,02bh,022h,000h,000h	; b290  ) ..) ..*!..+"..
	defb 02ch,024h,001h,000h,02eh,026h,000h,000h,030h,028h,001h,000h,02ah,02ah,002h,000h	; b2a0  ,$...&..0(..**..
	defb 02ah,02ch,002h,001h,02ah,02ch,002h,001h,02ah,02ch,002h,001h,02ah,02ch,002h,001h	; b2b0  *,..*,..*,..*,..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b2c0  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,025h,00ch,000h,01fh,027h,007h,000h,025h,02ch,007h,000h	; b2d0  ! ..!%...'..%,..
	defb 02ch,02ah,008h,001h,034h,02ah,009h,001h,03ah,02bh,009h,001h,03ah,02ch,009h,001h	; b2e0  ,*..4*..:+..:,..

; ----------------------------------------------------------------------
; DATOS estirada_4: Potencia de 36 a 47
;   0xb2f0..0xb3e0  (240 bytes)
DATA_estirada_4:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b2f0  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,01bh,00bh,000h,020h,018h,004h,000h,026h,015h,004h,000h	; b300  ! ..!... ...&...
	defb 030h,012h,005h,001h,03ah,00eh,006h,001h,038h,00dh,006h,001h,03ah,00ch,006h,001h	; b310  0...:...8...:...
	defb 029h,020h,000h,000h,02ah,020h,001h,000h,02bh,01fh,000h,000h,02bh,01eh,000h,000h	; b320  ) ..* ..+...+...
	defb 02dh,01ch,001h,000h,030h,01ah,000h,000h,033h,018h,001h,000h,02ch,016h,002h,000h	; b330  -...0...3...,...
	defb 02eh,014h,002h,001h,02eh,014h,002h,001h,02eh,014h,002h,001h,02eh,014h,002h,001h	; b340  ................
	defb 029h,020h,000h,000h,02ah,020h,001h,000h,02bh,020h,000h,000h,02bh,020h,000h,000h	; b350  ) ..* ..+ ..+ ..
	defb 02dh,020h,001h,000h,030h,020h,000h,000h,033h,020h,001h,000h,02ch,020h,002h,000h	; b360  - ..0 ..3 .., ..
	defb 02eh,020h,002h,001h,02eh,020h,002h,001h,02eh,020h,002h,001h,02eh,020h,002h,001h	; b370  . ... ... ... ..
	defb 029h,020h,000h,000h,02ah,020h,001h,000h,02bh,021h,000h,000h,02bh,022h,000h,000h	; b380  ) ..* ..+!..+"..
	defb 02dh,024h,001h,000h,030h,026h,000h,000h,033h,028h,001h,000h,02ch,02ah,002h,000h	; b390  -$..0&..3(..,*..
	defb 02eh,02ch,002h,001h,02eh,02ch,002h,001h,02eh,02ch,002h,001h,02eh,02ch,002h,001h	; b3a0  .,...,...,...,..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b3b0  ) ..) ..) ..) ..
	defb 021h,020h,002h,000h,021h,025h,00ch,000h,020h,027h,007h,000h,026h,02ch,007h,000h	; b3c0  ! ..!%.. '..&,..
	defb 030h,02ah,008h,001h,03ah,02ah,009h,001h,038h,02bh,009h,001h,03ah,02ch,009h,001h	; b3d0  0*..:*..8+..:,..

; ----------------------------------------------------------------------
; DATOS estirada_5: Potencia de 48
;   0xb3e0..0xb4d0  (240 bytes)
DATA_estirada_5:
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b3e0  ) ..) ..) ..) ..
	defb 021h,01bh,00bh,000h,023h,018h,004h,000h,026h,016h,004h,000h,029h,012h,005h,000h	; b3f0  !...#...&...)...
	defb 038h,012h,006h,001h,03ah,011h,006h,001h,039h,010h,006h,001h,03ah,010h,006h,001h	; b400  8...:...9...:...
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,01fh,000h,000h,029h,01eh,001h,000h	; b410  ) ..) ..)...)...
	defb 029h,01ch,000h,000h,029h,01ah,001h,000h,029h,018h,000h,000h,029h,016h,001h,000h	; b420  )...)...)...)...
	defb 031h,014h,003h,001h,031h,014h,003h,001h,031h,014h,003h,001h,031h,014h,003h,001h	; b430  1...1...1...1...
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,000h,000h,029h,020h,001h,000h	; b440  ) ..) ..) ..) ..
	defb 029h,020h,000h,000h,029h,020h,000h,000h,031h,020h,003h,000h,031h,020h,003h,000h	; b450  ) ..) ..1 ..1 ..
	defb 031h,020h,003h,001h,031h,020h,003h,001h,031h,020h,003h,001h,031h,020h,003h,001h	; b460  1 ..1 ..1 ..1 ..
	defb 029h,020h,001h,000h,029h,020h,001h,000h,029h,021h,000h,000h,029h,022h,001h,000h	; b470  ) ..) ..)!..)"..
	defb 029h,024h,000h,000h,029h,026h,001h,000h,029h,028h,000h,000h,029h,02ah,001h,000h	; b480  )$..)&..)(..)*..
	defb 031h,02ch,003h,001h,031h,02ch,003h,001h,031h,02ch,003h,001h,031h,02ch,003h,001h	; b490  1,..1,..1,..1,..
	defb 029h,020h,001h,000h,029h,020h,000h,000h,029h,020h,001h,000h,029h,020h,001h,000h	; b4a0  ) ..) ..) ..) ..
	defb 021h,025h,00ch,000h,023h,028h,007h,000h,026h,02ah,007h,000h,029h,026h,008h,000h	; b4b0  !%..#(..&*..)&..
	defb 038h,026h,009h,001h,03ah,027h,009h,001h,039h,028h,009h,001h,03ah,028h,009h,001h	; b4c0  8&..:'..9(..:(..

; ----------------------------------------------------------------------
; DATOS fichas_en_juego: Las fichas de lo que se mueve, 14 bytes cada una:
;   dibujo, estado, linea y columna, lo que mide y donde esta en la pantalla.
;   El jugador, el balon, su sombra, donde cae, el companiero, la flecha, la
;   marca, la porteria, el portero, los destinos, las de salida y las cuatro
;   de los penaltis
;   0xb4d0..0xb5da  (266 bytes)
DATA_fichas_en_juego:
	defb 005h,0c0h,028h,000h,060h,000h,006h,002h,028h,000h,000h,000h,000h,000h	; b4d0  ..(.`...(.....
	defb 001h,0c0h,028h,000h,056h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4de  ..(.V.........
	defb 001h,0c0h,028h,000h,056h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ec  ..(.V.........
	defb 016h,0c0h,047h,001h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fa  ..G.$.........
	defb 005h,0c0h,068h,001h,00ah,000h,000h,000h,028h,000h,000h,000h,000h,000h	; b508  ..h.....(.....
	defb 010h,0c0h,047h,001h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b516  ..G.$.........
	defb 015h,0c0h,048h,001h,024h,000h,006h,002h,000h,000h,000h,000h,000h,000h	; b524  ..H.$.........
	defb 00fh,0c0h,030h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b532  ..0. .........
	defb 014h,0c0h,028h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ..(. .........
	defb 013h,0c0h,047h,001h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54e  ..G.$.........
	defb 014h,0c0h,028h,001h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55c  ..(.(.........
	defb 005h,0c0h,028h,000h,060h,000h,006h,002h,028h,000h,000h,000h,000h,000h	; b56a  ..(.`...(.....
	defb 001h,0c0h,028h,000h,056h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b578  ..(.V.........
	defb 00fh,0c0h,030h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b586  ..0. .........
	defb 014h,0c0h,028h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b594  ..(. .........
	defb 032h,0c0h,048h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a2  2.H. .........
	defb 02eh,0c0h,098h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  .... .........
	defb 021h,0c0h,02ah,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5be  !.*. .........
	defb 020h,0c0h,080h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cc   ... .........

; ----------------------------------------------------------------------
; DATOS mapa_regates: Cuatro filas de 23 fichas que se repiten
;   0xb5da..0xb636  (92 bytes)
DATA_mapa_regates:
	defb 001h,000h,001h,001h,000h,001h,000h,000h,001h,000h,001h,002h,001h,000h,001h,000h,000h,001h,001h,000h,001h,001h,000h	; b5da  .......................
	defb 001h,001h,001h,000h,001h,001h,000h,001h,001h,001h,000h,002h,001h,001h,000h,000h,001h,001h,000h,001h,001h,000h,001h	; b5f1  .......................
	defb 004h,003h,003h,004h,003h,004h,004h,003h,003h,004h,004h,005h,003h,004h,003h,003h,003h,004h,004h,004h,003h,004h,004h	; b608  .......................
	defb 004h,004h,004h,004h,004h,003h,004h,004h,003h,004h,003h,005h,004h,004h,003h,003h,004h,004h,003h,004h,004h,003h,004h	; b61f  .......................

; ----------------------------------------------------------------------
; DATOS mapa_campo_grande: 18 filas de 10 fichas
;   0xb636..0xb6ea  (180 bytes)
DATA_mapa_campo_grande:
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b636  ..........
	defb 00fh,006h,007h,007h,007h,007h,007h,007h,008h,00fh	; b640  ..........
	defb 025h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00bh,025h	; b64a  %........%
	defb 026h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00bh,026h	; b654  &........&
	defb 00dh,00ch,00dh,00dh,00dh,00dh,00dh,00dh,00eh,00dh	; b65e  ..........
	defb 000h,001h,000h,000h,001h,000h,001h,001h,000h,000h	; b668  ..........
	defb 003h,004h,004h,003h,004h,003h,003h,004h,004h,003h	; b672  ..........
	defb 000h,001h,000h,000h,001h,000h,001h,001h,000h,000h	; b67c  ..........
	defb 001h,001h,001h,000h,000h,001h,000h,001h,001h,000h	; b686  ..........
	defb 010h,011h,010h,011h,010h,011h,010h,010h,011h,010h	; b690  ..........
	defb 011h,012h,012h,012h,018h,018h,013h,013h,013h,011h	; b69a  ..........
	defb 010h,016h,016h,014h,017h,017h,015h,019h,019h,011h	; b6a4  ..........
	defb 010h,016h,014h,017h,01bh,01ch,017h,015h,019h,010h	; b6ae  ..........
	defb 011h,016h,010h,011h,010h,010h,010h,011h,019h,010h	; b6b8  ..........
	defb 010h,016h,011h,010h,011h,011h,010h,010h,019h,011h	; b6c2  ..........
	defb 010h,016h,010h,011h,01fh,020h,011h,010h,019h,010h	; b6cc  ..... ....
	defb 011h,016h,011h,021h,010h,011h,023h,011h,019h,011h	; b6d6  ...!..#...
	defb 010h,01dh,017h,022h,01ah,017h,024h,017h,01eh,010h	; b6e0  ..."..$...

; ----------------------------------------------------------------------
; DATOS cosenos: El coseno de 0 a 89 grados, por 256; el 0 del principio
;   quiere decir 256
;   0xb6ea..0xb744  (90 bytes)
DATA_cosenos:
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0fdh,0fch,0fbh,0fah,0f9h,0f8h,0f7h	; b6ea  ................
	defb 0f6h,0f5h,0f3h,0f2h,0f1h,0efh,0edh,0ech,0eah,0e8h,0e6h,0e4h,0e2h,0e0h,0deh,0dbh	; b6fa  ................
	defb 0d9h,0d7h,0d4h,0d2h,0cfh,0cch,0cah,0c7h,0c4h,0c1h,0beh,0bbh,0b8h,0b5h,0b2h,0afh	; b70a  ................
	defb 0abh,0a8h,0a5h,0a1h,09eh,09ah,096h,093h,08fh,08bh,088h,084h,080h,07ch,078h,074h	; b71a  .............|xt
	defb 070h,06ch,068h,064h,060h,05ch,058h,053h,04fh,04bh,047h,042h,03eh,03ah,035h,031h	; b72a  plhd`\XSOKGB>:51
	defb 02ch,028h,024h,01fh,01bh,016h,012h,00dh,009h,004h	; b73a  ,($.......

; ----------------------------------------------------------------------
; DATOS alturas_de_vuelo: Altura del balon y tamanio, cuadro a cuadro; se
;   recorre al subir y al bajar
;   0xb744..0xb764  (32 bytes)
DATA_alturas_de_vuelo:
	defb 000h,000h	; b744
	defb 001h,001h	; b746
	defb 001h,000h	; b748
	defb 001h,001h	; b74a
	defb 001h,000h	; b74c
	defb 002h,005h	; b74e
	defb 002h,006h	; b750
	defb 002h,007h	; b752
	defb 002h,008h	; b754
	defb 003h,005h	; b756
	defb 003h,006h	; b758
	defb 003h,007h	; b75a
	defb 004h,009h	; b75c
	defb 004h,00ah	; b75e
	defb 005h,00bh	; b760
	defb 005h,00ch	; b762

; ----------------------------------------------------------------------
; DATOS resto_b764: Restos de otras tablas
;   0xb764..0xb76f  (11 bytes)
DATA_resto_b764:
	defb 005h,009h,06eh,0b7h,000h,000h,05ah,000h,00ah,000h,0c9h	; b764  ..n...Z....

; ======================================================================
; CODIGO 0xb76f..0xb829  (186 bytes)
; ======================================================================


espera_cuadro:		; Un cuadro y un poco mas
	ei			;b76f
	halt			;b770
	ld hl,001f4h		;b771   ; quinientas vueltas
L_B774:
	dec hl			;b774
	ld a,l			;b775
	or h			;b776
	jr nz,L_B774		;b777   ; han pasado las quinientas
	ret			;b779
pinta_pantalla_de_prueba:		; El marco, si no estaba, los aciertos que hacen falta y los que lleva
	ld a,(04134h)		;b77a   ; marco puesto
	and a			;b77d
	jr nz,L_B786		;b77e   ; si marco puesto no es 0
	call apaga_pantalla		;b780   ; a oscuras mientras se pinta
	call pinta_marco		;b783
L_B786:
	ld a,001h		;b786   ; numeros dobles
	ld (0b8ffh),a		;b788   ; letra doble
	ld hl,0190dh		;b78b   ; fila 13, columna 25
	ld (0b8c0h),hl		;b78e   ; posicion
	ld a,(05529h)		;b791   ; los que hacen falta
	call escribe_byte		;b794
	xor a			;b797
	ld (0b8ffh),a		;b798   ; letra doble
	call escribe_aciertos		;b79b   ; y los que lleva
	ld a,001h		;b79e
	ld (04134h),a		;b7a0   ; marco puesto
	jp enciende_pantalla		;b7a3
pinta_titulo:
	ld ix,0b851h		;b7a6   ; trozo del titulo
	ld b,001h		;b7aa
	call pinta_trozos_de_marco		;b7ac
	ld hl,04738h		;b7af
	jp escribe		;b7b2
pinta_marco:		; Cuatro trozos y los colores de las 23 filas de arriba
	ld ix,0b829h		;b7b5   ; trozos del marco
	ld b,004h		;b7b9
	call pinta_trozos_de_marco		;b7bb
	ld hl,00000h		;b7be
	ld (0c9d2h),hl		;b7c1   ; p1
	ld b,017h		;b7c4   ; 23 filas
	ld c,020h		;b7c6   ; 32 columnas
	ld hl,0e90eh		;b7c8   ; sus atributos
	jp pinta_colores		;b7cb
pinta_trozos_de_marco:		; B trozos desde IX
	push bc			;b7ce
	push ix		;b7cf
	ld l,(ix+000h)		;b7d1   ; de donde sale
	ld h,(ix+001h)		;b7d4   ; el byte alto
	ld (0c9d2h),hl		;b7d7   ; p1
	ld l,(ix+002h)		;b7da   ; donde va
	ld h,(ix+003h)		;b7dd   ; el byte alto
	ld (0c9d4h),hl		;b7e0   ; p2
	ld l,(ix+004h)		;b7e3   ; sus lineas
	ld h,000h		;b7e6
	ld (0c9dah),hl		;b7e8   ; p5
	ld l,(ix+006h)		;b7eb   ; su ancho
	ld h,000h		;b7ee
	ld (0c9dch),hl		;b7f0   ; p6
	push ix		;b7f3   ; lo pinta
	call pinta_puntos		;b7f5
	pop ix		;b7f8
	ld l,(ix+008h)		;b7fa   ; con colores?
	ld h,(ix+009h)		;b7fd   ; el byte alto
	ld a,h			;b800
	or l			;b801
	jr z,L_B81E		;b802
	ld e,(ix+000h)		;b804   ; de donde sale
	ld d,(ix+001h)		;b807   ; el byte alto
	ld (0c9d2h),de		;b80a   ; p1
	ld c,(ix+006h)		;b80e   ; su ancho
	ld a,(ix+004h)		;b811   ; sus lineas
	srl a		;b814   ; lineas entre ocho: filas
	srl a		;b816
	srl a		;b818
	ld b,a			;b81a
	call pinta_colores		;b81b   ; y los pone
L_B81E:
	pop ix		;b81e
	ld bc,0000ah		;b820   ; diez bytes por trozo
	add ix,bc		;b823
	pop bc			;b825
	djnz pinta_trozos_de_marco		;b826
fin_trozos:
	ret			;b828

; ----------------------------------------------------------------------
; DATOS trozos_del_marco: Los cuatro del marco de las pruebas: columna y
;   linea, de donde sale, lineas y ancho
;   0xb829..0xb851  (40 bytes)
DATA_trozos_del_marco:
	defw 00000h,0dc9ah,000b8h,00006h,00000h	; b829
	defw 00c00h,0e6aah,00006h,00012h,00000h	; b833
	defw 03000h,0e0eah,000b8h,00008h,00000h	; b83d
	defw 00c9bh,0e704h,0001dh,00012h,00000h	; b847

; ----------------------------------------------------------------------
; DATOS trozo_del_titulo: El rotulo del titulo, y sus colores
;   0xb851..0xb85b  (10 bytes)
DATA_trozo_del_titulo:
	defw 00f00h,0e75eh,00011h,00012h,0ec0eh	; b851

; ----------------------------------------------------------------------
; DATOS resto_b85b: Escribir el texto de abajo y entrar en el enlace de
;   desarrollo. No lo llama nadie
;   0xb85b..0xb86e  (19 bytes)
DATA_resto_b85b:
	defb 0cdh,070h,0bch,0f3h,021h,000h,000h,022h,0c0h,0b8h,021h,06eh,0b8h,0cdh,0b9h,04eh	; b85b  .p..!.."..!n...N
	defb 0c3h,042h,09ch	; b86b

; ----------------------------------------------------------------------
; DATOS texto_enganchado: "PDS ENGANCHADO EN LA 40002-2": lo que veia el
;   programador al arrancar
;   0xb86e..0xb88c  (30 bytes)
DATA_texto_enganchado:
	defb 001h,050h,044h,053h,020h,045h,04eh,047h,041h,04eh,043h,048h,041h,044h,04fh,020h,045h,04eh,020h,04ch,041h,020h,034h,030h,030h,030h,032h,02dh,032h,000h	; b86e  .PDS ENGANCHADO EN LA 40002-2.

; ======================================================================
; CODIGO 0xb88c..0xb8bd  (49 bytes)
; ======================================================================


pausa:		; La interrupcion la llama cuando se pulsa la letra de la pausa: se queda aqui hasta que se vuelve a pulsar
	di			;b88c
	push af			;b88d
	push de			;b88e
	ld a,(0b8bdh)		;b88f   ; solo jugando
	and a			;b892
	jr z,fin_pausa		;b893   ; si no, nada
	ld ix,(0412eh)		;b895   ; teclas elegidas
espera_que_la_suelte:
	call lee_filas		;b899
	ld a,(ix+005h)		;b89c   ; su columna, el byte alto
	call mira_tecla		;b89f
	jr z,espera_que_la_suelte		;b8a2   ; si esta pulsada
espera_que_la_pulse:
	call lee_filas		;b8a4
	ld a,(ix+005h)		;b8a7   ; su columna, el byte alto
	call mira_tecla		;b8aa
	jr nz,espera_que_la_pulse		;b8ad   ; si no esta pulsada
y_que_la_suelte:
	call lee_filas		;b8af
	ld a,(ix+005h)		;b8b2   ; su columna, el byte alto
	call mira_tecla		;b8b5
	jr z,y_que_la_suelte		;b8b8   ; si esta pulsada
fin_pausa:
	pop de			;b8ba
	pop af			;b8bb
	ret			;b8bc

; ----------------------------------------------------------------------
; DATOS se_esta_jugando
;   0xb8bd..0xb8be  (1 bytes)
DATA_se_esta_jugando:
	defb 000h	; b8bd

; ----------------------------------------------------------------------
; DATOS colores_letra: Los de siempre y los de ahora
;   0xb8be..0xb8c0  (2 bytes)
DATA_colores_letra:
	defb 0f1h,0f1h	; b8be

; ----------------------------------------------------------------------
; DATOS sitio_letra: Fila y columna
;   0xb8c0..0xb8c2  (2 bytes)
DATA_sitio_letra:
	defb 000h,000h	; b8c0

; ----------------------------------------------------------------------
; DATOS filas_del_teclado: Las nueve filas del teclado y los dos mandos
;   0xb8c2..0xb8cd  (11 bytes)
DATA_filas_del_teclado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c2  ...........

; ----------------------------------------------------------------------
; DATOS tecla_y_letra
;   0xb8cd..0xb8cf  (2 bytes)
DATA_tecla_y_letra:
	defb 0ffh,0ffh	; b8cd

; ----------------------------------------------------------------------
; DATOS cuadros: Sube con cada interrupcion
;   0xb8cf..0xb8d2  (3 bytes)
DATA_cuadros:
	defb 070h,000h,000h	; b8cf

; ----------------------------------------------------------------------
; DATOS semilla
;   0xb8d2..0xb8d4  (2 bytes)
DATA_semilla:
	defw 00000h	; b8d2

; ----------------------------------------------------------------------
; DATOS cuentas: Si se paso la multiplicacion y el resto de la division
;   0xb8d4..0xb8d7  (3 bytes)
DATA_cuentas:
	defb 000h,059h,042h	; b8d4

; ----------------------------------------------------------------------
; DATOS lo_tecleado: El nombre del record
;   0xb8d7..0xb913  (60 bytes)
DATA_lo_tecleado:
	defb 000h,000h,077h,003h,000h,005h,041h,050h,000h,000h,000h,000h,000h,000h,000h,000h	; b8d7  ..w...AP........
	defb 000h,000h,00eh,0ffh,0ffh,0fah,040h,002h,000h,000h,000h,040h,000h,012h,003h,000h	; b8e7  ......@....@....
	defb 006h,003h,0c0h,02dh,00ch,02ch,00bh,000h,000h,000h,000h,000h,000h,00ah,000h,000h	; b8f7  ...-.,..........
	defb 0c7h,000h,04fh,000h,0c7h,000h,04fh,020h,000h,000h,000h,000h	; b907  ..O...O ....

; ----------------------------------------------------------------------
; DATOS repeticion: La repeticion de las teclas
;   0xb913..0xb91a  (7 bytes)
DATA_repeticion:
	defb 0ffh,01eh,0ffh,002h,000h,000h,000h	; b913

; ----------------------------------------------------------------------
; DATOS registros_vdp: Los registros del VDP: SCREEN 2
;   0xb91a..0xb924  (10 bytes)
DATA_registros_vdp:
	defb 002h,0e2h,006h,0ffh,003h,036h,007h,001h,0bfh,01bh	; b91a  .....6....

; ----------------------------------------------------------------------
; DATOS letra_de_tecla
;   0xb924..0xb971  (77 bytes)
DATA_letra_de_tecla:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,028h,029h,03ah	; b924  0123456789-=\():
	defb 02ch,03bh,02ch,026h,02fh,040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; b934  ,;,&/@ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; b944  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h,034h,035h,000h,009h,00ah,010h,00bh,00dh	; b954  .....12345......
	defb 020h,014h,015h,016h,010h,002h,001h,009h,051h,041h,04fh,050h,020h	; b964   .......QAOP 

; ----------------------------------------------------------------------
; DATOS ranuras: Las que se van probando al buscar la RAM
;   0xb971..0xb977  (6 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h,000h,000h	; b971

; ----------------------------------------------------------------------
; DATOS texto_ram: Insuficiente RAM!
;   0xb977..0xb98a  (19 bytes)
DATA_texto_ram:
	defb 00dh,049h,06eh,073h,075h,066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h	; b977  .Insuficiente RA
	defb 04dh,021h,0ffh	; b987

; ======================================================================
; CODIGO 0xb98a..0xbaad  (291 bytes)
; ======================================================================


borra_pieza:		; p1 = linea y columna, p5 lineas, p6 bytes de ancho: llena de ceros
	ld hl,(0c9d2h)		;b98a   ; p1
	srl h		;b98d
	ld a,l			;b98f
	add a,008h		;b990
	ld l,a			;b992
	ld a,(0c9dah)		;b993   ; cuantas lineas
	ld c,a			;b996
	ld a,(0c9dch)		;b997   ; p6
	ld b,a			;b99a
	rlc h		;b99b   ; ...x 8
	rlc h		;b99d
	rlc h		;b99f
	ld a,l			;b9a1   ; la linea dentro del caracter
	sub 008h		;b9a2   ; ocho lineas menos: la primera del caracter
	ld l,a			;b9a4
	and 007h		;b9a5   ; la linea dentro del caracter
	or h			;b9a7
	ld d,a			;b9a8
	srl l		;b9a9   ; linea / 8: la fila
	srl l		;b9ab
	srl l		;b9ad
	ld a,l			;b9af
	or 040h		;b9b0   ; bit 6: para escribir
	ld e,a			;b9b2
L_B9B3:
	push bc			;b9b3   ; una columna de ocho puntos
	ld h,d			;b9b4
	ld l,e			;b9b5
	ld a,h			;b9b6   ; la direccion
	di			;b9b7
	nop			;b9b8
	out (099h),a		;b9b9   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;b9bb
	nop			;b9bc
	out (099h),a		;b9bd   ; y el alto, o el numero de registro
	ei			;b9bf
L_B9C0:
	ld a,000h		;b9c0   ; un cero
	nop			;b9c2
	out (098h),a		;b9c3   ; a la VRAM
	inc h			;b9c5   ; la linea de abajo
	ld a,h			;b9c6
	and 007h		;b9c7
	jr nz,L_B9D9		;b9c9   ; sigue en el mismo caracter
	inc l			;b9cb   ; una fila mas abajo
	ld a,h			;b9cc
	sub 008h		;b9cd   ; y vuelve a la primera linea
	ld h,a			;b9cf
	di			;b9d0
	nop			;b9d1
	out (099h),a		;b9d2   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;b9d4
	nop			;b9d5
	out (099h),a		;b9d6   ; y el alto, o el numero de registro
	ei			;b9d8
L_B9D9:
	dec c			;b9d9   ; las que quedan
	jr nz,L_B9C0		;b9da
	ld a,d			;b9dc
	add a,008h		;b9dd   ; la columna de la derecha
	ld d,a			;b9df
	pop bc			;b9e0
	djnz L_B9B3		;b9e1
	ret			;b9e3
pinta_puntos:		; p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
	ld hl,(0c9d2h)		;b9e4   ; donde
	srl h		;b9e7   ; la columna, en caracteres
	ld de,(0c9d4h)		;b9e9   ; de donde
	ld a,(0c9dah)		;b9ed   ; las lineas
	ld c,a			;b9f0
	ld a,(0c9dch)		;b9f1   ; los bytes de ancho
	ld b,a			;b9f4
	push de			;b9f5
	ld a,b			;b9f6
	exx			;b9f7
	pop bc			;b9f8   ; BC = de donde
	ld d,000h		;b9f9   ; E = lo que hay entre una linea y la siguiente
	ld e,a			;b9fb
	exx			;b9fc
	rlc h		;b9fd   ; la columna x 8
	rlc h		;b9ff
	rlc h		;ba01
	ld a,l			;ba03
	and 007h		;ba04   ; la linea dentro del caracter
	or h			;ba06
	ld d,a			;ba07
	srl l		;ba08   ; linea / 8: la fila
	srl l		;ba0a
	srl l		;ba0c
	ld a,l			;ba0e
	or 040h		;ba0f
	ld e,a			;ba11   ; bit 6 puesto: escribir
L_BA12:
	push bc			;ba12   ; una columna de ocho puntos
	exx			;ba13
	ld h,b			;ba14
	ld l,c			;ba15
	inc bc			;ba16   ; la proxima columna empieza un byte mas alla
	exx			;ba17
	ld h,d			;ba18
	ld l,e			;ba19
	ld a,h			;ba1a   ; la direccion
	di			;ba1b
	nop			;ba1c
	out (099h),a		;ba1d   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;ba1f
	nop			;ba20
	out (099h),a		;ba21   ; y el alto, o el numero de registro
	ei			;ba23
L_BA24:
	exx			;ba24
	ld a,(hl)			;ba25   ; el dibujo
	nop			;ba26
	out (098h),a		;ba27   ; a la VRAM
	add hl,de			;ba29   ; su linea siguiente
	exx			;ba2a
	inc h			;ba2b   ; la linea de abajo
	ld a,h			;ba2c
	and 007h		;ba2d
	jr nz,L_BA3F		;ba2f   ; sigue en el mismo caracter
	inc l			;ba31   ; una fila mas abajo
	ld a,h			;ba32
	sub 008h		;ba33   ; ocho lineas menos
	ld h,a			;ba35
	di			;ba36
	nop			;ba37
	out (099h),a		;ba38   ; al VDP: el byte bajo de la direccion, o el valor
	ld a,l			;ba3a
	nop			;ba3b
	out (099h),a		;ba3c   ; y el alto, o el numero de registro
	ei			;ba3e
L_BA3F:
	dec c			;ba3f   ; las que quedan
	jr nz,L_BA24		;ba40
	ld a,d			;ba42
	add a,008h		;ba43   ; la columna de la derecha
	ld d,a			;ba45
	pop bc			;ba46
	djnz L_BA12		;ba47   ; las que quedan
	ret			;ba49
pinta_colores:		; Los atributos, uno por caracter, con el formato del Spectrum
	push hl			;ba4a
	push bc			;ba4b
	ld a,(0c9d3h)		;ba4c   ; la columna
	sla a		;ba4f   ; x 8
	sla a		;ba51
	and 0f8h		;ba53   ; sin las tres lineas bajas
	ld d,a			;ba55
	and a			;ba56
	ld a,(0c9d2h)		;ba57   ; la linea
	srl a		;ba5a   ; la fila
	srl a		;ba5c
	srl a		;ba5e   ; entre ocho
	ld hl,00000h		;ba60   ; x 256
	jr z,L_BA6C		;ba63
L_BA65:
	ld bc,00100h		;ba65   ; 256 bytes por fila de caracteres
	add hl,bc			;ba68
	dec a			;ba69
	jr nz,L_BA65		;ba6a
L_BA6C:
	ld c,d			;ba6c   ; mas la columna
	ld b,000h		;ba6d
	add hl,bc			;ba6f   ; la columna
	ld bc,02000h		;ba70   ; la tabla de colores
	add hl,bc			;ba73   ; en la tabla
	ex de,hl			;ba74
	ld ix,0baadh		;ba75   ; de atributo a color
	pop bc			;ba79
	pop hl			;ba7a
L_BA7B:
	ld a,c			;ba7b   ; las columnas
	push bc			;ba7c
	ld b,a			;ba7d
	push de			;ba7e
L_BA7F:
	push bc			;ba7f   ; un caracter
	ld a,(hl)			;ba80   ; el atributo
	res 6,a		;ba81   ; sin brillo
	ld (0ba88h),a		;ba83   ; al indice del ld de 0xBA86
	ld a,(ix+000h)		;ba86   ; el color del MSX
	ld bc,00008h		;ba89   ; sus ocho lineas
	push hl			;ba8c
	push de			;ba8d
	ld h,d			;ba8e
	ld l,e			;ba8f
	call llena_vram		;ba90   ; a la tabla de colores
	pop de			;ba93
	pop hl			;ba94
	inc hl			;ba95   ; el atributo siguiente
	inc de			;ba96   ; y el caracter de la derecha
	inc de			;ba97   ; ocho bytes mas alla
	inc de			;ba98
	inc de			;ba99
	inc de			;ba9a
	inc de			;ba9b
	inc de			;ba9c
	inc de			;ba9d
	pop bc			;ba9e
	djnz L_BA7F		;ba9f   ; las que faltan de la fila
	pop de			;baa1   ; la fila de debajo
	push hl			;baa2
	ld hl,00100h		;baa3   ; la fila de caracteres
	add hl,de			;baa6
	ex de,hl			;baa7
	pop hl			;baa8
	pop bc			;baa9
	djnz L_BA7B		;baaa   ; y las filas
	ret			;baac

; ----------------------------------------------------------------------
; DATOS atributos_a_colores: De atributo del Spectrum a colores del MSX
;   0xbaad..0xbaed  (64 bytes)
DATA_atributos_a_colores:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h,044h,084h,0d4h,024h,074h,0a4h,0e4h	; baad  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0edh	; babd  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h,047h,087h,0d7h,027h,077h,0a7h,0e7h	; bacd  .B.."r...G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh,04eh,08eh,0deh,02eh,07eh,0aeh,0eeh	; badd  .J..*z...N...~..

; ----------------------------------------------------------------------
; DATOS atributos_con_brillo: Con el brillo: no se lee, ese bit se quita antes
;   0xbaed..0xbb2d  (64 bytes)
DATA_atributos_con_brillo:
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h,015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; baed  .Q..1q...U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h,01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; bafd  .Y..9y...]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h,017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; bb0d  .S..3s...W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh,01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; bb1d  .[..;{..._..?...

; ----------------------------------------------------------------------
; DATOS sin_llamar_vram: Copiar a la VRAM: no lo llama nadie
;   0xbb2d..0xbb41  (20 bytes)
DATA_sin_llamar_vram:
	defb 07bh,0f3h,0d3h,099h,07ah,0f6h,040h,0d3h,099h,0fbh,07eh,0d3h,098h,023h,00bh,078h	; bb2d  {...z.@...~..#.x
	defb 0b1h,020h,0f7h,0c9h	; bb3d

; ======================================================================
; CODIGO 0xbb41..0xbe04  (707 bytes)
; ======================================================================


arranque_maquina:		; RAM en la pagina 1, el VDP, la interrupcion y la memoria. Solo la primera vez hace lo ultimo
	di			;bb41
	in a,(099h)		;bb42   ; apaga el aviso del VDP
	pop hl			;bb44   ; a donde volver
	ld sp,0fdfdh		;bb45
	push hl			;bb48
	ld b,001h		;bb49   ; la pagina de 0x4000
	call ranura_de_pagina		;bb4b
	ld (0b971h),a		;bb4e   ; su ranura
	ld a,040h		;bb51
	ld (0b975h),a		;bb53   ; la pagina donde se busca
	call busca_ram_en		;bb56   ; RAM en ella
	jp c,no_hay_ram		;bb59   ; no hay
	ld a,(0b976h)		;bb5c   ; donde la ha encontrado
	ld (0b972h),a		;bb5f
	ld hl,0b8cfh		;bb62   ; el contador de cuadros
	ld bc,00005h		;bb65
	call borra_memoria		;bb68
	call registros_del_vdp		;bb6b   ; los ocho registros
	call borra_y_quita_el_marco		;bb6e   ; y la pantalla, en blanco sobre negro
	ld hl,0fe00h		;bb71   ; la tabla de la interrupcion: 257 bytes iguales
	ld bc,000fdh		;bb74
L_BB77:
	ld (hl),c			;bb77   ; a 0xFD: salta a 0xFDFD
	inc hl			;bb78
	djnz L_BB77		;bb79
	ld (hl),c			;bb7b
	ld a,0c3h		;bb7c   ; y alli, un jp
	ld (0fdfdh),a		;bb7e
	ld hl,interrupcion		;bb81   ; a la interrupcion del juego
	ld (0fdfeh),hl		;bb84
	ld a,0feh		;bb87   ; la tabla esta en 0xFE00
	ld i,a		;bb89
	im 2		;bb8b   ; modo 2
	ei			;bb8d
	ret			;bb8e
no_hay_ram:		; Insuficiente RAM! y reinicia
	ld hl,0b977h		;bb8f   ; el texto
L_BB92:
	ld a,(hl)			;bb92   ; una letra
	cp 0ffh		;bb93   ; hasta un 255
	jr z,L_BB9D		;bb95
	call 000a2h		;bb97   ; BIOS CHPUT - Displays one character | con la BIOS
	inc hl			;bb9a
	jr L_BB92		;bb9b
L_BB9D:
	ld a,0ffh		;bb9d   ; un buen rato
	call espera		;bb9f
	rst 0			;bba2   ; desde el principio
ranura_de_pagina:		; A = la ranura de la pagina B, como la quiere la BIOS
	in a,(0a8h)		;bba3   ; las cuatro ranuras
	inc b			;bba5
	push bc			;bba6
L_BBA7:
	dec b			;bba7   ; dos bits por pagina
	jr z,L_BBAE		;bba8
	rrca			;bbaa
	rrca			;bbab   ; la pagina siguiente
	jr L_BBA7		;bbac
L_BBAE:
	and 003h		;bbae   ; la primaria
	ld e,a			;bbb0
	ld d,000h		;bbb1
	ld hl,0fcc1h		;bbb3   ; tiene subranuras?
	add hl,de			;bbb6   ; 0xFCC1 mas la ranura
	ld e,a			;bbb7
	ld a,(hl)			;bbb8
	and 080h		;bbb9   ; el bit 7 lo dice
	or e			;bbbb
	ld e,a			;bbbc
	inc hl			;bbbd   ; 0xFCC5: el registro secundario
	inc hl			;bbbe
	inc hl			;bbbf
	inc hl			;bbc0
	ld a,(hl)			;bbc1   ; la secundaria
	pop bc			;bbc2
L_BBC3:
	dec b			;bbc3   ; dos bits por pagina
	jr z,L_BBCA		;bbc4
	rrca			;bbc6   ; de dos en dos bits
	rrca			;bbc7
	jr L_BBC3		;bbc8
L_BBCA:
	rlca			;bbca
	rlca			;bbcb
	and 00ch		;bbcc   ; a los bits 2 y 3
	or e			;bbce   ; junta las dos
	ret			;bbcf
busca_ram_en:		; Prueba las ranuras en la pagina de 0xB975. Carry si no hay
	xor a			;bbd0   ; desde la 0
L_BBD1:
	ld (0b973h),a		;bbd1
	ld e,a			;bbd4
	ld d,000h		;bbd5
	ld hl,0fcc1h		;bbd7
	add hl,de			;bbda   ; 0xFCC1 mas la ranura
	bit 7,(hl)		;bbdb   ; con subranuras?
	jr nz,L_BBFD		;bbdd
	ld a,(0b975h)		;bbdf   ; la pagina
	ld h,a			;bbe2
	ld a,(0b973h)		;bbe3   ; y la ranura
	ld (0b976h),a		;bbe6
	call 00024h		;bbe9   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;bbec   ; hay RAM?
	jr nz,L_BBF3		;bbef
	xor a			;bbf1
	ret			;bbf2
L_BBF3:
	ld a,(0b973h)		;bbf3   ; la siguiente
	inc a			;bbf6
	cp 004h		;bbf7   ; cuatro
	jr c,L_BBD1		;bbf9
	scf			;bbfb   ; ninguna
	ret			;bbfc
L_BBFD:
	xor a			;bbfd   ; desde la subranura 0
L_BBFE:
	ld (0b974h),a		;bbfe   ; la que se prueba
	rlca			;bc01
	rlca			;bc02
	and 00ch		;bc03
	set 7,a		;bc05   ; bit 7: con subranura
	ld e,a			;bc07
	ld a,(0b973h)		;bc08
	or e			;bc0b   ; con su primaria
	ld e,a			;bc0c   ; E = la ranura entera
	ld a,(0b975h)		;bc0d   ; la pagina
	ld h,a			;bc10
	ld a,e			;bc11
	ld (0b976h),a		;bc12   ; apunta la que se prueba
	call 00024h		;bc15   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;bc18   ; hay RAM?
	jr nz,L_BC1F		;bc1b
	xor a			;bc1d
	ret			;bc1e
L_BC1F:
	ld a,(0b974h)		;bc1f   ; la siguiente
	inc a			;bc22
	cp 004h		;bc23   ; cuatro
	jr c,L_BBFE		;bc25
	jr L_BBF3		;bc27
hay_ram:		; Z si 16 bytes se pueden cambiar. Los deja como estaban
	ld a,(0b975h)		;bc29
	ld h,a			;bc2c   ; el principio de la pagina
	ld l,000h		;bc2d
	ld b,010h		;bc2f   ; dieciseis bytes
L_BC31:
	ld a,(hl)			;bc31   ; lo que habia
	cpl			;bc32   ; al reves
	ld (hl),a			;bc33   ; lo cambia
	cp (hl)			;bc34   ; se ha quedado?
	ret nz			;bc35
	cpl			;bc36   ; como estaba
	ld (hl),a			;bc37   ; y lo devuelve
	inc hl			;bc38   ; el byte siguiente
	djnz L_BC31		;bc39
	ret			;bc3b   ; los dieciseis: hay RAM
interrupcion:		; Cincuenta veces por segundo: contador, teclado y sonido
	di			;bc3c
	push af			;bc3d   ; guarda todos los registros
	in a,(099h)		;bc3e   ; la causa
	and a			;bc40
	jp p,L_BC5E		;bc41   ; no es del VDP: nada
	push bc			;bc44
	push hl			;bc45
	push de			;bc46
	push ix		;bc47
	push iy		;bc49
	call anda_el_reloj		;bc4b   ; (no hace nada)
	call cuenta_pasos		;bc4e   ; el contador
	call teclado_en_interrupcion		;bc51   ; el teclado
	call anda_el_reloj		;bc54   ; el reloj del partido, si esta en marcha
	pop iy		;bc57   ; y los repone
	pop ix		;bc59
	pop de			;bc5b
	pop hl			;bc5c
	pop bc			;bc5d
L_BC5E:
	pop af			;bc5e
	ei			;bc5f   ; que entre la proxima
anda_el_reloj:		; La interrupcion lo llama siempre; el partido lo para poniendo aqui un ret
	ret			;bc60   ; nop, o ret con el reloj parado
cuenta_pasos:
	ld hl,(0b8cfh)		;bc61   ; el contador
	inc hl			;bc64
	ld (0b8cfh),hl		;bc65   ; contador
	ld hl,(0b8d2h)		;bc68   ; y la semilla del azar
	inc hl			;bc6b
	ld (0b8d2h),hl		;bc6c   ; semilla azar
	ret			;bc6f
borra_y_quita_el_marco:
	xor a			;bc70
	ld (04134h),a		;bc71   ; marco puesto
borra_pantalla:		; Blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call apaga_pantalla		;bc74   ; apaga la pantalla
	ld hl,02000h		;bc77   ; la tabla de colores
	ld bc,01800h		;bc7a   ; 32 x 24 caracteres
	ld a,0f1h		;bc7d   ; blanco sobre negro
	ld (0b8bfh),a		;bc7f   ; y asi se escribira
	call llena_vram		;bc82   ; la pinta
	ld h,l			;bc85   ; HL a cero
	ld (0b8c0h),hl		;bc86   ; escribe desde arriba
	ld b,018h		;bc89   ; B = 24: 6.144 bytes
	call llena_vram		;bc8b   ; los dibujos, en blanco
	ld hl,01b00h		;bc8e   ; los 32 sprites
	ld bc,00080h		;bc91   ; cuatro bytes por sprite
	xor a			;bc94
	call llena_vram		;bc95   ; fuera
	ld hl,01800h		;bc98   ; la tabla de nombres
	ld bc,00300h		;bc9b   ; tres tercios
	xor a			;bc9e
	call nombres_en_orden		;bc9f   ; 0, 1, 2...
enciende_pantalla:
	ld hl,0b91bh		;bca2   ; el registro 1
	set 6,(hl)		;bca5   ; el bit de ver la pantalla
L_BCA7:
	ld b,(hl)			;bca7   ; el registro 1
	ld c,001h		;bca8
registro_vdp:		; B en el registro C
	ld a,b			;bcaa
	nop			;bcab
	out (099h),a		;bcac   ; el valor
	ld a,c			;bcae
	or 080h		;bcaf   ; bit 7: es un registro
	nop			;bcb1
	out (099h),a		;bcb2   ; y el alto, o el numero de registro
	ret			;bcb4
apaga_pantalla:
	ld hl,0b91bh		;bcb5   ; el registro 1
	res 6,(hl)		;bcb8   ; sin ver la pantalla
	jr L_BCA7		;bcba
registros_del_vdp:		; Los ocho, del 7 al 0
	ld hl,0b921h		;bcbc   ; desde el ultimo
	ld c,007h		;bcbf
L_BCC1:
	ld b,(hl)			;bcc1
	call registro_vdp		;bcc2   ; lo escribe
	dec hl			;bcc5   ; el registro anterior
	dec c			;bcc6   ; del 7 al 0
	jp p,L_BCC1		;bcc7
	ret			;bcca
llena_vram:		; BC veces A desde la VRAM HL
	ld e,a			;bccb
	ld a,l			;bccc
	di			;bccd   ; la direccion
	nop			;bcce
	out (099h),a		;bccf   ; parte baja
	ld a,h			;bcd1
	or 040h		;bcd2
	nop			;bcd4
	out (099h),a		;bcd5   ; y alta
	ei			;bcd7
L_BCD8:
	ld a,e			;bcd8   ; el byte
	nop			;bcd9
	out (098h),a		;bcda   ; al VDP
	dec bc			;bcdc   ; las que quedan
	ld a,b			;bcdd
	or c			;bcde
	jr nz,L_BCD8		;bcdf
	ret			;bce1
nombres_en_orden:		; BC numeros seguidos desde A, en la VRAM HL
	ld e,a			;bce2
	ld a,l			;bce3   ; la direccion
	nop			;bce4
	out (099h),a		;bce5   ; parte baja
	ld a,h			;bce7
	or 040h		;bce8
	nop			;bcea
	out (099h),a		;bceb   ; y alta
L_BCED:
	ld a,e			;bced   ; el numero
	nop			;bcee
	out (098h),a		;bcef   ; al VDP
	inc e			;bcf1   ; y el siguiente
	dec bc			;bcf2   ; los que quedan
	ld a,b			;bcf3
	or c			;bcf4
	jr nz,L_BCED		;bcf5
	ret			;bcf7
borra_memoria:		; BC + 1 bytes a cero desde HL
	ld (hl),000h		;bcf8   ; el primero, y los demas se copian de el
	push hl			;bcfa
	pop de			;bcfb   ; DE = HL + 1
	inc de			;bcfc
	dec bc			;bcfd   ; de uno a otro: todos quedan a cero
	ldir		;bcfe
	ret			;bd00
lee_teclado:		; Sin que la interrupcion moleste
	di			;bd01
	call lee_filas		;bd02   ; las lee
	ei			;bd05
	ret			;bd06
lee_filas:		; Las nueve filas del teclado y los dos mandos
	ld hl,0b8c2h		;bd07   ; donde se guardan
	ld c,000h		;bd0a
L_BD0C:
	in a,(0aah)		;bd0c   ; el registro que elige la fila
	and 0f0h		;bd0e   ; sin tocar los otros bits
	add a,c			;bd10
	out (0aah),a		;bd11   ; la fila C
	in a,(0a9h)		;bd13   ; sus ocho teclas
	ld (hl),a			;bd15   ; la guarda
	inc hl			;bd16
	inc c			;bd17
	ld a,c			;bd18
	cp 009h		;bd19   ; nueve
	jr c,L_BD0C		;bd1b
	ld bc,0af03h		;bd1d   ; mando del puerto 1
	call lee_mando		;bd20   ; sus botones y su palanca
	ld bc,0df4ch		;bd23   ; y el del puerto 2
lee_mando:		; Los seis bits de un mando, con los dos altos a 1
	ld a,00fh		;bd26   ; registro 15 del PSG
	out (0a0h),a		;bd28   ; elige el 15
	in a,(0a2h)		;bd2a
	and b			;bd2c   ; el puerto
	or c			;bd2d
	out (0a1h),a		;bd2e   ; que mando
	ld a,00eh		;bd30   ; registro 14
	out (0a0h),a		;bd32   ; elige el 14
	in a,(0a2h)		;bd34   ; la palanca y los botones
	or 0c0h		;bd36   ; los bits que sobran
	ld (hl),a			;bd38   ; lo guarda
	inc hl			;bd39
	ret			;bd3a
teclado_en_interrupcion:		; Lee el teclado y lleva la cuenta de la repeticion
	call lee_filas		;bd3b   ; todas las filas
	ld a,(0b8ceh)		;bd3e   ; la letra de antes
	ld e,a			;bd41
	push de			;bd42
	call que_tecla		;bd43   ; que hay ahora
	pop de			;bd46
	cp 048h		;bd47   ; la de la pausa, escrita por 0x4123
	call z,pausa		;bd49
	and a			;bd4c
	jp z,vuelve_al_titulo		;bd4d   ; la letra 0 es ESC: al titulo
	cp 0ffh		;bd50
	jr z,ninguna_tecla		;bd52
	cp e			;bd54
	jr z,misma_tecla		;bd55
L_BD57:
	xor a			;bd57   ; sin cambios: la repeticion, desde cero
	ld (0b915h),a		;bd58
	ret			;bd5b
ninguna_tecla:
	xor a			;bd5c
	ld (0b918h),a		;bd5d
	ld a,(0b914h)		;bd60   ; lo que hay que esperar
	ld c,a			;bd63
	ld a,(0b917h)		;bd64   ; lo que lleva
	inc a			;bd67
	cp c			;bd68
	jr c,L_BD6C		;bd69
	ld a,c			;bd6b   ; no pasa del tope
L_BD6C:
	ld (0b917h),a		;bd6c
	ret			;bd6f
misma_tecla:		; La repeticion: la primera tarda mas
	ld a,(0b918h)		;bd70
	and a			;bd73   ; ya repetia?
	jr nz,ya_repite		;bd74
	ld a,(0b917h)		;bd76   ; una espera menos
	dec a			;bd79
	ld (0b917h),a		;bd7a
	ret nz			;bd7d   ; aun no toca
	inc a			;bd7e   ; ya repite
	ld (0b918h),a		;bd7f
	ld a,(0b914h)		;bd82   ; y vuelve a contar
	ld (0b917h),a		;bd85
	jr L_BD92		;bd88
ya_repite:
	ld a,(0b919h)		;bd8a
	dec a			;bd8d   ; una menos
	ld (0b919h),a		;bd8e
	ret nz			;bd91   ; aun no
L_BD92:
	ld a,(0b916h)		;bd92   ; cada cuanto
	ld (0b919h),a		;bd95
	jr L_BD57		;bd98
que_tecla:		; La primera tecla pulsada y su letra. 0xFF si no hay
	ld hl,0b8c2h		;bd9a   ; las filas
	ld b,00bh		;bd9d   ; once
L_BD9F:
	ld a,(hl)			;bd9f   ; alguna pulsada?
	cp 0ffh		;bda0   ; ninguna en esta fila
	jr nz,L_BDAC		;bda2
	inc hl			;bda4
	djnz L_BD9F		;bda5
	ld (0b8cdh),a		;bda7   ; tecla n
	jr L_BDC4		;bdaa
L_BDAC:
	ld c,0ffh		;bdac   ; que bit
L_BDAE:
	inc c			;bdae
	rrca			;bdaf   ; el que este a cero
	jr c,L_BDAE		;bdb0
	ld a,00bh		;bdb2   ; la fila
	sub b			;bdb4
	rlca			;bdb5   ; x 8
	rlca			;bdb6
	rlca			;bdb7
	add a,c			;bdb8   ; mas el bit
	ld (0b8cdh),a		;bdb9   ; el numero de tecla
	ld e,a			;bdbc
	ld d,000h		;bdbd
	ld hl,0b924h		;bdbf   ; su letra
	add hl,de			;bdc2   ; en la tabla
	ld a,(hl)			;bdc3
L_BDC4:
	ld (0b8ceh),a		;bdc4   ; la guarda
	ret			;bdc7
mira_tecla:		; Z si la tecla A esta pulsada
	ld l,a			;bdc8
	srl l		;bdc9   ; la fila: A / 8
	srl l		;bdcb
	srl l		;bdcd   ; entre ocho
	ld bc,0b8c2h		;bdcf   ; las filas leidas
	ld h,000h		;bdd2
	add hl,bc			;bdd4   ; en las filas leidas
	and 007h		;bdd5   ; el bit
	rlca			;bdd7
	rlca			;bdd8
	rlca			;bdd9
	or 046h		;bdda   ; monta un bit n,(hl)...
	ld (0bde0h),a		;bddc   ; ...en la instruccion de abajo
	bit 0,(hl)		;bddf   ; el bit lo pone 0xBDDC
	ret			;bde1
tecla_pulsada:		; A y HL = 0 si esta pulsada; 0xFF si no
	call mira_tecla		;bde2   ; la mira
	ld h,000h		;bde5
	ld a,h			;bde7
	jr z,L_BDEB		;bde8   ; si esta pulsada
	dec a			;bdea
L_BDEB:
	ld l,a			;bdeb
	ret			;bdec
azar:		; HL y A al azar: la semilla mas R, por 105
	push de			;bded
	ld hl,(0b8d2h)		;bdee   ; la semilla, que sube con cada interrupcion
	ld a,r		;bdf1   ; el contador de refresco del Z80
	add a,l			;bdf3
	ld l,a			;bdf4
	ld d,h			;bdf5   ; x 1
	ld e,l			;bdf6
	add hl,hl			;bdf7   ; x 4
	add hl,hl			;bdf8   ; x 2
	add hl,de			;bdf9   ; x 5
	add hl,hl			;bdfa   ; x 40
	add hl,hl			;bdfb
	add hl,hl			;bdfc   ; x 32
	add hl,de			;bdfd   ; x 41
	ld (0b8d2h),hl		;bdfe   ; para la proxima
	ld a,l			;be01
	pop de			;be02
	ret			;be03

; ----------------------------------------------------------------------
; DATOS azar_entre: No la llama nadie
;   0xbe04..0xbe32  (46 bytes)
DATA_azar_entre:
	defb 0edh,05bh,0d2h,0c9h,02ah,0d4h,0c9h,0d5h,0afh,0edh,052h,0e5h,0c1h,021h,0ffh,0ffh	; be04  .[..*.....R..!..
	defb 0cdh,0d9h,0beh,0e5h,0cdh,0edh,0bdh,0e5h,0edh,04bh,0d5h,0b8h,0a7h,009h,0e1h,030h	; be14  .........K.....0
	defb 003h,0a7h,0edh,042h,0c1h,0cdh,0d9h,0beh,0d1h,019h,022h,0d2h,0c9h,0c9h	; be24  ...B......"...

; ======================================================================
; CODIGO 0xbe32..0xbec8  (150 bytes)
; ======================================================================


lee_texto:		; p1 letras como mucho, en p2: RETURN acaba y la de borrar vuelve atras
	ld a,(0c9d2h)		;be32   ; cuantas
	ld c,a			;be35
	ld b,c			;be36   ; las que quedan, mas una
	inc b			;be37
	ld a,0ffh		;be38   ; sin tecla nueva
	ld (0b915h),a		;be3a
	ld hl,0b8d7h		;be3d   ; lo tecleado
L_BE40:
	call cursor		;be40   ; el cursor
L_BE43:
	ld a,(0b915h)		;be43   ; hay tecla nueva?
	and a			;be46   ; espera
	jr nz,L_BE40		;be47
	dec a			;be49   ; y la da por vista
	ld (0b915h),a		;be4a
	ld a,(0b8ceh)		;be4d   ; cual es
	cp 020h		;be50   ; una letra
	jr nc,letra_nueva		;be52   ; si tecla letra >= 32
	cp 010h		;be54   ; la de borrar
	jr z,borra_letra		;be56   ; si tecla letra es 16
	cp 00dh		;be58   ; RETURN
	jr nz,L_BE40		;be5a   ; si tecla letra no es 13
	ld (hl),a			;be5c
	ld a,020h		;be5d   ; quita el cursor
	call escribe_letra		;be5f   ; con un espacio
	call chasquido		;be62
	ld a,c			;be65   ; las que se han escrito
	dec b			;be66
	sub b			;be67
	ld c,a			;be68
	ret			;be69
borra_letra:
	ld a,b			;be6a   ; no hay nada que borrar?
	dec a			;be6b
	cp c			;be6c
	jr nc,L_BE8F		;be6d
	dec hl			;be6f   ; una letra atras
	inc b			;be70
	ld a,020h		;be71   ; un espacio en su sitio
	call escribe_letra		;be73
	ld a,008h		;be76   ; y el cursor, atras
	call escribe_letra		;be78
	jr L_BE86		;be7b
letra_nueva:		; La letra tecleada
	cp 07fh		;be7d   ; hasta la Z
	jr nc,L_BE40		;be7f
	dec b			;be81   ; cabe?
	jr z,no_cabe		;be82
	ld (hl),a			;be84   ; la guarda
	inc hl			;be85
L_BE86:
	call escribe_letra		;be86   ; y la escribe
	call chasquido		;be89
	jr L_BE43		;be8c
no_cabe:
	inc b			;be8e
L_BE8F:
	ld a,(0b913h)		;be8f   ; pitar al no caber?
	and a			;be92
	ld a,007h		;be93
	call nz,escribe_letra		;be95   ; siempre a cero: no pita
	jr L_BE43		;be98
cursor:		; Un cuadro que parpadea
	ld a,(0b8cfh)		;be9a   ; el contador de cuadros
	and 008h		;be9d
	ld a,020h		;be9f   ; apagado, un espacio
	jr nz,L_BEA5		;bea1
	ld a,040h		;bea3
L_BEA5:
	call escribe_letra		;bea5
	ld a,008h		;bea8   ; y vuelve a su columna
	jp escribe_letra		;beaa
multiplica:		; HL = HL x BC. 0xB8D4 dice si se ha pasado
	push de			;bead
	ex de,hl			;beae   ; DE = el primero
	ld a,b			;beaf
	ld b,010h		;beb0   ; dieciseis vueltas
	ld hl,00000h		;beb2   ; dieciseis bits
L_BEB5:
	add hl,hl			;beb5   ; el doble
	rl c		;beb6   ; el multiplicador, por BC...
	rla			;beb8   ; ...y A
	jr nc,L_BEBC		;beb9   ; si toca, suma
	add hl,de			;bebb
L_BEBC:
	djnz L_BEB5		;bebc
	pop de			;bebe
apunta_si_se_pasa:
	ld a,0ffh		;bebf   ; se ha pasado
	jr c,L_BEC4		;bec1
	inc a			;bec3
L_BEC4:
	ld (0b8d4h),a		;bec4   ; cuentas
	ret			;bec7

; ----------------------------------------------------------------------
; DATOS multiplica_8: No la llama nadie
;   0xbec8..0xbed9  (17 bytes)
DATA_multiplica_8:
	defb 06fh,0afh,006h,008h,087h,038h,0f0h,0cbh,011h,030h,003h,085h,038h,0e9h,010h,0f4h	; bec8  o....8...0..8...
	defb 0c9h	; bed8

; ======================================================================
; CODIGO 0xbed9..0xbf91  (184 bytes)
; ======================================================================


divide:		; HL = HL / BC; el resto, en 0xB8D5
	push de			;bed9
	ld de,00000h		;beda   ; el cociente
	ex de,hl			;bedd
	ld a,010h		;bede   ; dieciseis bits
L_BEE0:
	rl e		;bee0   ; un bit al resto
	rl d		;bee2
	adc hl,hl		;bee4   ; al resto
	sbc hl,bc		;bee6   ; cabe?
	jr nc,L_BEEB		;bee8
	add hl,bc			;beea   ; no: lo deja como estaba
L_BEEB:
	ccf			;beeb   ; el bit del cociente
	dec a			;beec
	jr nz,L_BEE0		;beed
	rl e		;beef
	rl d		;bef1   ; el ultimo bit
	ld (0b8d5h),hl		;bef3   ; el resto
	ex de,hl			;bef6   ; DE = el resto, HL = el cociente
	pop de			;bef7
	ret			;bef8
espera:		; A tandas de mil vueltas. Con A = 0, hasta que se pulse una tecla
	or a			;bef9
	jr z,espera_tecla		;befa   ; sin tiempo: espera a una tecla
espera_tandas:		; A tandas de mil vueltas
	ld b,a			;befc
L_BEFD:
	ld hl,003e8h		;befd   ; mil vueltas
L_BF00:
	dec hl			;bf00
	ld a,h			;bf01
	or l			;bf02   ; mil
	jr nz,L_BF00		;bf03
	djnz L_BEFD		;bf05
	ret			;bf07
espera_tecla:		; Espera a que no haya ninguna y luego a que se pulse una. A = su letra
	call tecla_ahora		;bf08   ; mientras haya una pulsada
	cp 0ffh		;bf0b   ; ninguna?
	jr nz,espera_tecla		;bf0d
L_BF0F:
	call tecla_ahora		;bf0f   ; mientras no haya ninguna
	cp 0ffh		;bf12   ; ninguna?
	jr z,L_BF0F		;bf14
	ret			;bf16
tecla_ahora:		; La que este pulsada, tras una espera corta
	ld a,001h		;bf17   ; mil vueltas
	call espera_tandas		;bf19
	call lee_teclado		;bf1c   ; las filas
	jp que_tecla		;bf1f
relleno_de_ceros:		; E = lo que se escribe en los ceros de delante: 0, nada o un espacio
	ld a,(0b900h)		;bf22   ; modo cifras
	ld c,a			;bf25
	and 003h		;bf26
	ld e,030h		;bf28   ; un 0
	cp 001h		;bf2a
	ret z			;bf2c
	ld e,0ffh		;bf2d   ; nada
	ret c			;bf2f
	ld e,020h		;bf30   ; un espacio
	ret			;bf32
si_negativo_8:		; Lo mismo con un byte
	bit 7,c		;bf33   ; con signo?
	ret z			;bf35
	bit 7,h		;bf36
	ret z			;bf38   ; positivo: nada
	ld a,h			;bf39
	cpl			;bf3a   ; le cambia el signo
	ld h,a			;bf3b
	jr L_BF44		;bf3c
con_signo_16:
	bit 7,c		;bf3e   ; con signo?
	ret z			;bf40
	bit 7,l		;bf41   ; negativo?
	ret z			;bf43
L_BF44:
	ld a,l			;bf44
	neg		;bf45   ; sin signo
	ld l,a			;bf47
	ld a,02dh		;bf48   ; el menos
	jp escribe_letra		;bf4a
escribe_byte:		; El numero A, con dos o tres cifras
	ld l,a			;bf4d
	ld h,000h		;bf4e
	call relleno_de_ceros		;bf50   ; que hacer con los ceros
	call con_signo_16		;bf53   ; y con el signo
	jr decenas_y_unidades		;bf56   ; desde las centenas
L_BF58:
	call relleno_de_ceros		;bf58
	call si_negativo_8		;bf5b
	ld bc,0d8f0h		;bf5e   ; las decenas de millar
	call escribe_cifra		;bf61
	ld bc,0fc18h		;bf64   ; los millares
	call escribe_cifra		;bf67
decenas_y_unidades:
	ld a,(0b900h)		;bf6a   ; modo cifras
	and 004h		;bf6d   ; sin decenas?
	jr nz,L_BF77		;bf6f
	ld bc,0ff9ch		;bf71   ; cuantas decenas
	call escribe_cifra		;bf74
L_BF77:
	ld bc,0fff6h		;bf77   ; cuantas centenas
	call escribe_cifra		;bf7a
	ld a,l			;bf7d
	jr L_BF8A		;bf7e
escribe_cifra:		; Cuantas veces cabe -BC en HL
	xor a			;bf80
L_BF81:
	add hl,bc			;bf81   ; resta hasta pasarse
	inc a			;bf82
	jr c,L_BF81		;bf83
	sbc hl,bc		;bf85   ; devuelve la ultima
	dec a			;bf87
	jr z,L_BF8C		;bf88   ; un cero: puede ser de los de delante
L_BF8A:
	ld e,030h		;bf8a   ; desde aqui, ceros de verdad
L_BF8C:
	add a,e			;bf8c
	ret m			;bf8d   ; nada que escribir
	jp escribe_letra		;bf8e

; ----------------------------------------------------------------------
; DATOS escribe_seguido: Escribir el texto pegado al call, y los caracteres 7,
;   13 y 9. No los llama nadie: aqui los textos los escribe 0x4EB9
;   0xbf91..0xbfa7  (22 bytes)
DATA_escribe_seguido:
	defb 0e1h,07eh,023h,0a7h,028h,005h,0cdh,0a7h,0bfh,018h,0f6h,0e9h,03eh,007h,018h,006h	; bf91  .~#.(.......>...
	defb 03eh,00dh,018h,002h,03eh,009h	; bfa1

; ======================================================================
; CODIGO 0xbfa7..0xc1df  (568 bytes)
; ======================================================================


escribe_letra:		; El caracter 3 sale rojo
	cp 003h		;bfa7
	jr nz,escribe_sin_mirar		;bfa9
	ld a,(0b8bfh)		;bfab   ; guarda el color
	push af			;bfae
	ld a,041h		;bfaf   ; rojo sobre negro
	ld (0b8bfh),a		;bfb1   ; colores texto
	ld a,003h		;bfb4
	call escribe_sin_mirar		;bfb6
	pop af			;bfb9   ; y lo repone
	ld (0b8bfh),a		;bfba   ; colores texto
	ret			;bfbd
escribe_sin_mirar:		; 7 pita, 8 vuelve atras, 9 tabula y 13 baja de linea.
	push bc			;bfbe
	push de			;bfbf
	push hl			;bfc0
	push af			;bfc1
	cp 007h		;bfc2   ; un pitido
	jp z,pita		;bfc4
	ld hl,(0b8c0h)		;bfc7   ; donde
	cp 00dh		;bfca   ; salto de linea
	jp z,L_C09F		;bfcc
	cp 009h		;bfcf   ; tabulador
	jr z,L_BFE9		;bfd1
	cp 008h		;bfd3   ; atras
	jr nz,L_BFF5		;bfd5
	ld a,h			;bfd7
	and a			;bfd8
	jr z,L_BFDF		;bfd9
	dec h			;bfdb   ; una columna
	jp L_C0A8		;bfdc
L_BFDF:
	ld h,01fh		;bfdf   ; al final de la fila anterior
	ld a,l			;bfe1
	and a			;bfe2   ; si ya esta en la primera, no sube
	jr z,L_BFE6		;bfe3
	dec l			;bfe5
L_BFE6:
	jp L_C0A8		;bfe6
L_BFE9:
	ld a,(0b904h)		;bfe9   ; lo que salta
	add a,h			;bfec
	cp 020h		;bfed   ; cabe?
	jp nc,L_C09F		;bfef
	ld h,a			;bff2
	jr L_BFE6		;bff3
L_BFF5:
	cp 020h		;bff5   ; el espacio
	jr z,L_C005		;bff7
	cp 061h		;bff9   ; minusculas...
	jr c,L_C003		;bffb
	cp 07bh		;bffd   ; hasta la z
	jr nc,L_C003		;bfff
	res 5,a		;c001   ; ...a mayusculas
L_C003:
	sub 00bh		;c003   ; las letras empiezan en el +
L_C005:
	ld l,a			;c005   ; ocho bytes por letra
	ld h,000h		;c006
	add hl,hl			;c008
	add hl,hl			;c009
	add hl,hl			;c00a   ; por ocho
	ld de,lc104h		;c00b   ; la letra, desde 0xC204
	add hl,de			;c00e
	ex de,hl			;c00f
	ld a,(0b8c1h)		;c010   ; la columna x 8
	rlca			;c013
	rlca			;c014
	rlca			;c015
	ld l,a			;c016   ; HL = donde va
	di			;c017   ; la direccion en el VDP
	nop			;c018
	nop			;c019
	out (099h),a		;c01a   ; parte baja
	ld a,(0b8c0h)		;c01c   ; posicion
	or 040h		;c01f
	ld h,a			;c021
	nop			;c022
	nop			;c023
	out (099h),a		;c024   ; y alta
	ei			;c026
	ld a,(0b8ffh)		;c027   ; letra doble?
	ld c,a			;c02a
	ld b,008h		;c02b   ; ocho lineas
L_C02D:
	ld a,(de)			;c02d   ; una
	nop			;c02e
	nop			;c02f
	out (098h),a		;c030   ; al VDP
	bit 0,c		;c032   ; doble: cada linea, dos veces
	jr z,L_C03B		;c034
	nop			;c036
	nop			;c037
	out (098h),a		;c038   ; repetida
	dec b			;c03a
L_C03B:
	inc de			;c03b   ; la linea siguiente de la letra
	djnz L_C02D		;c03c
	bit 0,c		;c03e   ; sin doblar, ya esta
	jr z,L_C05E		;c040
	ld a,l			;c042   ; y sigue en el caracter de debajo
	di			;c043
	nop			;c044
	nop			;c045
	out (099h),a		;c046   ; parte baja
	ld a,h			;c048
	inc a			;c049
	nop			;c04a
	nop			;c04b
	out (099h),a		;c04c   ; la fila de debajo
	ei			;c04e
	ld b,004h		;c04f   ; las otras cuatro
L_C051:
	ld a,(de)			;c051
	nop			;c052
	nop			;c053
	out (098h),a		;c054   ; dos veces
	and a			;c056
	nop			;c057
	nop			;c058
	out (098h),a		;c059   ; a la VRAM
	inc de			;c05b
	djnz L_C051		;c05c
L_C05E:
	ld a,l			;c05e   ; el color
	di			;c05f
	nop			;c060
	nop			;c061
	out (099h),a		;c062   ; parte baja
	ld a,h			;c064
	add a,020h		;c065   ; en la tabla de colores
	nop			;c067
	nop			;c068
	out (099h),a		;c069   ; y alta
	ei			;c06b
	ld b,008h		;c06c   ; ocho lineas
	ld a,(0b8bfh)		;c06e   ; colores texto
L_C071:
	nop			;c071
	nop			;c072
	out (098h),a		;c073   ; al VDP
	and a			;c075
	djnz L_C071		;c076
	bit 0,c		;c078
	jr z,L_C096		;c07a
	ld a,l			;c07c   ; y el del caracter de debajo
	di			;c07d
	nop			;c07e
	nop			;c07f
	out (099h),a		;c080   ; parte baja
	ld a,h			;c082
	add a,021h		;c083
	nop			;c085
	nop			;c086
	out (099h),a		;c087   ; la fila de debajo
	ei			;c089
	ld b,008h		;c08a
	ld a,(0b8bfh)		;c08c   ; colores texto
L_C08F:
	nop			;c08f
	nop			;c090
	out (098h),a		;c091   ; al VDP
	and a			;c093
	djnz L_C08F		;c094
L_C096:
	ld hl,(0b8c0h)		;c096   ; la columna siguiente
	inc h			;c099
	ld a,h			;c09a
	cp 020h		;c09b   ; cabe?
	jr c,L_C0A8		;c09d
L_C09F:
	ld h,000h		;c09f   ; al principio de la fila de abajo
	inc l			;c0a1
	ld a,l			;c0a2
	cp 019h		;c0a3   ; 25 filas
	jr c,L_C0A8		;c0a5
	ld l,h			;c0a7
L_C0A8:
	ld (0b8c0h),hl		;c0a8   ; lo guarda
L_C0AB:
	pop af			;c0ab   ; repone los registros
	pop hl			;c0ac
	pop de			;c0ad
	pop bc			;c0ae
	ret			;c0af
pita:
	call tono_de_pitido		;c0b0   ; lo toca
	jr L_C0AB		;c0b3   ; y sale como una letra
chasquido:		; Un tono corto al teclear
	push bc			;c0b5
	push de			;c0b6
	push hl			;c0b7
	push af			;c0b8
	ld de,0001eh		;c0b9   ; tono y espera
	ld l,001h		;c0bc   ; muy corto
	call toca_tono		;c0be   ; lo toca
	pop af			;c0c1
	pop hl			;c0c2
	pop de			;c0c3
	pop bc			;c0c4
	ret			;c0c5
tono_de_pitido:
	ld de,0005ah		;c0c6   ; tono 90
	ld l,006h		;c0c9   ; seis tandas
toca_tono:		; E = tono, L = lo que dura
	di			;c0cb
	ld c,0b8h		;c0cc   ; solo el canal A
	ld a,007h		;c0ce
	call escribe_psg		;c0d0   ; al PSG
	call calla_todo		;c0d3   ; calla los tres
	xor a			;c0d6   ; parte baja del tono
	ld c,e			;c0d7
	call escribe_psg		;c0d8
	ld a,001h		;c0db   ; y la alta
	ld c,d			;c0dd
	call escribe_psg		;c0de
	ld a,008h		;c0e1   ; el volumen
	ld c,00ah		;c0e3   ; volumen 10
	call escribe_psg		;c0e5
	ld a,l			;c0e8   ; lo que dura
	call espera_tandas		;c0e9
	call calla_todo		;c0ec   ; y calla
	ei			;c0ef
	ret			;c0f0
calla_todo:		; Los tres volumenes a cero
	ld a,008h		;c0f1   ; canal A
	call volumen_a_cero		;c0f3
	ld a,009h		;c0f6   ; canal B
	call volumen_a_cero		;c0f8
	ld a,00ah		;c0fb   ; canal C
volumen_a_cero:
	ld c,000h		;c0fd   ; volumen 0
	jp escribe_psg		;c0ff
prepara_sonido:		; Los tres canales parados y los efectos en la interrupcion
	di			;c102
	xor a			;c103
L_C104:
	ld (0c12fh),a		;c104   ; el canal que toca
	ld (0c1dfh),a		;c107   ; los tres, parados
	ld (0c1e8h),a		;c10a   ; el B
	ld (0c1f1h),a		;c10d   ; el C
	ld a,0b8h		;c110   ; el mezclador
	ld (0c194h),a		;c112   ; solo tonos
	ld hl,efectos_en_marcha		;c115   ; los efectos...
	ld (0bc55h),hl		;c118   ; ...al call de 0xBC54
	ld a,007h		;c11b
	ld c,0b8h		;c11d
	call escribe_psg		;c11f   ; al PSG
	ld a,006h		;c122   ; el ruido, lo mas grave
	ld c,01fh		;c124
	call escribe_psg		;c126   ; al PSG
	call calla_todo		;c129   ; y calla
	ei			;c12c
	ret			;c12d
lanza_efecto:		; p1 = lo que dura cada paso, p2 = los datos. Alterna los canales A y B
	ld a,000h		;c12e   ; el canal, escrito por 0xC142
	cp 001h		;c130
	ld iy,0c1dfh		;c132   ; canal A
	jr c,L_C13C		;c136
	ld iy,0c1e8h		;c138   ; o canal B
L_C13C:
	inc a			;c13c   ; el otro, para la proxima
	cp 002h		;c13d
	jr c,L_C142		;c13f
	xor a			;c141
L_C142:
	ld (0c12fh),a		;c142   ; de los dos primeros
	ld hl,(0c9d4h)		;c145   ; los datos
	di			;c148
	ld (iy+000h),001h		;c149   ; en marcha
	ld (iy+001h),000h		;c14d   ; sin esperar
	ld (iy+002h),l		;c151   ; desde aqui
	ld (iy+003h),h		;c154   ; por donde va
	ld a,(0c9d2h)		;c157   ; interrupciones por paso
	ld (iy+008h),a		;c15a   ; en su canal
	ei			;c15d
	ret			;c15e
efectos_en_marcha:		; En cada interrupcion, los tres canales
	ld iy,0c1dfh		;c15f   ; el canal A
	ld b,003h		;c163   ; tres
L_C165:
	push bc			;c165
	ld a,(iy+000h)		;c166   ; parado
	or a			;c169
	jr z,L_C1D0		;c16a
	ld a,(iy+001h)		;c16c   ; todavia dura el paso?
	or a			;c16f
	jr z,L_C177		;c170
	dec (iy+001h)		;c172   ; una interrupcion menos
	jr L_C1D0		;c175
L_C177:
	ld a,(iy+008h)		;c177   ; la duracion
	ld (iy+001h),a		;c17a   ; la espera
	ld l,(iy+002h)		;c17d   ; por donde va
	ld h,(iy+003h)		;c180   ; por donde va
	ld a,(hl)			;c183   ; el paso
	cp 0ffh		;c184   ; 0xFF: se acabo
	jr nz,L_C190		;c186
	ld (iy+000h),000h		;c188   ; canal parado
	ld c,000h		;c18c   ; volumen 0
	jr L_C1CA		;c18e
L_C190:
	ld d,a			;c190
	bit 2,d		;c191   ; bit 2: tono; si no, ruido
	ld a,0b8h		;c193   ; el mezclador, escrito por 0xC1A0
	jr z,L_C19C		;c195
	and (iy+006h)		;c197   ; abre el tono
	jr L_C19F		;c19a
L_C19C:
	or (iy+007h)		;c19c   ; lo cierra
L_C19F:
	ld c,a			;c19f
	ld (0c194h),a		;c1a0   ; para la proxima
	ld a,007h		;c1a3
	call escribe_psg		;c1a5   ; al PSG
	inc hl			;c1a8
	ld c,(hl)			;c1a9   ; el tono, parte baja
	inc hl			;c1aa
	ld (iy+002h),l		;c1ab   ; el siguiente
	ld (iy+003h),h		;c1ae   ; para la proxima
	ld a,(iy+004h)		;c1b1   ; el registro del tono
	push af			;c1b4
	call escribe_psg		;c1b5   ; al PSG
	ld a,d			;c1b8   ; la parte alta
	and 003h		;c1b9   ; dos bits
	ld c,a			;c1bb
	pop af			;c1bc
	inc a			;c1bd
	call escribe_psg		;c1be   ; el registro siguiente
	ld c,d			;c1c1   ; el volumen, en los cuatro bits de arriba
	srl c		;c1c2
	srl c		;c1c4
	srl c		;c1c6
	srl c		;c1c8   ; los cuatro bits altos, abajo
L_C1CA:
	ld a,(iy+005h)		;c1ca   ; su registro
	call escribe_psg		;c1cd   ; al PSG
L_C1D0:
	ld de,00009h		;c1d0   ; el canal siguiente
	add iy,de		;c1d3   ; nueve bytes por canal
	pop bc			;c1d5   ; los que quedan
	djnz L_C165		;c1d6
	ret			;c1d8
escribe_psg:		; El valor C en el registro A
	out (0a0h),a		;c1d9
	ld a,c			;c1db
	out (0a1h),a		;c1dc   ; y su valor
	ret			;c1de

; ----------------------------------------------------------------------
; DATOS canales: Tres canales de nueve bytes: en marcha, espera, datos (2),
;   registros de tono y volumen, los dos del mezclador y cuadros por paso
;   0xc1df..0xc1fa  (27 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,000h,008h,0b0h,008h,000h	; c1df  .........
	defb 000h,000h,000h,000h,002h,009h,0a8h,010h,000h	; c1e8  .........
	defb 000h,000h,000h,000h,004h,00ah,098h,020h,000h	; c1f1  ....... .

; ======================================================================
; CODIGO 0xc1fa..0xc204  (10 bytes)
; ======================================================================


vuelve_al_titulo:		; ESC: su letra en la tabla de 0xB924 es un 0. Vale en cualquier momento
	call arranque_maquina		;c1fa   ; la pila, la RAM y la interrupcion
	call prepara_sonido		;c1fd   ; los sonidos
	di			;c200
	jp de_nuevo		;c201

; ----------------------------------------------------------------------
; DATOS letra: La letra: del espacio a la Z, ocho bytes cada una. La coma es
;   una flecha
;   0xc204..0xc384  (384 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c204  ........
	defb 000h,000h,03ch,034h,034h,03ch,000h,000h	; c20c  ..<44<..
	defb 000h,000h,000h,03ch,03ch,000h,000h,000h	; c214  ...<<...
	defb 000h,000h,000h,000h,000h,000h,020h,000h	; c21c  ...... .
	defb 000h,002h,004h,008h,010h,020h,040h,000h	; c224  ..... @.
	defb 000h,03ch,062h,052h,04ah,046h,03ch,000h	; c22c  .<bRJF<.
	defb 000h,030h,050h,010h,010h,010h,038h,000h	; c234  .0P...8.
	defb 000h,03ch,042h,002h,03ch,040h,07eh,000h	; c23c  .<B.<@~.
	defb 000h,07ch,002h,01ch,002h,002h,07ch,000h	; c244  .|....|.
	defb 000h,022h,022h,062h,07eh,002h,002h,000h	; c24c  .""b~...
	defb 000h,07eh,040h,07ch,002h,042h,03ch,000h	; c254  .~@|.B<.
	defb 000h,03eh,040h,07ch,042h,042h,03ch,000h	; c25c  .>@|BB<.
	defb 000h,07eh,004h,008h,010h,020h,040h,000h	; c264  .~... @.
	defb 000h,03ch,042h,034h,042h,042h,03ch,000h	; c26c  .<B4BB<.
	defb 000h,03ch,042h,042h,03eh,002h,07ch,000h	; c274  .<BB>.|.
	defb 000h,000h,010h,000h,000h,010h,000h,000h	; c27c  ........
	defb 000h,03ch,072h,07ah,07ah,07eh,03ch,000h	; c284  .<rzz~<.
	defb 000h,05ah,06ah,052h,04ah,046h,042h,000h	; c28c  .ZjRJFB.
	defb 000h,024h,024h,000h,000h,000h,000h,000h	; c294  .$$.....
	defb 000h,020h,020h,000h,000h,000h,000h,000h	; c29c  .  .....
	defb 000h,03ch,062h,04eh,04eh,062h,03ch,000h	; c2a4  .<bNNb<.
	defb 000h,018h,024h,066h,066h,024h,018h,000h	; c2ac  ..$ff$..
	defb 000h,038h,028h,044h,05ch,082h,082h,000h	; c2b4  .8(D\...
	defb 000h,07ch,042h,044h,042h,042h,05ch,000h	; c2bc  .|BDBB\.
	defb 000h,03ch,042h,040h,040h,042h,03ch,000h	; c2c4  .<B@@B<.
	defb 000h,070h,048h,044h,042h,042h,05ch,000h	; c2cc  .pHDBB\.
	defb 000h,07eh,040h,05ch,040h,040h,07eh,000h	; c2d4  .~@\@@~.
	defb 000h,07eh,040h,058h,040h,040h,040h,000h	; c2dc  .~@X@@@.
	defb 000h,03ch,042h,040h,046h,042h,03ah,000h	; c2e4  .<B@FB:.
	defb 000h,042h,042h,05eh,042h,042h,042h,000h	; c2ec  .BB^BBB.
	defb 000h,07ch,010h,010h,010h,010h,07ch,000h	; c2f4  .|....|.
	defb 000h,002h,002h,002h,042h,042h,03ch,000h	; c2fc  ....BB<.
	defb 000h,044h,048h,058h,064h,042h,042h,000h	; c304  .DHXdBB.
	defb 000h,040h,040h,040h,040h,040h,07eh,000h	; c30c  .@@@@@~.
	defb 000h,042h,066h,05ah,042h,042h,042h,000h	; c314  .BfZBBB.
	defb 000h,042h,062h,052h,04ah,046h,042h,000h	; c31c  .BbRJFB.
	defb 000h,03ch,042h,042h,042h,042h,03ch,000h	; c324  .<BBBB<.
	defb 000h,078h,044h,042h,042h,07ch,040h,000h	; c32c  .xDBB|@.
	defb 000h,03ch,042h,042h,04ah,044h,07ah,000h	; c334  .<BBJDz.
	defb 000h,07ch,042h,044h,048h,044h,042h,000h	; c33c  .|BDHDB.
	defb 000h,03ch,042h,038h,004h,042h,03eh,000h	; c344  .<B8.B>.
	defb 000h,07ch,010h,010h,010h,010h,010h,000h	; c34c  .|......
	defb 000h,042h,042h,042h,042h,042h,03eh,000h	; c354  .BBBBB>.
	defb 000h,042h,042h,024h,024h,018h,018h,000h	; c35c  .BB$$...
	defb 000h,042h,042h,042h,05ah,066h,042h,000h	; c364  .BBBZfB.
	defb 000h,042h,024h,018h,018h,024h,042h,000h	; c36c  .B$..$B.
	defb 000h,041h,022h,014h,008h,008h,008h,000h	; c374  .A".....
	defb 000h,07eh,004h,008h,010h,020h,07eh,000h	; c37c  .~... ~.

; ======================================================================
; CODIGO 0xc384..0xc73c  (952 bytes)
; ======================================================================


prepara_campo:		; p1 el mapa, p2 las fichas y p3 el ancho: lo escribe dentro de la rutina que monta el campo
	ld hl,(0c9d2h)		;c384   ; el mapa
	ld (0c3e0h),hl		;c387   ; a la instruccion de 0xC3DF
	ld hl,(0c9d4h)		;c38a   ; las fichas
	ld (0c405h),hl		;c38d   ; a la de 0xC404
	ld a,(0c9d6h)		;c390   ; el ancho
	ld (0c3bah),a		;c393   ; para multiplicar
	ld (0c438h),a		;c396   ; y para bajar una fila
	ret			;c399
monta_campo:		; p1 = la linea y p2 = la columna de la esquina que se ve. Diez por diez fichas de 16 x 16 en el bufer, y lo corre lo que falte
	ld hl,(0c9d2h)		;c39a   ; la linea
	ld (0c760h),hl		;c39d   ; para los dibujos
	ld a,l			;c3a0
	and 00fh		;c3a1   ; las lineas que sobran de la ficha
	ld (0c48ah),a		;c3a3   ; para luego
	srl h		;c3a6   ; linea / 16: la fila de fichas
	rr l		;c3a8   ; entre 32
	srl h		;c3aa
	rr l		;c3ac
	srl h		;c3ae
	rr l		;c3b0
	srl h		;c3b2
	rr l		;c3b4
	ex de,hl			;c3b6   ; en DE
	ld b,008h		;c3b7   ; por el ancho del mapa
	ld a,000h		;c3b9   ; el ancho, escrito por 0xC393
	ld hl,00000h		;c3bb
L_C3BE:
	add hl,hl			;c3be
	rla			;c3bf
	jr nc,L_C3C3		;c3c0   ; si toca, suma
	add hl,de			;c3c2
L_C3C3:
	djnz L_C3BE		;c3c3
	ex de,hl			;c3c5
	ld hl,(0c9d4h)		;c3c6   ; la columna
	srl h		;c3c9   ; de cuatro en cuatro: caracteres
	rr l		;c3cb
	srl h		;c3cd
	rr l		;c3cf
	ld (0c762h),hl		;c3d1   ; para los dibujos
	ld a,l			;c3d4
	and 001h		;c3d5   ; impar: un caracter mas
	ld (L_C498+1),a		;c3d7   ; cambia la instruccion de 0xC498
	srl h		;c3da   ; de dos en dos: fichas
	rr l		;c3dc
	add hl,de			;c3de   ; mas la fila
	ld de,00000h		;c3df   ; el mapa, escrito por 0xC387
	add hl,de			;c3e2
	ld iy,0c8a6h		;c3e3   ; la lista de lo que se ve: tres bytes por ficha
	ex de,hl			;c3e7
	defb 0ddh,026h,00ah	;ld ixh,00ah		;c3e8   ; diez filas
L_C3EB:
	push de			;c3eb
	push iy		;c3ec
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;c3ee   ; diez fichas
L_C3F1:
	ld a,(de)			;c3f1   ; la ficha
	ld b,a			;c3f2   ; el dibujo, sin el bit 7
	res 7,b		;c3f3
	ld c,000h		;c3f5   ; por 32 bytes
	inc de			;c3f7
	srl b		;c3f8
	rr c		;c3fa
	srl b		;c3fc
	rr c		;c3fe
	srl b		;c400
	rr c		;c402
	ld hl,00000h		;c404   ; las fichas, escrito por 0xC38D
	add hl,bc			;c407
	bit 7,a		;c408   ; bit 7: hacia abajo o hacia arriba
	jr z,L_C41C		;c40a   ; se empieza por su primera linea
	cp 0adh		;c40c
	jr nc,L_C418		;c40e
	ld bc,01000h		;c410   ; este trozo no llega a hacer nada: solo entra con el bit 7 puesto
	add hl,bc			;c413
	res 7,a		;c414
	jr L_C41C		;c416
L_C418:
	ld bc,0001eh		;c418   ; se empieza por la ultima
	add hl,bc			;c41b
L_C41C:
	ld (iy+000h),l		;c41c   ; la guarda
	ld (iy+001h),h		;c41f
	ld (iy+002h),a		;c422   ; y hacia donde va
	ld bc,0001eh		;c425   ; las fichas se apuntan por columnas
	add iy,bc		;c428
	defb 0ddh,02dh	;dec ixl		;c42a   ; las que faltan de la fila
	jr nz,L_C3F1		;c42c
	pop iy		;c42e   ; la fila siguiente de la lista
	inc iy		;c430
	inc iy		;c432
	inc iy		;c434
	pop hl			;c436   ; la fila siguiente del mapa
	ld bc,00000h		;c437   ; el ancho, escrito por 0xC396
	add hl,bc			;c43a
	ex de,hl			;c43b
	defb 0ddh,025h	;dec ixh		;c43c   ; diez filas
	jr nz,L_C3EB		;c43e
	ld de,0cf7bh		;c440   ; el bufer del campo
	ld iy,0c8a6h		;c443   ; la lista
	defb 0ddh,026h,00ah	;ld ixh,00ah		;c447   ; diez columnas de fichas
L_C44A:
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;c44a   ; diez fichas hacia abajo
L_C44D:
	ld l,(iy+000h)		;c44d   ; de donde sale
	inc iy		;c450
	ld h,(iy+000h)		;c452
	inc iy		;c455
	bit 7,(iy+000h)		;c457   ; del derecho o del reves
	inc iy		;c45b
	ld a,004h		;c45d   ; 4: el jr de 0xC46B se salta lo que retrocede
	jr z,L_C462		;c45f
	xor a			;c461   ; 0: no se lo salta
L_C462:
	ld (0c46ch),a		;c462   ; lo escribe en el jr
	ld a,010h		;c465   ; dieciseis lineas
L_C467:
	ldi		;c467   ; dos bytes
	ldi		;c469
	jr L_C471		;c46b   ; lo escribe 0xC462
L_C46D:
	ld bc,0fffch		;c46d   ; cuatro atras: la linea de encima
	add hl,bc			;c470
L_C471:
	ex de,hl			;c471
	ld bc,00013h		;c472   ; la linea siguiente del bufer: 21 bytes
	add hl,bc			;c475
	ex de,hl			;c476
	dec a			;c477   ; la linea de esa ficha
	jr nz,L_C467		;c478   ; las que quedan
	defb 0ddh,02dh	;dec ixl		;c47a   ; la ficha de abajo
	jr nz,L_C44D		;c47c   ; las que faltan de la columna
	ex de,hl			;c47e
	ld bc,00d1eh		;c47f   ; vuelve arriba, dos bytes a la derecha
	sbc hl,bc		;c482
	ex de,hl			;c484
	defb 0ddh,025h	;dec ixh		;c485   ; la columna de fichas siguiente
	jr nz,L_C44A		;c487
	ld a,000h		;c489   ; las lineas que sobran, escritas por 0xC3A3
	ld hl,00000h		;c48b   ; lo que hay que saltarse
	and a			;c48e
	jr z,L_C498		;c48f
	ld de,00015h		;c491   ; 21 bytes por linea
L_C494:
	add hl,de			;c494
	dec a			;c495
	jr nz,L_C494		;c496
L_C498:
	ld de,00000h		;c498   ; y un byte mas si la columna es impar, escrito por 0xC3D7
	add hl,de			;c49b
	ld de,0cf7bh		;c49c   ; el bufer
	add hl,de			;c49f
	ld (0c764h),hl		;c4a0   ; donde empieza lo que se ve
	ld a,(0c9d4h)		;c4a3   ; lo que falta de lado
	and 003h		;c4a6   ; 0 a 3, de dos puntos
	ld (0c50ch),a		;c4a8   ; para los dibujos
	ret z			;c4ab   ; nada: ya esta
	cp 002h		;c4ac   ; uno, dos o tres
	jr c,L_C4C3		;c4ae
	ex af,af'			;c4b0   ; cuatro puntos
	ld hl,0dc9ah		;c4b1   ; desde el final del bufer
	ld c,0a0h		;c4b4   ; 160 lineas
L_C4B6:
	xor a			;c4b6
	ld b,015h		;c4b7   ; 21 bytes
L_C4B9:
	rld		;c4b9   ; medio byte a la izquierda
	dec hl			;c4bb
	djnz L_C4B9		;c4bc
	dec c			;c4be
	jr nz,L_C4B6		;c4bf
	ex af,af'			;c4c1
	ret z			;c4c2
L_C4C3:
	ld e,002h		;c4c3   ; o de dos en dos puntos
L_C4C5:
	ld hl,0dc9ah		;c4c5   ; desde el final
	ld c,0a0h		;c4c8
L_C4CA:
	ld b,015h		;c4ca   ; 21 bytes
	and a			;c4cc
L_C4CD:
	rl (hl)		;c4cd   ; un punto
	dec hl			;c4cf
	djnz L_C4CD		;c4d0
	dec c			;c4d2
	jr nz,L_C4CA		;c4d3
	dec e			;c4d5   ; dos veces
	jr nz,L_C4C5		;c4d6
	ret			;c4d8
pinta_dibujo:		; p1 = linea, p2 = columna, p3 = el dibujo (lineas, bytes y datos: cada byte de mascara lleva detras el suyo), p4 bit 7: de abajo arriba; bits 0 y 6: camiseta del color del campo. Lo recorta por los cuatro lados y lo escribe todo dentro de sus instrucciones
	ld hl,(0c9d6h)		;c4d9   ; el dibujo
	ld c,(hl)			;c4dc   ; lineas
	inc hl			;c4dd
	ld b,(hl)			;c4de   ; bytes, contando la mascara
	inc hl			;c4df
	ld (0c628h),hl		;c4e0   ; donde empiezan los datos
	ld a,c			;c4e3
	dec a			;c4e4   ; lineas menos una
	ld (0c641h),a		;c4e5   ; para empezar por la ultima
	ld a,b			;c4e8
	ld (linea_sin_correr+1),a		;c4e9   ; a los ldir
	ld (0c62bh),a		;c4ec   ; y a las cuentas
	add a,a			;c4ef
	neg		;c4f0   ; dos lineas atras
	ld (linea_anterior+1),a		;c4f2   ; cambia la instruccion de 0xC67E
	ld (linea_anterior_corrida+1),a		;c4f5   ; cambia la instruccion de 0xC699
	srl b		;c4f8   ; la mitad: bytes de ancho
	ld a,b			;c4fa
	ld (linea_corrida+1),a		;c4fb   ; cambia la instruccion de 0xC686
	ld (0c690h),a		;c4fe   ; el salto de la mascara al dibujo
	ld hl,(0c9d4h)		;c501   ; la columna
	ld a,l			;c504
	and 0feh		;c505   ; par: los dibujos van de cuatro en cuatro puntos
	ld l,a			;c507
	ld (0c9d4h),hl		;c508   ; p2
	ld de,00000h		;c50b   ; lo que se ha corrido el campo, escrito por 0xC4A8
	and a			;c50e
	sbc hl,de		;c50f
	ld (0c5bah),hl		;c511   ; cambia la instruccion de 0xC5B9
	ld a,l			;c514   ; lo que hay que correrlo
	and 003h		;c515
	ld (0c69fh),a		;c517   ; cambia la instruccion de 0xC69E
	ld hl,linea_sin_correr		;c51a   ; sin correr
	jr z,L_C52F		;c51d
	inc b			;c51f   ; corrido: un byte mas de ancho
	ld hl,linea_corrida		;c520   ; la otra copia
	cp 002h		;c523   ; uno, dos o tres
	ld a,003h		;c525   ; la mascara de lo que entra por la izquierda
	jr c,L_C52F		;c527
	ld a,00fh		;c529
	jr z,L_C52F		;c52b
	ld a,03fh		;c52d
L_C52F:
	ld (0c674h),hl		;c52f   ; el jp de 0xC673
	ld (0c68ch),a		;c532   ; y su mascara
	ld a,b			;c535
	ld (0c6cfh),a		;c536   ; el ancho, a la cuenta del bufer
	add a,a			;c539   ; bytes en total
	ld (0c6aah),a		;c53a   ; cambia la instruccion de 0xC6A9
	ld (0c6b9h),a		;c53d   ; cambia la instruccion de 0xC6B8
	ld a,(0c9d8h)		;c540   ; bit 7: del reves
	bit 7,a		;c543
	ld hl,a_mezclar		;c545   ; del derecho
	ld de,corre_la_linea		;c548   ; la otra rama
	ld a,05ah		;c54b
	jr z,L_C557		;c54d   ; si el bit 7 de p4 es 0
	ld hl,linea_anterior		;c54f   ; del reves
	ld de,linea_anterior_corrida		;c552
	ld a,052h		;c555
L_C557:
	ld (0c67ch),hl		;c557   ; el jp de 0xC67B
	ld (0c697h),de		;c55a   ; y el de 0xC696
	ld (0c632h),a		;c55e   ; sumar o restar
	ld ix,0c73ch		;c561   ; el recuadro que se ve
	ld hl,(0c9d2h)		;c565   ; la linea
	ld de,(0c760h)		;c568   ; menos la de la camara
	and a			;c56c
	sbc hl,de		;c56d
	jp p,L_C57C		;c56f   ; cae por encima?
	inc h			;c572
	ret nz			;c573   ; del todo fuera
	ld a,l			;c574
	and a			;c575
	ret z			;c576   ; si p1 - camara linea es 0
	dec a			;c577
	add a,c			;c578   ; asoma algo?
	ret nc			;c579
	jr L_C58F		;c57a
L_C57C:
	ld a,h			;c57c   ; por debajo?
	and a			;c57d
	ret nz			;c57e
	ld a,l			;c57f   ; la linea dentro de lo que se ve
	cp (ix+000h)		;c580   ; por encima del recuadro?
	jr c,L_C58D		;c583
	cp (ix+001h)		;c585   ; por debajo?
	jr z,L_C59D		;c588
	jr c,L_C59D		;c58a
	ret			;c58c
L_C58D:
	dec a			;c58d   ; recorta por arriba
	add a,c			;c58e
L_C58F:
	sub (ix+000h)		;c58f   ; la primera linea que se ve
	ret c			;c592   ; nada a la vista
	inc a			;c593
	ld h,a			;c594
	ld a,c			;c595
	sub h			;c596   ; las que se pierden
	ld c,h			;c597
	ld h,a			;c598
	ld a,(0c73ch)		;c599   ; empieza en el borde
	ld l,a			;c59c   ; L = la primera linea
L_C59D:
	add a,c			;c59d   ; y por abajo
	dec a			;c59e
	jr nc,L_C5A6		;c59f
	sub (ix+001h)		;c5a1   ; lo que se sale
	jr L_C5AD		;c5a4
L_C5A6:
	sub (ix+001h)		;c5a6   ; la ultima linea que se ve
	jr z,L_C5B1		;c5a9
	jr c,L_C5B1		;c5ab
L_C5AD:
	sub c			;c5ad   ; lo quita
	neg		;c5ae
	ld c,a			;c5b0
L_C5B1:
	ld a,l			;c5b1
	ld (L_C608+1),a		;c5b2   ; la primera linea, a 0xC608
	ld a,h			;c5b5
	ld (0c60bh),a		;c5b6   ; las que se saltan, a 0xC60A
	ld hl,00000h		;c5b9   ; la columna, escrita por 0xC511
	ld de,(0c762h)		;c5bc   ; menos la de la camara
	sra h		;c5c0   ; de cuatro en cuatro: caracteres
	rr l		;c5c2
	sra h		;c5c4
	rr l		;c5c6
	and a			;c5c8
	sbc hl,de		;c5c9
	jp p,L_C5D8		;c5cb   ; cae a la izquierda?
	inc h			;c5ce
	ret nz			;c5cf   ; del todo fuera
	ld a,l			;c5d0
	and a			;c5d1
	ret z			;c5d2
	dec a			;c5d3
	add a,b			;c5d4
	ret nc			;c5d5
	jr L_C5ED		;c5d6
L_C5D8:
	ld a,h			;c5d8   ; a la derecha?
	and a			;c5d9
	ret nz			;c5da
	ld d,h			;c5db
	ld a,l			;c5dc
	ld h,a			;c5dd
	cp (ix+002h)		;c5de   ; por la izquierda del recuadro?
	jr c,L_C5EB		;c5e1
	cp (ix+003h)		;c5e3   ; o por la derecha?
	jr z,L_C5FB		;c5e6
	jr c,L_C5FB		;c5e8
	ret			;c5ea
L_C5EB:
	dec a			;c5eb   ; recorta por la izquierda
	add a,b			;c5ec
L_C5ED:
	sub (ix+002h)		;c5ed   ; la primera columna que se ve
	ret c			;c5f0   ; nada a la vista
	inc a			;c5f1
	ld d,a			;c5f2
	ld a,b			;c5f3
	sub d			;c5f4
	ld b,d			;c5f5
	ld d,a			;c5f6
	ld a,(0c73eh)		;c5f7   ; empieza en el borde
	ld h,a			;c5fa
L_C5FB:
	add a,b			;c5fb   ; y por la derecha
	dec a			;c5fc
	sub (ix+003h)		;c5fd   ; la ultima columna que se ve
	jr z,L_C608		;c600
	jr c,L_C608		;c602
	sub b			;c604   ; lo quita
	neg		;c605
	ld b,a			;c607
L_C608:
	ld l,000h		;c608   ; la primera linea, escrita por 0xC5B2
	ld e,000h		;c60a   ; las que se saltan, escritas por 0xC5B6
	ld a,h			;c60c
	ld (0c666h),a		;c60d   ; la columna, a 0xC665
	ld a,b			;c610
	ld (0c6cbh),a		;c611   ; el ancho, a 0xC6CA
	ld a,c			;c614
	ld (0c66eh),a		;c615   ; las lineas, a 0xC66D
	ld a,l			;c618
	ld (0c650h),a		;c619   ; y la linea, a 0xC64F
	ld c,e			;c61c
	ld hl,0c740h		;c61d   ; el trozo de dibujo
	ld e,d			;c620
	ld d,000h		;c621
	add hl,de			;c623
	ld (0c6c8h),hl		;c624   ; su principio, en 0xC6C6
	ld hl,00000h		;c627   ; los datos, escritos por 0xC4E0
	ld e,000h		;c62a   ; bytes por linea
	ld a,c			;c62c   ; las lineas que se saltan
	and a			;c62d
	jr z,L_C636		;c62e
L_C630:
	and a			;c630
	adc hl,de		;c631   ; add o sbc, lo que haya puesto 0xC55E
	dec a			;c633
	jr nz,L_C630		;c634
L_C636:
	ld a,(0c9d8h)		;c636   ; del reves?
	bit 7,a		;c639
	jr z,L_C64E		;c63b   ; si el bit 7 de p4 es 0
	push hl			;c63d   ; empieza por la ultima linea
	ld b,008h		;c63e
	ld a,000h		;c640   ; lineas menos una, escrito por 0xC4E5
	ld hl,00000h		;c642
L_C645:
	add hl,hl			;c645   ; por el ancho
	rla			;c646
	jr nc,L_C64A		;c647
	add hl,de			;c649
L_C64A:
	djnz L_C645		;c64a
	pop de			;c64c
	add hl,de			;c64d
L_C64E:
	push hl			;c64e
	ld de,00000h		;c64f   ; la linea x 21
	ld b,008h		;c652
	ld a,015h		;c654   ; 21 bytes por linea
	ld hl,00000h		;c656
L_C659:
	add hl,hl			;c659
	rla			;c65a
	jr nc,L_C65E		;c65b
	add hl,de			;c65d
L_C65E:
	djnz L_C659		;c65e
	ld bc,(0c764h)		;c660   ; lo que se ve del bufer
	add hl,bc			;c664
	ld bc,00000h		;c665   ; mas la columna
	add hl,bc			;c668
	push hl			;c669
	pop ix		;c66a
	pop hl			;c66c
	ld b,000h		;c66d   ; las lineas
L_C66F:
	push bc			;c66f
	ld de,0c740h		;c670   ; la linea se prepara aparte
	jp linea_sin_correr		;c673   ; el salto lo escribe 0xC52F: con o sin correr
linea_sin_correr:
	ld bc,00000h		;c676   ; el ancho
	ldir		;c679
	jp a_mezclar		;c67b   ; el salto lo escribe 0xC557: del derecho o del reves
linea_anterior:
	ld bc,0ffffh		;c67e   ; dos lineas atras
	add hl,bc			;c681
a_mezclar:
	ex de,hl			;c682
	jp mezcla		;c683
linea_corrida:		; La mascara y el dibujo, con un byte mas cada uno
	ld bc,00000h		;c686   ; media linea: la mascara
	ldir		;c689
	ld a,000h		;c68b   ; lo que entra por la izquierda, sin tapar
	ld (de),a			;c68d
	inc de			;c68e
	ld c,000h		;c68f   ; la otra media: el dibujo
	ldir		;c691
	ld a,0ffh		;c693   ; y su byte de mas
	ld (de),a			;c695
	jp corre_la_linea		;c696   ; el salto lo escribe 0xC55A
linea_anterior_corrida:
	ld bc,0ffffh		;c699   ; lo escribe 0xC4F5
	add hl,bc			;c69c
corre_la_linea:
	ex de,hl			;c69d
	ld a,000h		;c69e   ; cuanto, escrito por 0xC517
	cp 002h		;c6a0   ; uno, dos o tres
	jr c,L_C6B3		;c6a2
	ex af,af'			;c6a4   ; cuatro puntos
	ld hl,0c740h		;c6a5   ; linea preparada
	xor a			;c6a8
	ld b,000h		;c6a9   ; lo escribe 0xC53A
L_C6AB:
	rrd		;c6ab   ; medio byte a la derecha
	inc hl			;c6ad
	djnz L_C6AB		;c6ae
	ex af,af'			;c6b0
	jr z,mezcla		;c6b1   ; y ya esta?
L_C6B3:
	ld b,002h		;c6b3   ; dos puntos
L_C6B5:
	ld hl,0c740h		;c6b5   ; linea preparada
	ld a,000h		;c6b8   ; lo escribe 0xC53D
	and a			;c6ba
L_C6BB:
	rr (hl)		;c6bb   ; uno
	inc hl			;c6bd
	dec a			;c6be
	jr nz,L_C6BB		;c6bf
	djnz L_C6B5		;c6c1
mezcla:		; Lo que hay en el bufer, por la mascara, mas el dibujo
	push ix		;c6c3
	pop hl			;c6c5
	ld iy,0c740h		;c6c6   ; la linea preparada, escrita por 0xC624
	ld b,000h		;c6ca   ; el ancho que se ve
L_C6CC:
	ld a,(hl)			;c6cc   ; lo que hay
	and (iy+000h)		;c6cd   ; lo escribe 0xC536
	or (iy+000h)		;c6d0   ; mas el dibujo
	ld (hl),a			;c6d3   ; y al bufer
	inc iy		;c6d4
	inc hl			;c6d6
	djnz L_C6CC		;c6d7
	ex de,hl			;c6d9
	ld c,015h		;c6da   ; la linea de abajo del bufer
	add ix,bc		;c6dc
	pop bc			;c6de
	dec b			;c6df   ; las que quedan
	jp nz,L_C66F		;c6e0
	ret			;c6e3
vuelca_campo:		; 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, desde la fila 1 y la columna 5
	ld hl,(0c764h)		;c6e4   ; lo que se ve
	ld (0c72eh),hl		;c6e7   ; cambia la instruccion de 0xC72D
	ld de,00015h		;c6ea   ; 21 bytes por linea
	ld b,012h		;c6ed   ; 18 filas
	ld c,001h		;c6ef   ; la fila 1
L_C6F1:
	push bc			;c6f1
	di			;c6f2
	ld a,006h		;c6f3
	rlca			;c6f5   ; x 8
	rlca			;c6f6
	rlca			;c6f7
	out (099h),a		;c6f8   ; la direccion
	ld a,c			;c6fa
	or 040h		;c6fb
	out (099h),a		;c6fd   ; y el alto, o el numero de registro
	ei			;c6ff
	ld bc,(0c72eh)		;c700   ; donde va por el bufer
	ld a,012h		;c704   ; 18 caracteres
L_C706:
	ex af,af'			;c706
	ld h,b			;c707
	ld l,c			;c708
	ld a,(hl)			;c709   ; sus ocho lineas, seguidas
	out (098h),a		;c70a   ; a la VRAM
	add hl,de			;c70c
	ld a,(hl)			;c70d
	out (098h),a		;c70e   ; a la VRAM
	add hl,de			;c710
	ld a,(hl)			;c711
	out (098h),a		;c712   ; a la VRAM
	add hl,de			;c714
	ld a,(hl)			;c715
	out (098h),a		;c716   ; a la VRAM
	add hl,de			;c718
	ld a,(hl)			;c719
	out (098h),a		;c71a   ; a la VRAM
	add hl,de			;c71c
	ld a,(hl)			;c71d
	out (098h),a		;c71e   ; a la VRAM
	add hl,de			;c720
	ld a,(hl)			;c721
	out (098h),a		;c722   ; a la VRAM
	add hl,de			;c724
	ld a,(hl)			;c725
	out (098h),a		;c726   ; a la VRAM
	inc bc			;c728   ; el caracter de la derecha
	ex af,af'			;c729
	dec a			;c72a
	jr nz,L_C706		;c72b
	ld hl,00000h		;c72d   ; la fila siguiente
	ld bc,000a8h		;c730   ; ocho lineas
	add hl,bc			;c733
	ld (0c72eh),hl		;c734   ; cambia la instruccion de 0xC72D
	pop bc			;c737
	inc c			;c738
	djnz L_C6F1		;c739
	ret			;c73b

; ----------------------------------------------------------------------
; DATOS recuadro_visible: Primera y ultima linea y primera y ultima columna
;   0xc73c..0xc740  (4 bytes)
DATA_recuadro_visible:
	defb 000h,08fh,000h,011h	; c73c

; ----------------------------------------------------------------------
; DATOS linea_preparada: La linea que se esta mezclando
;   0xc740..0xc760  (32 bytes)
DATA_linea_preparada:
	defb 007h,046h,046h,046h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,005h,046h	; c740  .FFFEEEEEEEEEE.F
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,002h,002h,007h,007h,007h,002h,002h	; c750  AAAAAAAAA.......

; ----------------------------------------------------------------------
; DATOS camara_puesta
;   0xc760..0xc766  (6 bytes)
DATA_camara_puesta:
	defw 04602h,04646h,04545h	; c760

; ----------------------------------------------------------------------
; DATOS relleno_c766
;   0xc766..0xc8a6  (320 bytes)
DATA_relleno_c766:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c766  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c776  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c786  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c806  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c816  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c826  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c836  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c846  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c856  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c866  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c876  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c886  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c896  ................

; ----------------------------------------------------------------------
; DATOS lista_de_fichas: Las cien que se ven. En la cinta, restos de un mapa
;   de colores
;   0xc8a6..0xc9d2  (300 bytes)
DATA_lista_de_fichas:
	defb 002h,047h,002h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,047h,047h	; c8a6  .G...........GG
	defb 047h,007h,042h,042h,007h,047h,047h,047h,007h,007h,042h,002h,047h,007h,007h	; c8b5  G.BB.GGG..B.G..
	defb 002h,002h,047h,047h,002h,007h,007h,007h,007h,007h,005h,007h,007h,007h,047h	; c8c4  ..GG..........G
	defb 047h,047h,047h,002h,042h,042h,042h,047h,047h,047h,007h,002h,002h,002h,042h	; c8d3  GGG.BBBGGG....B
	defb 042h,042h,002h,002h,047h,002h,002h,007h,007h,007h,005h,005h,005h,007h,007h	; c8e2  BB..G..........
	defb 007h,007h,047h,047h,047h,047h,042h,042h,002h,047h,047h,047h,047h,002h,042h	; c8f1  ..GGGGBB.GGGG.B
	defb 042h,042h,042h,042h,042h,047h,00fh,001h,001h,007h,007h,005h,005h,005h,007h	; c900  BBBBBG.........
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,002h,042h,057h,047h,047h,047h	; c90f  ....GGGGG.BWGGG
	defb 042h,002h,002h,042h,042h,002h,002h,001h,04fh,00fh,001h,007h,007h,007h,007h	; c91e  B..BB...O......
	defb 007h,007h,007h,007h,007h,007h,047h,047h,047h,047h,047h,002h,042h,042h,047h	; c92d  ......GGGGG.BBG
	defb 047h,047h,042h,002h,042h,042h,002h,002h,002h,001h,047h,047h,007h,007h,007h	; c93c  GGB.BB....GG...
	defb 007h,007h,007h,007h,007h,005h,005h,005h,047h,047h,047h,047h,047h,047h,042h	; c94b  ........GGGGGGB
	defb 042h,042h,047h,042h,042h,002h,042h,042h,002h,002h,002h,002h,047h,047h,005h	; c95a  BBGBB.BB....GG.
	defb 005h,005h,005h,005h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h	; c969  .......GGGGGGGG
	defb 047h,042h,002h,042h,042h,042h,042h,042h,042h,002h,002h,002h,002h,002h,047h	; c978  GB.BBBBBB.....G
	defb 047h,005h,005h,005h,005h,005h,007h,007h,007h,004h,004h,004h,047h,047h,047h	; c987  G...........GGG
	defb 047h,002h,002h,042h,042h,002h,042h,042h,042h,042h,002h,006h,006h,002h,002h	; c996  G..BB.BBBB.....
	defb 007h,047h,007h,047h,004h,004h,004h,004h,004h,004h,004h,004h,047h,047h,047h	; c9a5  .G.G........GGG
	defb 047h,047h,047h,002h,042h,042h,042h,042h,057h,057h,057h,002h,002h,006h,006h	; c9b4  GGG.BBBBWWW....
	defb 002h,002h,047h,047h,047h,004h,004h,004h,004h,004h,004h,004h,004h,004h,047h	; c9c3  ..GGG.........G

; ----------------------------------------------------------------------
; DATOS datos_de_paso: Por aqui se pasan los datos las rutinas (p1 a p6)
;   0xc9d2..0xca3a  (104 bytes)
DATA_datos_de_paso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca32  ........

; ----------------------------------------------------------------------
; DATOS marco_y_titulo: Lo que 0x400A se lleva a 0xDC9A antes de nada: los
;   cuatro trozos del marco, el rotulo del titulo dentro del cuarto (0xE75E),
;   los colores del marco (0xE90E, un atributo del Spectrum por caracter) y
;   los del rotulo (0xEC0E). Aqui va luego el bufer del campo
;   0xca3a..0xd9d2  (3992 bytes)
DATA_marco_y_titulo:
	defb 000h,000h,000h,004h,000h,005h,000h,000h,00ch,028h,000h,02fh,000h,000h,052h,084h	; ca3a  .........(./..R.
	defb 070h,05fh,000h,000h,0a1h,002h,0a8h,0beh,000h,003h,000h,004h,008h,037h,000h,004h	; ca4a  p_...........7..
	defb 000h,000h,006h,03ah,000h,008h,020h,000h,001h,05dh,000h,010h,000h,000h,002h,03dh	; ca5a  ...:.. ..].....=
	defb 000h,020h,080h,000h,000h,019h,000h,020h,000h,000h,000h,01dh,000h,040h,000h,000h	; ca6a  . ..... .....@..
	defb 000h,018h,000h,040h,000h,000h,000h,00ch,000h,040h,000h,000h,000h,009h,000h,080h	; ca7a  ...@.....@......
	defb 000h,000h,000h,00ch,001h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h	; ca8a  ................
	defb 000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; ca9a  ................
	defb 000h,008h,001h,000h,000h,000h,000h,000h,001h,002h,080h,000h,090h,000h,001h,007h	; caaa  ................
	defb 0f4h,099h,03ch,008h,000h,007h,0ffh,0f7h,0d6h,000h,000h,00fh,0ffh,0ffh,0eah,008h	; caba  ..<.............
	defb 001h,00fh,0ffh,0ffh,0d5h,008h,001h,00fh,0ffh,0ffh,0aah,010h,000h,00eh,08fh,0f5h	; caca  ................
	defb 003h,010h,000h,006h,001h,020h,003h,050h,000h,00eh,080h,010h,005h,010h,000h,007h	; cada  ..... .P........
	defb 000h,020h,002h,020h,000h,00eh,004h,091h,011h,020h,000h,007h,0d5h,07ah,0aah,000h	; caea  . . ..... ...z..
	defb 000h,09fh,0eah,0d1h,055h,0c0h,000h,0efh,0f7h,0fbh,0bah,0e0h,000h,0f7h,0ffh,0f7h	; cafa  ....U...........
	defb 0f5h,0c0h,000h,0dfh,0ffh,0ffh,0fah,0e0h,000h,0ffh,0ffh,0f7h,0fdh,0c0h,000h,0ddh	; cb0a  ................
	defb 0ffh,0fah,0fah,080h,000h,07dh,0ffh,0fdh,0fdh,000h,000h,07ah,0f5h,0eah,0ech,080h	; cb1a  .....}.....z....
	defb 000h,06fh,0aeh,091h,055h,010h,000h,015h,0d7h,0c2h,0ach,001h,000h,007h,0bfh,081h	; cb2a  .o..U...........
	defb 056h,00ch,000h,007h,0dfh,0fah,02ah,029h,000h,005h,0a6h,0d5h,014h,00ch,000h,007h	; cb3a  V.....*)........
	defb 0c0h,000h,02ch,019h,000h,003h,0b2h,0d4h,054h,00dh,000h,002h,0d7h,0aah,028h,018h	; cb4a  ..,.....T.....(.
	defb 000h,003h,0eeh,000h,058h,00dh,000h,001h,0d7h,04ah,0a8h,019h,000h,002h,0e2h,095h	; cb5a  ....X....J......
	defb 050h,03dh,000h,002h,0f5h,06eh,0b0h,019h,000h,006h,06bh,0fdh,060h,03dh,000h,007h	; cb6a  P=...n....k.`=..
	defb 055h,0fah,0c0h,019h,000h,00fh,0aah,0d5h,080h,00dh,000h,017h,085h,06eh,000h,001h	; cb7a  U............n..
	defb 000h,007h,0a0h,0d0h,001h,000h,001h,00fh,0f0h,000h,002h,008h,000h,00bh,0eah,000h	; cb8a  ................
	defb 001h,000h,005h,007h,0f5h,000h,00ah,002h,00ah,007h,0efh,000h,004h,010h,017h,003h	; cb9a  ................
	defb 0ffh,080h,002h,022h,02bh,003h,0ebh,080h,00dh,010h,017h,005h,0f7h,080h,03eh,00ah	; cbaa  ..."+.........>.
	defb 006h,002h,0fbh,051h,0afh,015h,049h,005h,07eh,0aah,05fh,0a2h,000h,003h,0fbh,055h	; cbba  ...Q..I.~._....U
	defb 0bfh,041h,055h,001h,0ffh,0aah,07fh,002h,028h,001h,0bfh,055h,0bfh,085h,050h,001h	; cbca  .AU.....(..U..P.
	defb 0deh,0abh,07fh,0eah,029h,000h,0bfh,055h,0bfh,0f5h,041h,000h,05fh,0aah,0ffh,0a8h	; cbda  ....)..U..A._...
	defb 02fh,0fbh,03fh,055h,079h,0f5h,055h,0f7h,07fh,0aah,07ah,0bah,02ah,087h,07fh,0d5h	; cbea  /.?Uy.U...z.*...
	defb 074h,0d6h,007h,09dh,05fh,0eeh,07bh,0cah,023h,0feh,0bfh,0fbh,07dh,0c2h,015h,0cfh	; cbfa  t..._.{.#...}...
	defb 09fh,0fch,0feh,0a6h,02ah,0ebh,0afh,0fah,0d5h,0f3h,015h,0d5h,0d7h,0cch,0aeh,0a2h	; cc0a  ....*...........
	defb 001h,0e8h,08fh,040h,094h,03dh,005h,0d1h,01ah,080h,0c8h,019h,000h,0c4h,009h,002h	; cc1a  ...@.=..........
	defb 0c4h,03dh,012h,0a0h,004h,005h,048h,019h,008h,0c0h,084h,001h,060h,03dh,001h,0c0h	; cc2a  .=....H.....`=..
	defb 001h,011h,0e0h,019h,000h,080h,000h,005h,0c0h,03dh,002h,080h,000h,004h,080h,019h	; cc3a  .........=......
	defb 000h,0c0h,028h,001h,0c0h,03dh,001h,080h,008h,001h,080h,019h,000h,080h,000h,001h	; cc4a  ..(..=..........
	defb 0c0h,03dh,000h,080h,000h,000h,0c0h,019h,000h,000h,008h,000h,080h,03dh,000h,000h	; cc5a  .=...........=..
	defb 000h,000h,080h,019h,000h,000h,000h,000h,080h,03dh,000h,000h,000h,000h,080h,019h	; cc6a  .........=......
	defb 000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h	; cc7a  .....=..........
	defb 000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h	; cc8a  .=...........=..
	defb 000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h	; cc9a  .........=......
	defb 000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h	; ccaa  .....=..........
	defb 000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h	; ccba  .=...........=..
	defb 000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,059h	; ccca  .........=.....Y
	defb 005h,055h,055h,055h,055h,07dh,01eh,0ffh,0ffh,0ffh,0ffh,0f9h,027h,0ffh,0ffh,0ffh	; ccda  .UUUU}......'...
	defb 0ffh,0fdh,027h,0ffh,0ffh,0ffh,0ffh,0f9h,07dh,055h,055h,055h,055h,07dh,038h,000h	; ccea  ..'.....}UUUU}8.
	defb 000h,000h,000h,039h,070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h	; ccfa  ...9p....=8.....
	defb 070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h	; cd0a  p....=8.....p...
	defb 000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h	; cd1a  .=8.....p....=8.
	defb 000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h	; cd2a  ....p....=8.....
	defb 070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h	; cd3a  p....=8.....p...
	defb 000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h	; cd4a  .=8.....p....=8.
	defb 000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h	; cd5a  ....p....=8.....
	defb 070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h	; cd6a  p....=8.....p...
	defb 000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h	; cd7a  .=8.....p....=8.
	defb 000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h	; cd8a  ....p....=8.....
	defb 070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h	; cd9a  p....=8.....p...
	defb 000h,03dh,038h,000h,000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h	; cdaa  .=8.....p....=8.
	defb 000h,000h,000h,019h,070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,019h	; cdba  ....p....=8.....
	defb 070h,000h,000h,000h,000h,03dh,038h,000h,000h,000h,000h,039h,078h,000h,000h,000h	; cdca  p....=8....9x...
	defb 000h,07dh,03ah,0aah,0aah,0aah,0aah,0beh,027h,0ffh,0ffh,0ffh,0ffh,0ffh,027h,0ffh	; cdda  .}:.....'.....'.
	defb 0ffh,0ffh,0ffh,0ffh,01dh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,0aah,0aah,0aah,0aah,0bah	; cdea  ................
	defb 000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h	; cdfa  .....=..........
	defb 000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h	; ce0a  .=...........=..
	defb 000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h	; ce1a  .........=......
	defb 000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h	; ce2a  .....=..........
	defb 000h,03dh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h	; ce3a  .=...........=..
	defb 000h,000h,000h,019h,000h,000h,000h,000h,000h,03dh,000h,000h,000h,000h,000h,018h	; ce4a  .........=......
	defb 000h,000h,000h,000h,000h,03ch,000h,000h,000h,000h,000h,01eh,000h,000h,000h,000h	; ce5a  .....<..........
	defb 000h,013h,000h,000h,000h,000h,000h,013h,000h,000h,000h,000h,000h,00dh,000h,000h	; ce6a  ................
	defb 000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce7a  ................
	defb 054h,000h,000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h	; ce8a  T...............
	defb 0ffh,040h,000h,000h,000h,000h,000h,000h,0ffh,080h,000h,000h,000h,000h,000h,000h	; ce9a  .@..............
	defb 07fh,0d0h,000h,000h,000h,000h,000h,000h,0afh,0e0h,000h,000h,000h,000h,000h,000h	; ceaa  ................
	defb 01dh,0d0h,000h,000h,000h,000h,000h,000h,008h,0e0h,000h,000h,000h,000h,000h,000h	; ceba  ................
	defb 01dh,0d5h,055h,055h,056h,000h,000h,000h,008h,0efh,0ffh,0ffh,0fbh,000h,000h,000h	; ceca  ..UUV...........
	defb 01dh,0dfh,0ffh,0ffh,0fdh,000h,000h,000h,008h,0efh,0ffh,0ffh,0ffh,0c0h,000h,000h	; ceda  ................
	defb 01dh,0d5h,055h,055h,057h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; ceea  ..UUW...........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cefa  .....@..........
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf0a  ................
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf1a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf2a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf3a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf4a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf5a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf6a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf7a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf8a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cf9a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; cfaa  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; cfba  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; cfca  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; cfda  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; cfea  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; cffa  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d00a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d01a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d02a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d03a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d04a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d05a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d06a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d07a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d08a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d09a  ................
	defb 01dh,0d0h,000h,000h,007h,0c0h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d0aa  ................
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d0ba  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; d0ca  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d0da  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; d0ea  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,040h,000h,000h	; d0fa  .....@.......@..
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d10a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d11a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d12a  .....@..........
	defb 01dh,0d0h,000h,000h,007h,040h,000h,000h,008h,0e0h,000h,000h,00bh,0c0h,000h,000h	; d13a  .....@..........
	defb 01dh,0d5h,055h,055h,057h,0d5h,055h,040h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h	; d14a  ..UUW.U@........
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; d15a  ................
	defb 01dh,055h,055h,055h,055h,055h,055h,078h,00eh,000h,000h,000h,000h,000h,000h,0b8h	; d16a  .UUUUUUx........
	defb 01eh,000h,000h,000h,000h,000h,000h,070h,00ch,000h,000h,000h,000h,000h,000h,0b8h	; d17a  .......p........
	defb 01eh,0feh,0feh,0feh,0feh,0feh,0feh,070h,00ch,0c6h,0beh,0eeh,0c6h,0eeh,082h,0b8h	; d18a  .......p........
	defb 01eh,0bah,0beh,0d6h,0bah,0eeh,0beh,070h,00ch,0beh,0beh,0d6h,0ceh,0eeh,086h,0b8h	; d19a  .......p........
	defb 01eh,0beh,0beh,0bah,0f6h,0eeh,0beh,070h,00ch,0bah,0beh,082h,0bah,0eeh,0beh,0b8h	; d1aa  .......p........
	defb 01eh,0c6h,082h,0bah,0c6h,0eeh,0bah,070h,00ch,0feh,0feh,0feh,0feh,0feh,0feh,0b8h	; d1ba  .......p........
	defb 01eh,000h,000h,01eh,000h,000h,000h,070h,00ch,000h,000h,01eh,000h,000h,000h,0b8h	; d1ca  .......p........
	defb 01eh,000h,000h,05eh,000h,000h,000h,070h,00ch,000h,000h,07ch,000h,000h,000h,0b8h	; d1da  ...^...p...|....
	defb 01eh,000h,000h,078h,000h,000h,000h,070h,00ch,000h,000h,07eh,000h,000h,000h,0b8h	; d1ea  ...x...p...~....
	defb 01eh,000h,000h,000h,000h,000h,000h,070h,00ch,000h,000h,000h,000h,000h,000h,0b8h	; d1fa  .......p........
	defb 01eh,000h,000h,000h,000h,000h,000h,070h,00ch,000h,000h,000h,000h,000h,000h,0b8h	; d20a  .......p........
	defb 01eh,000h,000h,003h,0f0h,000h,000h,070h,00ch,000h,000h,000h,0f0h,000h,000h,0b8h	; d21a  .......p........
	defb 01eh,000h,000h,001h,0f0h,000h,000h,070h,00ch,000h,000h,003h,0d0h,000h,000h,0b8h	; d22a  .......p........
	defb 01eh,000h,000h,003h,0c0h,000h,000h,070h,00ch,000h,000h,003h,0c0h,000h,000h,0b8h	; d23a  .......p........
	defb 01eh,0feh,0feh,0feh,0feh,0feh,0feh,070h,00ch,0beh,0beh,082h,0bah,0eeh,0c6h,0b8h	; d24a  .......p........
	defb 01eh,0beh,0beh,0beh,0bah,0d6h,0bah,070h,00ch,0beh,0beh,086h,0bah,0d6h,0ceh,0b8h	; d25a  .......p........
	defb 01eh,0beh,0beh,0beh,0d6h,0bah,0f6h,070h,00ch,0beh,0beh,0beh,0d6h,082h,0bah,0b8h	; d26a  .......p........
	defb 01eh,082h,082h,082h,0eeh,0bah,0c6h,070h,00ch,0feh,0feh,0feh,0feh,0feh,0feh,0b8h	; d27a  .......p........
	defb 01eh,000h,000h,000h,000h,000h,000h,070h,00eh,000h,000h,000h,000h,000h,000h,0b8h	; d28a  .......p........
	defb 01dh,000h,000h,000h,000h,000h,000h,070h,00eh,0aah,0aah,0aah,0aah,0aah,0aah,0b8h	; d29a  .......p........
	defb 01dh,0fch,0cch,0ffh,0ffh,0ffh,0ffh,0d0h,00eh,0feh,0eeh,0ffh,0ebh,0feh,0ebh,0e8h	; d2aa  ................
	defb 01dh,0fch,0cch,0ffh,0ffh,0ffh,0ffh,0d0h,00eh,0eah,0aah,0eah,0aah,0aah,0aah,080h	; d2ba  ................
	defb 01dh,0d0h,000h,000h,000h,000h,000h,000h,00eh,0e0h,000h,000h,000h,000h,000h,000h	; d2ca  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d2da  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d2ea  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d2fa  ................
	defb 01dh,0c0h,007h,0f1h,0ffh,0ffh,0fch,000h,00ch,0e0h,00fh,0e3h,0ffh,0ffh,0f8h,000h	; d30a  ................
	defb 01dh,0c0h,005h,041h,055h,055h,050h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d31a  ...AUUP.........
	defb 01dh,0c0h,000h,07ch,07fh,0ffh,0ffh,0c0h,00ch,0e0h,000h,0f8h,0ffh,0ffh,0ffh,080h	; d32a  ...|............
	defb 01dh,0c0h,000h,054h,055h,055h,055h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d33a  ...TUUU.........
	defb 01dh,0c0h,000h,01fh,0ffh,0ffh,0ffh,0fch,00ch,0e0h,000h,03fh,0ffh,0ffh,0ffh,0f8h	; d34a  ...........?....
	defb 01dh,0c0h,000h,015h,055h,055h,055h,050h,0bch,0e0h,000h,000h,000h,000h,000h,000h	; d35a  ....UUUP........
	defb 0fdh,0c1h,0f1h,0ffh,0ffh,0ffh,0ffh,0f0h,0fch,0e3h,0e3h,0ffh,0ffh,0ffh,0ffh,0e0h	; d36a  ................
	defb 0fdh,0c1h,041h,055h,055h,055h,055h,040h,0ach,0e0h,000h,000h,000h,000h,000h,000h	; d37a  ..AUUUU@........
	defb 01dh,0c0h,001h,0f1h,0ffh,0ffh,0ffh,000h,00ch,0e0h,003h,0e3h,0ffh,0ffh,0feh,000h	; d38a  ................
	defb 01dh,0c0h,001h,041h,055h,055h,054h,000h,00ch,0a0h,000h,000h,000h,000h,000h,000h	; d39a  ...AUUT.........
	defb 01dh,0cfh,0c7h,0ffh,0ffh,0ffh,000h,000h,00ch,0efh,08fh,0ffh,0ffh,0feh,000h,000h	; d3aa  ................
	defb 01dh,0c5h,005h,055h,055h,054h,000h,000h,00ch,0a0h,000h,000h,000h,000h,000h,000h	; d3ba  ...UUT..........
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d3ca  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d3da  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00ch,0e0h,000h,000h,000h,000h,000h,000h	; d3ea  ................
	defb 01dh,0c0h,000h,000h,000h,000h,000h,000h,00eh,0a0h,000h,000h,000h,000h,000h,000h	; d3fa  ................
	defb 015h,0c0h,000h,000h,000h,000h,000h,000h,0abh,020h,000h,000h,000h,000h,000h,000h	; d40a  ......... ......
	defb 0fdh,020h,000h,000h,000h,000h,000h,000h,0feh,0c0h,000h,000h,000h,000h,000h,000h	; d41a  . ..............
	defb 0f5h,080h,000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h	; d42a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d43a  ................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; d44a  UUUUUUUUUUUUUUUU
	defb 055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d45a  UU..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d46a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d47a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,055h,055h,055h,055h	; d48a  ........UUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,0aah,0aah	; d49a  UUUUUUUUUU......
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh	; d4aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4da  ................
	defb 0ffh,0ffh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; d4ea  ................
	defb 0aah,0aah,0aah,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; d4fa  ................
	defb 0f3h,0cdh,0fch,0ffh,07fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h	; d50a  ................
	defb 000h,01fh,0f3h,0cdh,0e6h,0ffh,079h,080h,000h,038h,01ch,0e0h,03ch,00eh,00eh,07fh	; d51a  ......y..8..<...
	defb 007h,020h,000h,01eh,033h,0cdh,0e6h,0f0h,079h,080h,000h,03ch,03ch,0e0h,0ffh,00eh	; d52a  . ..3...y..<<...
	defb 00eh,07fh,007h,0c0h,000h,00fh,083h,0cdh,0eeh,0feh,07bh,080h,000h,03eh,07ch,0e1h	; d53a  ..........{..>|.
	defb 0e2h,00eh,00eh,070h,007h,0c0h,000h,007h,0c7h,09bh,0fdh,0feh,0ffh,000h,000h,03fh	; d54a  ...p...........?
	defb 0fch,0e3h,080h,00eh,00eh,070h,007h,0a0h,000h,003h,0e7h,09bh,0f1h,0e0h,0ffh,000h	; d55a  .....p..........
	defb 000h,037h,0ech,0e3h,000h,00eh,00eh,070h,007h,000h,000h,030h,0f7h,09bh,0c1h,0e0h	; d56a  .7.....p...0....
	defb 0f3h,080h,000h,03bh,0dch,0e7h,000h,00fh,0feh,07fh,087h,008h,000h,03fh,0f7h,0f0h	; d57a  ...;.........?..
	defb 081h,0feh,0f1h,080h,000h,039h,09ch,0e7h,000h,00fh,0feh,07fh,087h,000h,000h,03fh	; d58a  .....9.........?
	defb 0bch,0c7h,071h,0bah,0efh,0e0h,000h,038h,01ch,0e7h,000h,00eh,00eh,070h,007h,000h	; d59a  ..q....8.....p..
	defb 000h,07fh,0bch,0c7h,070h,038h,01fh,0e0h,000h,038h,01ch,0e3h,080h,04eh,00eh,070h	; d5aa  ....p8...8...N.p
	defb 007h,000h,000h,078h,03dh,087h,070h,038h,01eh,000h,000h,038h,01ch,0e3h,080h,0eeh	; d5ba  ...x=.p8...8....
	defb 00eh,070h,007h,000h,000h,07fh,03fh,087h,070h,038h,01fh,0c0h,000h,038h,01ch,0e1h	; d5ca  .p....?.p8...8..
	defb 0e3h,0ceh,00eh,070h,007h,000h,000h,03fh,0bfh,0c7h,070h,038h,00fh,0e0h,000h,038h	; d5da  ...p...?..p8...8
	defb 01ch,0e0h,0ffh,08eh,00eh,07fh,0e7h,0feh,000h,007h,0bdh,0e7h,070h,038h,001h,0e0h	; d5ea  ............p8..
	defb 000h,038h,01ch,0e0h,03eh,00eh,00eh,07fh,0e7h,0feh,000h,07fh,0bch,0f7h,07fh,0bfh	; d5fa  .8..>...........
	defb 0dfh,0e0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,03ch,077h	; d60a  ..............<w
	defb 07fh,0bfh,0dfh,0c0h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d61a  ....@...........
	defb 000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; d62a  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d63a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d64a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d65a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0aah	; d66a  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; d67a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d68a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d69a  ................
	defb 000h,000h,000h,000h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h	; d6aa  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,007h,001h	; d6ba  ................
	defb 001h,007h,007h,007h,002h,002h,002h,007h,002h,001h,004h,004h,004h,004h,004h,004h	; d6ca  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; d6da  ................
	defb 001h,001h,007h,007h,002h,046h,046h,046h,006h,002h,004h,004h,004h,004h,004h,004h	; d6ea  .....FFF........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,002h,002h	; d6fa  ................
	defb 001h,001h,007h,007h,002h,046h,046h,006h,006h,002h,004h,004h,004h,004h,004h,004h	; d70a  .....FF.........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,002h,002h	; d71a  ................
	defb 001h,001h,007h,007h,046h,046h,046h,046h,006h,006h,004h,004h,004h,004h,004h,004h	; d72a  ....FFFF........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,002h,002h	; d73a  ................
	defb 001h,001h,007h,007h,006h,046h,046h,006h,006h,001h,004h,004h,004h,004h,004h,004h	; d74a  .....FF.........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,004h,004h	; d75a  ................
	defb 001h,001h,007h,007h,002h,046h,006h,006h,006h,001h,004h,004h,004h,004h,004h,004h	; d76a  .....F..........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,004h,004h	; d77a  ................
	defb 001h,001h,007h,007h,002h,016h,006h,006h,002h,002h,004h,004h,004h,004h,004h,004h	; d78a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,004h,004h	; d79a  ................
	defb 001h,001h,007h,007h,002h,016h,006h,006h,032h,002h,004h,004h,004h,004h,004h,004h	; d7aa  ........2.......
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,004h,004h	; d7ba  ................
	defb 001h,001h,007h,007h,002h,002h,046h,006h,002h,00ah,004h,004h,004h,004h,004h,004h	; d7ca  ......F.........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,007h,007h	; d7da  ................
	defb 001h,001h,007h,007h,002h,002h,046h,002h,002h,001h,004h,004h,004h,004h,004h,004h	; d7ea  ......F.........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,007h,007h	; d7fa  ................
	defb 001h,001h,007h,007h,002h,002h,002h,002h,002h,001h,004h,004h,004h,004h,004h,004h	; d80a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; d81a  ................
	defb 001h,001h,001h,001h,007h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d82a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,006h,006h,006h	; d83a  ................
	defb 006h,006h,006h,001h,007h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d84a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,007h,007h,002h	; d85a  ................
	defb 002h,007h,007h,001h,001h,001h,001h,001h,001h,001h,004h,004h,004h,004h,004h,004h	; d86a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,007h,007h,002h	; d87a  ................
	defb 002h,007h,007h,001h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d88a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,004h,004h,004h	; d89a  ................
	defb 004h,004h,004h,001h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d8aa  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; d8ba  ................
	defb 001h,001h,001h,001h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d8ca  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,007h,007h	; d8da  ................
	defb 002h,005h,005h,007h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d8ea  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; d8fa  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; d90a  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; d91a  ................
	defb 001h,001h,001h,001h,007h,007h,007h,007h,007h,001h,001h,006h,006h,006h,006h,006h	; d92a  ................
	defb 006h,006h,006h,007h,007h,005h,005h,005h,005h,005h,005h,005h,001h,001h,001h,001h	; d93a  ................
	defb 001h,001h,001h,001h,007h,007h,007h,007h,007h,001h,001h,006h,006h,006h,006h,006h	; d94a  ................
	defb 006h,006h,006h,006h,007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,005h,004h	; d95a  ................
	defb 002h,007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,001h,001h,001h,001h,001h	; d96a  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,007h,007h	; d97a  ................
	defb 005h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; d98a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; d99a  ................
	defb 007h,007h,007h,007h,001h,006h,006h,006h,006h,006h,006h,006h,006h,007h,007h,005h	; d9aa  ................
	defb 005h,005h,005h,005h,005h,005h,001h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d9ba  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h	; d9ca  ........

; ----------------------------------------------------------------------
; DATOS traida_vieja: De una version anterior: traer 2.000 bytes de la VRAM
;   (0x3800) a 0x8000. Ahora esos bytes esperan debajo de la BIOS
;   0xd9d2..0xd9df  (13 bytes)
DATA_traida_vieja:
	defb 0f3h,021h,000h,038h,011h,000h,080h,001h,0d0h,007h,0cdh,0e6h,0d9h	; d9d2  .!.8.........

; ======================================================================
; CODIGO 0xd9df..0xd9e6  (7 bytes)
; ======================================================================


L_D9DF:
	call arranque_maquina		;d9df
	di			;d9e2
	jp pruebas		;d9e3

; ----------------------------------------------------------------------
; DATOS resto_d9e6: La rutina de leer la VRAM de esa version, restos de los
;   colores del marco y otra copia de las dos
;   0xd9e6..0xdb47  (353 bytes)
DATA_resto_d9e6:
	defb 07dh,0f3h,000h,0d3h,099h,07ch,000h,0d3h,099h,000h,0dbh,098h,012h,013h,00bh,078h	; d9e6  }....|.........x
	defb 0b1h,020h,0f6h,0c9h,000h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; d9f6  . ..............
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; da06  ................
	defb 001h,001h,001h,001h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; da16  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,007h,007h	; da26  ................
	defb 002h,005h,005h,007h,001h,007h,007h,007h,007h,001h,004h,004h,004h,004h,004h,004h	; da36  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,001h,001h	; da46  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; da56  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; da66  ................
	defb 001h,001h,001h,001h,007h,007h,007h,007h,007h,001h,001h,006h,006h,006h,006h,006h	; da76  ................
	defb 006h,006h,006h,007h,007h,005h,005h,005h,005h,005h,005h,005h,001h,001h,001h,001h	; da86  ................
	defb 001h,001h,001h,001h,007h,007h,007h,007h,007h,001h,001h,006h,006h,006h,006h,006h	; da96  ................
	defb 006h,006h,006h,006h,007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,005h,004h	; daa6  ................
	defb 002h,007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,001h,001h,001h,001h,001h	; dab6  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,007h,007h	; dac6  ................
	defb 005h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; dad6  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; dae6  ................
	defb 007h,007h,007h,007h,001h,006h,006h,006h,006h,006h,006h,006h,006h,007h,007h,005h	; daf6  ................
	defb 005h,005h,005h,005h,005h,005h,001h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; db06  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,0f3h,021h,000h,038h,011h,000h,080h,001h	; db16  .........!.8....
	defb 0d0h,007h,0cdh,0e6h,0d9h,0cdh,041h,0bbh,0f3h,0c3h,000h,040h,07dh,0f3h,000h,0d3h	; db26  ......A....@}...
	defb 099h,07ch,000h,0d3h,099h,000h,0dbh,098h,012h,013h,00bh,078h,0b1h,020h,0f6h,0c9h	; db36  .|.........x. ..
	defb 000h	; db46
