; --- high_beep_b --------------------------------------------
; @done
; Unreferenced (no caller/label in the original). As high_beep_a
; but l ($80 = 128) iterations.
high_beep_b:
	ld hl,$0080

.loop:
	ld de,$0001
	push hl
	call BEEPER
	pop hl
	dec l
	jr nz,.loop

	di
	ret
