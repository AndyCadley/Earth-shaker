; --- color_map_cell -----------------------------------------
; @done
; Set the attribute of one map cell (used by draw_map_colors):
; tile codes below $90 take the colour byte at (de); $90 and up
; are cleared to black.
; In:  a = tile code, hl = cell position, de -> colour byte
color_map_cell:
	cp $90
	jr nc,.clear
	call find_attr_hl
	ld a,(de)
	ld (hl),a
	ret

.clear:
	call find_attr_hl
	xor a
	ld (hl),a
	ret
