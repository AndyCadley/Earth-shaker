; --- arm_null_move ------------------------------------------
; @done
; Arm move_handler with the do-nothing null_move_handler. If the
; target tile is impassable (a >= OBJECT.FIRE) discard the two
; pending return frames (+ bc) so the whole push aborts back to
; the direction routine instead of stepping the player.
; In:  a = object code
arm_null_move:
	ld hl,null_move_handler
	ld (move_handler),hl
	cp OBJECT.FIRE
	ret c

	pop hl
	pop hl
	pop bc

	ret
