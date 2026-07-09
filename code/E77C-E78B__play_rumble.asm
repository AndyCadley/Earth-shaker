; --- play_rumble --------------------------------------------
; @done
; Play the falling/rumble SFX three times at descending pitch
; (d = 6, 4, 2), patching play_falling_beep's pitch operand
; before each pass. Fired when a boulder/brick is pushed.
play_rumble:
	ld d,$06
.loop:
	ld a,d
	ld (pitch_smc+1),a ; SMC: set play_falling_beep pitch

	push de
	call play_falling_beep
	pop de

	dec d
	dec d ; d = 6, 4, 2
	jr nz,.loop

	ret
