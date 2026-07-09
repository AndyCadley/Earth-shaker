; --- check_up_object ----------------------------------------
; @done
; Entry for an upward move (mirror of check_move_to). Register
; commit_move_up as the move handler, then guard + dispatch on
; the object in the target cell.
; In:  hl = target cell (one row up)
check_up_object:
	push hl
	ld hl,commit_move_up
	ld (move_handler),hl
	pop hl

	jp up_object_guard
