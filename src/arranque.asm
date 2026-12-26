; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - busca RAM en la pagina 1 y muda alli la primera mitad (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c3e8


; ======================================================================
; CODIGO 0xc3e8..0xc4c4  (220 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; BUSCAR RAM Y MUDAR LA PRIMERA MITAD
; "mich1" se carga en 0x83E8, encima del BASIC. Este trozo del final busca RAM en la pagina 1, donde el BASIC
; tiene su ROM, copia alli los 16 KB del juego, deja la ROM como estaba y vuelve: el cargador sigue con "mich2".
; ----------------------------------------------------------------------
muda_primera_mitad:
	di			;c3e8   ; con la pagina cambiada, nada de interrupciones
	in a,(099h)		;c3e9   ; apaga el aviso del VDP
	ld b,001h		;c3eb   ; la pagina de 0x4000
	call ranura_de_pagina		;c3ed   ; que ranura tiene
	ld (0c4c4h),a		;c3f0   ; la guarda
	ld a,040h		;c3f3   ; la pagina donde se busca
	ld (0c4c8h),a		;c3f5   ; para despues
	call busca_ram_en		;c3f8   ; RAM en ella
	jr c,L_C40E		;c3fb   ; no hay
	ld a,(0c4c9h)		;c3fd   ; donde la ha encontrado
	ld (0c4c5h),a		;c400   ; y la apunta
	call copia_juego		;c403   ; copia el juego
	ld a,(0c4c4h)		;c406   ; la ROM del BASIC, a su sitio
	ld h,040h		;c409   ; la pagina 1
	jp 00024h		;c40b   ; BIOS ENASLT - Switches to specified slot and page definitively | y de vuelta por la BIOS
L_C40E:
	ld hl,0c4d1h		;c40e   ; no hay RAM: DinaMiC Insuficiente RAM!
L_C411:
	ld a,(hl)			;c411   ; letra a letra
	cp 0ffh		;c412   ; el final del texto
	jr z,L_C41C		;c414
	call 000a2h		;c416   ; BIOS CHPUT - Displays one character | con la BIOS
	inc hl			;c419
	jr L_C411		;c41a
L_C41C:
	ld a,0ffh		;c41c   ; un buen rato
	call espera		;c41e
	rst 0			;c421   ; y reinicia
ranura_de_pagina:		; A = la ranura de la pagina B, como la quiere la BIOS
	in a,(0a8h)		;c422   ; las cuatro ranuras
	inc b			;c424   ; una mas, para restarla enseguida
	push bc			;c425
L_C426:
	dec b			;c426   ; dos bits por pagina
	jr z,L_C42D		;c427
	rrca			;c429   ; la pagina siguiente
	rrca			;c42a
	jr L_C426		;c42b
L_C42D:
	and 003h		;c42d   ; la primaria
	ld e,a			;c42f
	ld d,000h		;c430
	ld hl,0fcc1h		;c432   ; tiene subranuras?
	add hl,de			;c435
	ld e,a			;c436
	ld a,(hl)			;c437   ; su aviso de subranuras
	and 080h		;c438   ; el bit 7 lo dice
	or e			;c43a   ; junta las dos cosas
	ld e,a			;c43b
	inc hl			;c43c
	inc hl			;c43d
	inc hl			;c43e
	inc hl			;c43f
	ld a,(hl)			;c440   ; la secundaria
	pop bc			;c441
L_C442:
	dec b			;c442   ; dos bits por pagina
	jr z,L_C449		;c443
	rrca			;c445   ; la pagina siguiente
	rrca			;c446
	jr L_C442		;c447
L_C449:
	rlca			;c449
	rlca			;c44a
	and 00ch		;c44b   ; a los bits 2 y 3
	or e			;c44d   ; subranura y ranura
	ret			;c44e
busca_ram_en:		; Carry si no hay
	xor a			;c44f   ; desde la ranura 0
L_C450:
	ld (0c4c6h),a		;c450   ; la que se prueba
	ld e,a			;c453
	ld d,000h		;c454
	ld hl,0fcc1h		;c456
	add hl,de			;c459
	bit 7,(hl)		;c45a   ; con subranuras?
	jr nz,L_C47C		;c45c
	ld a,(0c4c8h)		;c45e
	ld h,a			;c461
	ld a,(0c4c6h)		;c462   ; la que se prueba
	ld (0c4c9h),a		;c465   ; y la apunta
	call 00024h		;c468   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c46b   ; hay RAM?
	jr nz,L_C472		;c46e
	xor a			;c470   ; encontrada
	ret			;c471
L_C472:
	ld a,(0c4c6h)		;c472   ; la siguiente
	inc a			;c475
	cp 004h		;c476   ; cuatro
	jr c,L_C450		;c478
	scf			;c47a   ; ninguna
	ret			;c47b
L_C47C:
	xor a			;c47c   ; desde la subranura 0
L_C47D:
	ld (0c4c7h),a		;c47d   ; la que se prueba
	rlca			;c480
	rlca			;c481
	and 00ch		;c482   ; a los bits 2 y 3
	set 7,a		;c484   ; con subranura
	ld e,a			;c486
	ld a,(0c4c6h)		;c487
	or e			;c48a   ; con su primaria
	ld e,a			;c48b
	ld a,(0c4c8h)		;c48c
	ld h,a			;c48f
	ld a,e			;c490
	ld (0c4c9h),a		;c491   ; y la apunta
	call 00024h		;c494   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c497   ; hay RAM?
	jr nz,L_C49E		;c49a
	xor a			;c49c   ; encontrada
	ret			;c49d
L_C49E:
	ld a,(0c4c7h)		;c49e   ; la siguiente
	inc a			;c4a1
	cp 004h		;c4a2   ; cuatro
	jr c,L_C47D		;c4a4
	jr L_C472		;c4a6
hay_ram:		; Escribe la palabra DinaMiC y mira si se queda
	ld a,(0c4c8h)		;c4a8   ; la pagina
	ld d,a			;c4ab
	ld e,000h		;c4ac
	ld hl,0c4cah		;c4ae   ; las siete letras
	push de			;c4b1
	push hl			;c4b2
	ld bc,00007h		;c4b3
	ldir		;c4b6   ; las copia
	pop hl			;c4b8
	pop de			;c4b9
	ld b,007h		;c4ba   ; y las compara
L_C4BC:
	ld a,(de)			;c4bc   ; lo que hay contra lo que se puso
	cp (hl)			;c4bd   ; no es RAM
	ret nz			;c4be
	inc de			;c4bf
	inc hl			;c4c0
	djnz L_C4BC		;c4c1
	ret			;c4c3

; ----------------------------------------------------------------------
; DATOS variables: Ranura de antes, ranura buena y las que se van probando
;   0xc4c4..0xc4ca  (6 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h	; c4c4

; ----------------------------------------------------------------------
; DATOS texto_dinamic: La palabra de la prueba y lo que se escribe si no hay
;   RAM
;   0xc4ca..0xc4e4  (26 bytes)
DATA_texto_dinamic:
	defb 044h,069h,04eh,061h,04dh,069h,043h,00dh,049h,06eh,073h,075h,066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h,04dh,021h,0ffh	; c4ca  DiNaMiC.Insuficiente RAM!.

; ======================================================================
; CODIGO 0xc4e4..0xc4fd  (25 bytes)
; ======================================================================


espera:		; A veces cuatro mil vueltas
	or a			;c4e4   ; si es 0, 256
	ld b,a			;c4e5
L_C4E6:
	ld hl,00fa0h		;c4e6   ; cuatro mil
L_C4E9:
	dec hl			;c4e9
	ld a,h			;c4ea
	or l			;c4eb   ; hasta cero
	jr nz,L_C4E9		;c4ec
	djnz L_C4E6		;c4ee
	ret			;c4f0
copia_juego:		; De 0x83E8 a 0x4000
	ld hl,083e8h		;c4f1   ; donde se ha cargado
	ld de,04000h		;c4f4   ; donde se ejecuta casi todo
	ld bc,04000h		;c4f7   ; 16 KB
	ldir		;c4fa   ; y vuelve con el ret de detras
	ret			;c4fc
