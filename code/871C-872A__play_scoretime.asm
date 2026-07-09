; --- play_scoretime ----------------------------------------
; @done
; Emits one short tick of the time-to-score tally sound via
; BEEPER, pitched from D, then lowers D by 3.
; In:  D = current tally pitch/countdown value
; Out: D decremented by 3.
play_scoretime:
	ld h,$00
	ld l,d
	push de
	ld de,$0001

	call BEEPER

	pop de
	dec d
	dec d
	dec d

	ret
