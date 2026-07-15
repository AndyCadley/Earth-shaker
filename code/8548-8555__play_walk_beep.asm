; --- play_walk_beep ----------------------------------------
; @done
; Emit a short beeper click: walk hl from $00FF down to $0000,
; reading each ROM byte, masking the MIC+EAR bits ($18) and
; sending them to port $FE. The descending ROM contents act as
; the waveform; the loop is self-timed by the counter.
; Out: brief tone on the speaker (port $FE)
play_walk_beep:
	ld hl,$00FF ; rst $38	maskable interrupt
	ld a,(hl)
	and $18 ; 0001 1000  mic and beeper
/*
	out (BORDER),a
*/
	dec hl

	ld a,h
	or l
	jr nz,play_walk_beep + 2 ;$854A

	ret
