; --- stop_walking -----------------------------------------
; @done
; Ends the player's walk: clears the IS_WALKING flag and
; tail-calls clear_move_flags to reset the direction flags.
; Out: IS_WALKING=0; move flags cleared (via clear_move_flags)
stop_walking:
	ld hl,IS_WALKING
	ld (hl),$00

	jp clear_move_flags