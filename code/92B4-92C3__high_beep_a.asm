; --- high_beep_a --------------------------------------------
; @done
; Unreferenced (no caller/label in the original). Emit a high
; tone via the ROM BEEPER: l ($40 = 64) iterations at period 1,
; then di. (h is loaded but unused by the loop.)
high_beep_a:
	ld hl,$0140

.loop:
	ld de,$0001
	push hl
	call BEEPER
	pop hl
	dec l
	jr nz,.loop

	di
	ret
