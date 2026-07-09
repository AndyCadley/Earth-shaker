; --- draw_map_cell ------------------------------------------
; @done
; Draw one map cell (used by draw_map_picture): tile codes below
; $80 are sprites, drawn via show_spritecell.
; In:  a = tile code, hl = screen position
; Note: the tail past the ret is unreachable (no caller jumps to
;       it) — kept verbatim for byte-exactness.
draw_map_cell:
	cp $80
	call c,show_spritecell
	ret

	cp $90
	ret nc
	call find_attr_hl
	ld a,(de)
	ld (hl),a
	ret
