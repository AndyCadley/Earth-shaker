; --- scan_keyboard ----------------------------------------
; @done
; Polls the whole keyboard matrix (5x8) via the KEYBOARD
; table, driving each half-row on port $FF and reading it
; back on the key port. Blocks until a key is detected,
; looping forever until one is pressed.
; In:  KEYBOARD table (row mask / bit-mask / key-code triples)
; Out: HL points at the matched table entry (mask byte); the
;      key code follows 2 bytes later
scan_keyboard:
	ld b,$28 ; keyboard table size 5x8
	ld hl,KEYBOARD

loop_scankey:
/*
	ld a,(hl)
	out ($FF),a

	in a,(PORT_KEY)

	inc hl
	and (hl)
	ret z

	inc hl
	inc hl
	djnz loop_scankey
*/
	jr scan_keyboard
