; --- hit_bubble_up ------------------------------------------
; @done
; BUBBLE interaction moving UP (mirror of hit_bubble_down): look
; one row up (hl - $1E); if it is EARTH ($06) or empty spawn a
; bubble ($0E); if FIRE ($0F) resolve via award_100 (explode_and_score);
; else nothing. Guarded by a top-of-buffer bounds check.
; In:  hl -> target cell
hit_bubble_up:
	push hl
	ld de,UNPACKED_LEVEL+$1E ; bounds check (near top of buffer)
	sbc hl,de
	pop hl

	ret c

	push hl
	ld de,$001E
	sbc hl,de

	ld a,(hl)
	cp OBJECT.EARTH ; EARTH?
	jr z,.spawn

	or a ; empty?
	jr z,.spawn

	cp OBJECT.FIRE ; FIRE?
	jr z,.fire

	pop hl

	ret

.fire:
	call explode_and_score
	pop hl

	jp run_move_handler

.spawn:
	ld (hl),OBJECT.BUBBLE ; place BUBBLE above
	pop hl

	jp run_move_handler
