; --- reset_exit_and_counter ---------------------------------
; @done
; Level-start reset: reset the exit state (reset_exit_state) and
; clear the boulder-in-fire beep counter (fire_beep_timer).
reset_exit_and_counter:
	call reset_exit_state

	ld hl,0
	ld (fire_beep_timer),hl

	ret
