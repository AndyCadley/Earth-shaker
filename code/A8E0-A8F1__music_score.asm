; --- music_score -------------------------------------------
; @done
; Plays the gamma/scale jingle then tallies 20 points onto the
; score (loop_score_inc with B=20), preserving all registers
; around the tally.
; Out: jingle played; SCORE increased by 20; regs preserved
music_score:
	call play_gamma

	push bc
	ld b,20
	push hl
	push bc
	push de
	push af

	call loop_score_inc

	pop af
	pop de
	pop bc
	pop hl

	ret
