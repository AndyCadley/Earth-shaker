; --- decrease_timeline -------------------------------------
; @done
; Shrinks the on-screen time bar by one unit: rotates the bar
; bits left (RL) across 8 pixel lines starting from the end
; address SCREEN+$10DF, shifting a zero in and dropping one column.
decrease_timeline:
	ld hl,SCREEN+$10DF ; timeline end address
	ld b,$08 ; 8 lines

loop_decr_line:
	push bc
	push hl

	ld b,$1F ; 31 bytes
	rl (hl) ; optimize start
	ld a,(hl) ; change to 32 bytes
	dec hl ; optimize end

loop_decr_byte:
	rl (hl)
	dec hl
	djnz loop_decr_byte

	dec hl ; ? optimize by removing
	pop hl

	ld bc,$0100
	add hl,bc

	pop bc
	djnz loop_decr_line

	ret
