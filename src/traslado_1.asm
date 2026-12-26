; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - muda skil1 debajo de la BIOS (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08fd0


; ----------------------------------------------------------------------
; DATOS resto_8fd0: Un byte entre los dibujos y el programa
;   0x8fd0..0x8fd1  (1 bytes)

; ----------------------------------------------------------------------
; ===== MUDAR SKIL1 DEBAJO DE LA BIOS =====
; skil1 son 2.000 bytes de dibujos que tienen que acabar en 0x8000-0x87CF, donde esta el programa en BASIC. Mientras se carga el
; ultimo fichero esperan en la RAM de 0x0000, debajo de la BIOS; de alli los trae src/traslado_2.asm.
; Aqui esta la falta de la cinta: el programa de esta mudanza ocupa el sitio de los 48 bytes de dibujo que seguian (0x87D0-0x87FF).
; Ni se graban ni se copian. La copia arreglada que circula los trae: su skil1 acaba en 0x901F y mueve 2.047 bytes.
; ----------------------------------------------------------------------
DATA_resto_8fd0:
	defb 00ch	; 8fd0

; ======================================================================
; CODIGO 0x8fd1..0x8fef  (30 bytes)
; ======================================================================


muda_skil1:
	di			;8fd1   ; el BASIC no puede interrumpir sin la BIOS
	ld a,(0fa76h)		;8fd2   ; RAM en la pagina 0, lo que apunto slots
	ld (0ffffh),a		;8fd5
	ld a,(0fa77h)		;8fd8   ; la ranura primaria
	out (0a8h),a		;8fdb
	ld hl,08800h		;8fdd   ; donde se ha cargado
	ld de,00000h		;8fe0   ; debajo de la BIOS
	ld bc,007d0h		;8fe3   ; 2.000 bytes: faltan 48
	ldir		;8fe6
	ld a,(0fa75h)		;8fe8   ; la BIOS y el BASIC, a su sitio
	out (0a8h),a		;8feb
	ei			;8fed   ; ya puede interrumpir
	ret			;8fee   ; y sigue el cargador

; ----------------------------------------------------------------------
; DATOS resto_8fef: Un byte de mas
;   0x8fef..0x8ff0  (1 bytes)
DATA_resto_8fef:
	defb 0ffh	; 8fef
