; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - buscar la RAM (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x909f  (159 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BUSCAR LA RAM =====
; Prueba las ranuras de una en una: da la vuelta a los bits de un byte y mira si se queda asi. Deja en 0xFA75-0xFA78 lo que hay que sacar
; por el puerto 0xA8 y poner en 0xFFFF para ver RAM en las paginas 0 y 1. Solo lo trae la cara B; la A busca la suya con src/arranque.asm.
; ----------------------------------------------------------------------
busca_ram:
	di			;9000
	in a,(0a8h)		;9001   ; las ranuras de ahora
	ld b,a			;9003
	ex af,af'			;9004   ; guardadas para el final
	ld a,b			;9005
	and 030h		;9006   ; la de la pagina 2, donde se esta ejecutando esto
	ld b,a			;9008
	in a,(0a8h)		;9009
	and 0f0h		;900b   ; sin la pagina 0
	dec a			;900d   ; una menos: el bucle empieza sumando
	ld hl,00000h		;900e   ; se prueba en la direccion 0
pagina_0:
	inc a			;9011
	out (0a8h),a		;9012   ; otra ranura primaria en la pagina 0
	ld c,a			;9014
	ld a,(hl)			;9015   ; cambia el byte
	cpl			;9016
	ld (hl),a			;9017
	cp (hl)			;9018   ; y mira si ha cambiado
	ld a,c			;9019
	jr z,pagina_1		;901a   ; es RAM
	ld e,000h		;901c   ; si no, las cuatro secundarias
pagina_0_secundaria:
	ld a,c			;901e   ; esa misma ranura en la pagina 3, para llegar a su registro 0xFFFF
	rrca			;901f
	rrca			;9020
	and 0c0h		;9021
	or b			;9023
	out (0a8h),a		;9024
	ld a,(0ffffh)		;9026   ; se lee al reves
	cpl			;9029
	and 0f0h		;902a   ; sin la pagina 0
	or e			;902c
	ld (0ffffh),a		;902d   ; la secundaria E en la pagina 0
	ld a,c			;9030
	out (0a8h),a		;9031   ; y otra vez a probar
	ld a,(hl)			;9033
	cpl			;9034
	ld (hl),a			;9035
	cp (hl)			;9036
	ld a,c			;9037
	jr z,pagina_1		;9038   ; es RAM
	inc e			;903a
	ld a,e			;903b
	cp 004h		;903c   ; las cuatro
	jr nz,pagina_0_secundaria		;903e
	ld a,c			;9040
	jr pagina_0		;9041   ; la primaria siguiente. Si no hay RAM en ninguna, no acaba nunca
pagina_1:
	sub 004h		;9043   ; una menos: el bucle empieza sumando
	ld hl,04000h		;9045   ; ahora en la 0x4000
pagina_1_ranura:
	add a,004h		;9048
	out (0a8h),a		;904a   ; otra ranura en la pagina 1
	ld c,a			;904c
	ld a,(hl)			;904d   ; la misma prueba
	cpl			;904e
	ld (hl),a			;904f
	cp (hl)			;9050
	ld a,c			;9051
	jr z,ram_encontrada		;9052   ; es RAM
	ld e,000h		;9054
pagina_1_secundaria:
	ld a,c			;9056   ; a la pagina 3, para su registro 0xFFFF
	rrca			;9057
	rrca			;9058
	rrca			;9059
	rrca			;905a
	and 0c0h		;905b
	or b			;905d
	out (0a8h),a		;905e
	ld a,(0ffffh)		;9060   ; se lee al reves
	cpl			;9063
	and 0f3h		;9064   ; sin la pagina 1
	or e			;9066
	ld (0ffffh),a		;9067   ; la secundaria, en los bits 2 y 3
	ld a,c			;906a
	out (0a8h),a		;906b   ; y otra vez a probar
	ld a,(hl)			;906d
	cpl			;906e
	ld (hl),a			;906f
	cp (hl)			;9070
	ld a,c			;9071
	jr z,ram_encontrada		;9072   ; es RAM
	ld a,e			;9074
	add a,004h		;9075
	ld e,a			;9077
	cp 010h		;9078   ; las cuatro
	jr nz,pagina_1_secundaria		;907a
	ld a,c			;907c
	jr pagina_1_ranura		;907d   ; la primaria siguiente
ram_encontrada:
	ex af,af'			;907f
	ld (0fa75h),a		;9080   ; las de antes, para volver
	out (0a8h),a		;9083   ; y las repone
	ex af,af'			;9085
	ld (0fa77h),a		;9086   ; con RAM en las paginas 0 y 1
	ld a,(0ffffh)		;9089   ; la secundaria, como hay que escribirla
	cpl			;908c
	ld (0fa76h),a		;908d
	in a,(0a8h)		;9090   ; y otra combinacion: la RAM de la pagina 2 en la 1
	ld c,a			;9092
	srl a		;9093   ; dos bits a la derecha: de la pagina 2 a la 1
	srl a		;9095
	and 00ch		;9097
	or c			;9099
	ld (0fa78h),a		;909a   ; para copiar a 0x4000 sin quitar la BIOS
	ei			;909d
	ret			;909e

; ----------------------------------------------------------------------
; DATOS resto_909f: Un byte suelto
;   0x909f..0x90a0  (1 bytes)
DATA_resto_909f:
	defb 0aah	; 909f
