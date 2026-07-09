; --- draw_map_colors ---------------------------------------
; @done
; Paints the level's attribute (colour) cells. Walks the same
; 20-row x 30-column grid backwards from HL=UNPACKED_LEVEL+$257, using each
; tile byte as an index into the colour table at MAP_TILE_COLORS and
; calling color_map_cell to write the attributes.
; In:  map data via HL, colour table at MAP_TILE_COLORS
; Out: attribute file $5800 filled for the level
draw_map_colors:
	ld hl,UNPACKED_LEVEL+$257
	ld b,$14

.row_loop:
	ld c,$1E

.col_loop:
	ld de,MAP_TILE_COLORS
	ld a,(hl)
	push hl
	add a,e
	ld e,a

	call color_map_cell

	NOP_2
	pop hl
	dec hl
	dec c
	jr nz,.col_loop

	djnz .row_loop

	ret
