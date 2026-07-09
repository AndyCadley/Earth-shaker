; --- draw_map_picture --------------------------------------
; @done
; Renders the level tile graphics to the screen. Walks a
; 20-row x 30-column grid backwards from HL=UNPACKED_LEVEL+$257, reading a
; tile byte per cell and calling draw_map_cell to blit it.
; In:  UNPACKED_LEVEL/map data addressed via HL
; Out: tile bitmaps drawn to the display file
draw_map_picture:
	ld hl,UNPACKED_LEVEL+$257
	ld b,$14 ; 20 rows

.row_loop:
	ld c,$1E ; ld e, $16
	ld d,$9A ; sbc a,d
	ld a,(hl)
	rlca
	rlca
	rlca
	ld e,a

	push hl
	push bc
	call draw_map_cell
	pop bc
	pop hl

	dec hl
	dec c
	jr nz,.row_loop+1

	djnz .row_loop

	ret
