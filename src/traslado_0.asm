; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - muda skil0 a la pagina 1 (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c800


; ======================================================================
; CODIGO 0xc800..0xc81e  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MUDAR SKIL0 A LA PAGINA 1 =====
; skil0 se carga en 0x8800 y arranca aqui: copia sus 16 KB a la RAM de 0x4000-0x7FFF, donde el BASIC tiene su ROM, y vuelve.
; ----------------------------------------------------------------------
muda_skil0:
	di			;c800   ; el BASIC no puede interrumpir sin su ROM
	ld a,(0fa78h)		;c801   ; RAM en la pagina 1, lo que apunto slots
	out (0a8h),a		;c804   ; la ranura
	ld a,(0fa76h)		;c806   ; y su ranura secundaria
	ld (0ffffh),a		;c809
	ld hl,08800h		;c80c   ; donde se ha cargado
	ld de,04000h		;c80f   ; donde se ejecuta
	ld bc,04000h		;c812   ; 16 KB
	ldir		;c815
	ld a,(0fa75h)		;c817   ; las ranuras del BASIC
	out (0a8h),a		;c81a
	ei			;c81c   ; ya puede interrumpir
	ret			;c81d   ; y sigue el cargador

; ----------------------------------------------------------------------
; DATOS resto_c81e: Un byte de mas
;   0xc81e..0xc81f  (1 bytes)
DATA_resto_c81e:
	defb 079h	; c81e
