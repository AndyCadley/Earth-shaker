; --- collect_object -----------------------------------------
; @done
; Apply the effect of a collectible tile whose object code is in
; a: CRYSTAL -> crystal_collected, TIME -> add_time_units,
; BOTTLE -> increase_lives, ANTIGRAV -> activate_antigrav. First
; arms the null move handler (arm_null_move), which also aborts
; the whole push on an impassable tile.
; In:  a = object code at the target cell
collect_object:
	call arm_null_move

	NOP_3

	cp OBJECT.CRYSTAL
	jp z,crystal_collected

	cp OBJECT.TIME
	jp z,add_time_units

	cp OBJECT.BOTTLE
	jp z,increase_lives

	cp OBJECT.ANTIGRAV
	jp z,activate_antigrav

; do-nothing continuation stored in move_handler by arm_null_move
null_move_handler:
	ret
