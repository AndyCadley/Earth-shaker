; --- play_open_door ---------------------------------------
; @done
; Door-opening sound effect produced on the border port.
; Nested loops toggle BORDER between 0 and $18 with a delay
; that shortens each pass ($0180 down to 1), sweeping pitch.
; Note: disables interrupts (di) for the effect, ei on exit
play_open_door:
	di
	ld hl,$0180

.outer:
	ld c,(hl)
	and $7F
	ld b,$08

.inner:
	xor a
/*
	out (BORDER),a
*/
	ld e,c
.wait_off:
	dec e
	jr nz,.wait_off

	ld a,$18
/*
	out (BORDER),a
*/
	ld e,l
.wait_on:
	dec e
	jr nz,.wait_on
	djnz .inner

	dec l
	jr nz,.outer

	ei

	ret
