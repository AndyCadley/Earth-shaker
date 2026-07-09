; --- calc_view_offset ---------------------------------------
; @done
; From PLAYER_COORDS compute the player's on-screen draw origin,
; clamped so the player stays inside the visible window: the
; within-row offset (l) to [$08,$16] and the row (c) to [$05,$0E].
; The result (clamped_row*30 - 188) is stored in view_offset, read
; by the sprite drawing. Called after any player move.
calc_view_offset:
	ld bc,$0000
	ld hl,(PLAYER_COORDS)
	ld de,$001E ; 30 = row width

.divide:
	inc c
	sbc hl,de
	jr nc,.divide ; c = row, hl = remainder-30

	dec c
	add hl,de
	ld a,l
	cp $08
	jr nc,.l_lo_ok
	ld l,$08 ; clamp column low

.l_lo_ok:
	cp $16 ; 22
	jr c,.l_hi_ok
	ld l,$16 ; clamp column high

.l_hi_ok:
	ld a,c
	cp $05
	jr nc,.c_lo_ok
	ld c,$05 ; clamp row low

.c_lo_ok:
	cp $0E ; 14
	jr c,.c_hi_ok
	ld c,$0E ; clamp row high

.c_hi_ok:
	ld de,$001E ; 30
	ld b,c
	inc b
	ld h,$00

.mul:
	add hl,de
	djnz .mul

	ld de,$00BC ; 188
	sbc hl,de
	ld (view_offset),hl

	ret
