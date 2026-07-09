; --- play_gravity ------------------------------------------
; @done
; Plays a falling/gravity sound effect: an outer loop sweeps
; the pitch (C from $A0 downward in steps of 8) while an inner
; loop drives BEEPER for the current period.
; Out: tone emitted via the speaker (OUT to BEEPER)
; Note: destroys A/BC/DE/HL.
play_gravity:
	ld c,$A0

.pitch_loop:
	ld a,c
	add a,$3C
	ld l,a
	ld h,$00
	ld de,$0002

.tone_loop:
	push de
	push hl
	push bc

	call BEEPER

	pop bc
	pop hl
	pop de

	dec l
	ld a,l
	cp c
	jr nz,.tone_loop

	dec c
	dec c
	dec c
	dec c
	dec c
	dec c
	dec c
	dec c
	jr nz,.pitch_loop

	ret
