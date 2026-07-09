; --- run_move_handler ---------------------------------------
; @done
; Tail-call the pending move handler: object-interaction routines
; end with `jp run_move_handler` to perform the queued directional
; move (move_handler was set to is_<dir>_pressed_N by the
; check_*_object / check_move_to entry).
run_move_handler:
	ld hl,(move_handler)
	jp (hl)
