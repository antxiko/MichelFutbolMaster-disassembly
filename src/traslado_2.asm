; ==========================================================================
; MICHEL FUTBOL MASTER - MSX (Dinamic) - devuelve skil1 a su sitio y arranca (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0db47


; ======================================================================
; CODIGO 0xdb47..0xdb67  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TRAER SKIL1 Y ARRANCAR =====
; Con todo cargado, los 2.000 bytes de debajo de la BIOS vuelven a 0x8000-0x87CF. Ya se puede: el BASIC no hace falta mas.
; Pero su pila sigue ahi, por debajo de 0x83E7 (el CLEAR 20,33767 del cargador), y el ei de 0xDB63 deja entrar a la interrupcion que
; esperaba antes de que el juego ponga la suya: lo que guarda en la pila cae encima de los dibujos recien copiados.
; Despues, el call de 0xD9DF deja otros dos bytes. En total, de 0x8199 a 0x81B2: el portero que se balancea (dibujo 34).
; ----------------------------------------------------------------------
trae_skil1:
	di			;db47   ; sin la BIOS no se puede interrumpir
	ld a,(0fa76h)		;db48   ; RAM en la pagina 0
	ld (0ffffh),a		;db4b
	ld a,(0fa77h)		;db4e   ; la ranura primaria
	out (0a8h),a		;db51
	ld hl,00000h		;db53   ; donde esperaban
	ld de,08000h		;db56   ; su sitio, encima del programa en BASIC y de la pila
	ld bc,007d0h		;db59   ; 2.000 bytes
	ldir		;db5c
	ld a,(0fa75h)		;db5e   ; la BIOS otra vez
	out (0a8h),a		;db61
	ei			;db63   ; AQUI: entra la interrupcion pendiente, con la pila encima de los dibujos
	jp 0d9dfh		;db64   ; al juego: 0xD9DF pone su pila y salta a 0x4000

; ----------------------------------------------------------------------
; DATOS resto_db67: Un byte de mas
;   0xdb67..0xdb68  (1 bytes)
DATA_resto_db67:
	defb 02bh	; db67
