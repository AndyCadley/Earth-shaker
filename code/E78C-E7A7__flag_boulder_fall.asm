; --- flag_boulder_fall --------------------------------------
; @done
; A boulder just fell one cell. If the cell two rows below
; (hl+$3C) is not empty, set boulder_impact (a landing/impact flag). Always
; set boulder_fell so the fall SFX plays.
; In:  hl -> boulder's new cell
flag_boulder_fall:
	push hl
	push de
	ld de,$003C
	add hl,de
	ld a,$20
	cp (hl)
	jr z,.done
	xor a
	cp (hl)
	jr z,.done
	ld a,$FF
	ld (boulder_impact),a
.done:
	pop de
	pop hl
	ld a,$FF
	ld (boulder_fell),a
	ret