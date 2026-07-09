; --- play_bleep --------------------------------------------
; @done
; Plays a three-note rising "bleep": three BEEPER calls with
; halving length ($200,$100,$080) and doubling period
; ($05,$0A,$14).
; Out: three short tones emitted via the speaker
play_bleep:
	ld hl,$0200
	ld de,$0005
	call BEEPER

	ld hl,$0100
	ld de,$000A
	call BEEPER

	ld hl,$0080
	ld de,$0014
	call BEEPER

	ret
