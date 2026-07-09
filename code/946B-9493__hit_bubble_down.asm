; --- hit_bubble_down ----------------------------------------
; @done
; BUBBLE interaction moving DOWN (mirror of hit_bubble_up).
; Look at the cell one row below
; (hl + $1E): if it is EARTH ($06) or empty ($00) spawn a bubble
; there ($0E); if it is FIRE ($0F) resolve it via award_100
; (explode_and_score); otherwise do nothing. Then perform the queued move.
; In:  hl = target cell
hit_bubble_down:
	push hl
	ld de,UNPACKED_LEVEL+$23A ; last-row start (bottom bound)
	sbc hl,de
	pop hl
	ret nc

	push hl
	ld de,$001E ; +30 (one row down)
	add hl,de
	nop

	ld a,(hl)
	cp OBJECT.EARTH
	jr z,.spawn

	or a ; empty?
	jr z,.spawn

	cp OBJECT.FIRE
	jr z,.fire

	pop hl

	ret

.fire:
	call explode_and_score

	pop hl

	jp run_move_handler

.spawn:
	ld (hl),OBJECT.BUBBLE
	pop hl

	jp run_move_handler
