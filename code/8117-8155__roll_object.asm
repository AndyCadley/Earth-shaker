; --- roll_object --------------------------------------------
; @done
; Continuation of fall_object when the cell below is blocked: if
; the object can't rest (not player/earth/empty) roll it off to
; the left, else the right, when that side and its below-diagonal
; are both clear.
; In:  hl -> cell, de -> cell below, b = column (1..30)
roll_object:
	ld a,(de)
	cp OBJECT.PLAYER1
	ret z

	cp OBJECT.PLAYER2
	ret z

	cp OBJECT.EARTH
	ret z

	cp OBJECT.NONE
	ret z

	ld a,b
	cp $01
	jr z,.try_right

	dec hl
	dec de

	ld a,(de)
	or (hl)
	jr z,.roll_left

	inc hl
	inc de

	jr .try_right

.roll_left:
	inc hl
	ld a,(hl)
	dec hl
	ld (hl),a
	inc hl

	ld a,OBJECT.NONE
	ld (de),a
	ld (hl),a
	inc de

	ret
.try_right:
	ld a,b
	cp $1E
	ret z

	inc de
	inc hl

	ld a,(de)
	or (hl)
	jr z,.roll_right

	dec de
	dec hl

	ret

.roll_right:
	dec hl
	ld a,(hl)
	inc hl
	ld (hl),a
	dec hl
	ld a,OBJECT.NONE
	ld (de),a
	ld (hl),a
	dec de

	ret
