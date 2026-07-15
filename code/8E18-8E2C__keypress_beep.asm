; --- keypress_beep ----------------------------------------
; @done
; Emits a short keypress click/beep by toggling the speaker
; bit ($18) on port $FE with a decreasing delay loop. Saves
; BC/DE and runs with interrupts disabled.
; Out: click played on the beeper
keypress_beep:
	push bc
	push de
	di
	ld d,$00
	xor a

loop_keybeep:
	ld e,d

beep_delay:
	dec e
	jr nz,beep_delay

/*
	out (BORDER),a
*/
	xor $18
	dec d
	jr nz,loop_keybeep

	ei
	pop de
	pop bc

	ret
