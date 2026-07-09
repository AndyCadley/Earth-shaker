; --- fall_or_roll -------------------------------------------
; @done
; Per-cell entry for the gravity scan: record whether this cell
; is earth ($06) in fall_cushion (so a boulder landing on earth
; won't crush the player below), then drop into fall_object.
; In:  hl -> cell
fall_or_roll:
	push af
	xor a
	ld (fall_cushion),a

	NOP_3

	ld a,(hl)
	cp $06
	jr nz,.done
	ld a,$FF
	ld (fall_cushion),a
.done:
	pop af
	jp fall_object