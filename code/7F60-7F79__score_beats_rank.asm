; --- score_beats_rank ---------------------------------------
; @done
; Does the just-finished score (final_score, 6 bytes) rank at or
; above hi-score slot b? Slots are 15 bytes each (score + name),
; based so slot 1 = $FD14 (HISCORES-$0F + 1*15). Compares MSB-first:
; carry = new score is lower (does NOT beat the slot); no-carry
; = it beats/ties.
; In:  b = slot index (1-5)
; Out: cf set if new score < slot entry
score_beats_rank:
	ld hl,HISCORES-$0F
	ld de,$000F
.addr:
	add hl,de
	djnz .addr

	ld de,final_score
	ld c,$06
.cmp:
	ld a,(de)
	cp (hl)
	ret c

	jr z,.eq

	ret
.eq:
	inc hl
	inc de
	dec c
	jr nz,.cmp

	ret
