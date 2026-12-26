; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - el byte que sobra (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d804


; ----------------------------------------------------------------------
; DATOS byte_de_mas
;   0xd804..0xd805  (1 bytes)

; ----------------------------------------------------------------------
; ===== UN BYTE DE MAS =====
; mich2 se grabo hasta 0xD804, uno mas de lo que se copia a 0x8000-0x83E7 (0xBF0B). No lo lee nadie.
; ----------------------------------------------------------------------
DATA_byte_de_mas:
	defb 04eh	; d804
