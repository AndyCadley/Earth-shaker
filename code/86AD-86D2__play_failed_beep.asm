; --- play_failed_beep --------------------------------------
; @done
; Plays the "failed"/death buzzer directly on the speaker,
; toggling OUT ($FE) with hand-timed delay loops over a
; descending pitch sweep.
; Note: disables interrupts (DI) for accurate timing, EI on exit.
play_failed_beep:
	di
	ld hl,$0180

.sweep:
	ld c,(hl)
	and $7F
	ld b,$08

.pulse:
	xor a
/*
	out (BORDER),a
*/
	ld e,c
.wait_low:
	dec e
	jr nz,.wait_low

	ld a,$18
/*
	out (BORDER),a
*/
	ld a,l
	and $7F
	ld e,a
	xor a
	sub e
	sub c
	ld e,a

.wait_high:
	dec e
	jr nz,.wait_high
	djnz .pulse

	dec l
	jr nz,.sweep

	ei

	ret
