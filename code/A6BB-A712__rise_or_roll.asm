; --- rise_or_roll -------------------------------------------
; @done
; Antigravity move for one cell: hl -> lower cell, de -> the cell
; above it. If above is empty the object rises into it, flagging
; boulder_fell for a boulder or object_moved otherwise (for the SFX). If
; above is blocked and the object isn't a player/earth/empty, try
; to roll it off left, else right, when that side and its
; above-diagonal are both clear.
; In:  hl -> lower cell, de -> upper cell, b = column (1..30)
; (Mirror of fall_or_roll, the normal-gravity engine.)
rise_or_roll:
	ld a,(de)
	or a
	jr nz,.occupied
	ld a,(hl)
	ld (hl),OBJECT.NONE
	ld (de),a
	cp OBJECT.BOULDER ; boulder
	jr nz,.not_boulder
	ld a,$FF
	ld (boulder_fell),a
	jr .done
.not_boulder:
	ld a,$FF
	ld (object_moved),a
.done:
	ret

.occupied:
	ld a,(de)
	cp OBJECT.PLAYER1 ; player1
	ret z
	cp OBJECT.PLAYER2 ; player2
	ret z
	cp OBJECT.EARTH ; earth
	ret z
	cp OBJECT.NONE ; none?
	ret z

	ld a,b
	cp $1E ; 30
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
	cp $01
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
