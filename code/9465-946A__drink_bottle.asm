; --- drink_bottle ------------------------------------------
; @done
; Handler for walking onto a BOTTLE object: awards an extra life
; then resumes movement via the stored move handler.
; Out: LIVES incremented; jumps to run_move_handler
drink_bottle:
	call increase_lives
	jp run_move_handler