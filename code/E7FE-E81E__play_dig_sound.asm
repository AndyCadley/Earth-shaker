; --- play_dig_sound -----------------------------------------
; @done
; Dig/earth SFX: four ascending falling-beeps (pitch 1, 2, 4, 10),
; patching play_falling_beep's pitch operand (pitch_smc+1) before each.
; Played by the push-scheme direction routines when digging earth.
play_dig_sound:
	ld a,$01
	ld (pitch_smc+1),a ; SMC: set play_falling_beep pitch
	call play_falling_beep

	ld a,$02
	ld (pitch_smc+1),a ; SMC
	call play_falling_beep

	ld a,$04
	ld (pitch_smc+1),a ; SMC
	call play_falling_beep

	ld a,$0A
	ld (pitch_smc+1),a ; SMC
	call play_falling_beep

	ret
