; --- time_to_score -----------------------------------------
; @done
; End-of-level bonus: converts remaining time into score,
; looping (beep + decrease_timeline + increase_score +
; print_scoreinfo) until the time bar is empty ($52C0 = 0).
; Note: disables interrupts for the duration (DI/EI).
time_to_score:
	di
	ld d,$00

loop_convert:
	push de
	call play_scoretime
	call decrease_timeline
	call increase_score
	call print_scoreinfo
	pop de
	dec d

	ld a,($52C0) ; timeline start address
	or a
	jr nz,loop_convert

	ei

	ret
