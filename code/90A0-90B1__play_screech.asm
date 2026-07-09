; --- play_screech -----------------------------------------
; @done
; Screech sound effect: 256 short BEEPER tones whose pitch is
; taken from successive bytes read starting at $0000 (ROM),
; giving a noisy, varying screech.
; Note: DE = $0001 (duration); loops until L wraps to 0
play_screech:
	ld hl,$0000
	ld de,$0001

.loop:
	push hl
	ld l,(hl)
	push de

	call BEEPER

	pop de
	pop hl
	dec l
	jr nz,.loop

	ret
