; --- reset_level_state --------------------------------------
; @done
; Re-initialise per-level state before (re)starting a level:
; clear the level bookkeeping (reset_exit_and_counter), rebuild the graphics /
; HUD (prepare_game) and reset the time bar (init_timeline).
reset_level_state:
	call reset_exit_and_counter
	call prepare_game
	call init_timeline

	ret
