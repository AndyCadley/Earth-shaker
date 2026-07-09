; --- score_crystal ----------------------------------------
; @done
; Award the points for one collected crystal: call
; increase_score (adds 1 to the 6-digit SCORE) CRYSTAL_PRICE
; times.
; In:  CRYSTAL_PRICE = points per crystal
; Out: SCORE increased by CRYSTAL_PRICE
score_crystal:
	ld a,(CRYSTAL_PRICE)
	ld b,a

loop_crystal:
	push bc

	call increase_score

	pop bc
	djnz loop_crystal

	ret
