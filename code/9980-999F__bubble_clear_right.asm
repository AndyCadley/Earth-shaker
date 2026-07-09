; --- bubble_clear_right -------------------------------------
; @done
; Continuation of hit_bubble_right after a bubble is spawned:
; walk 21 rows to locate the row, then blank ($20) the cell two
; to the right if it is empty, and run the queued move.
; In:  hl -> spawn cell, one extra hl saved on the stack
bubble_clear_right:
	ld de,COLOR_EARTH
	sbc hl,de
	ld de,$001E
	ld b,$15

.search:
	sbc hl,de
	jr nz,.next
	jr .blank

.next:
	djnz .search
	pop hl
	push hl
	inc hl
	inc hl

	ld a,(hl)
	or a
	jr nz,.done

.blank:
	ld (hl),$20

.done:
	pop hl

	jp run_move_handler
