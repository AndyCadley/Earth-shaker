; --- hit_bubble_right ---------------------------------------
; @done
; BUBBLE interaction moving RIGHT. First walk 21 rows back to
; test the player is not on the right edge column; then look at
; the cell to the right (hl+1): EARTH/empty -> spawn a bubble
; ($0E) and spread (bubble_clear_right); FIRE -> award_100.
; (Mirror of hit_bubble_left.)
; In:  hl -> target cell
hit_bubble_right:
	push hl
	ld de,COLOR_EARTH
	sbc hl,de
	ld de,$001E
	ld b,$15 ; 21 rows

.search:
	sbc hl,de
	jr nz,.checked
	pop hl
	ret

.checked:
	djnz .search
	pop hl
	push hl
	inc hl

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
	ld (hl),OBJECT.BUBBLE
	nop

	jp bubble_clear_right
