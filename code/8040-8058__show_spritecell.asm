; --- show_spritecell ---------------------------------------
; @done
; Draws one 8x8 character cell to the display file. Builds the
; screen address from B/C, then copies 8 bytes (one per pixel
; line, inc h steps down within the cell) from the source.
; In:  B = pixel-line/cell row selector, C = column byte,
;      DE = source sprite data (8 bytes)
; Out: cell drawn at $4000+ display file; DE advanced past data
; Note: BC preserved (push/pop); HL used as screen pointer.
show_spritecell:
	ld a,b
	and $F8
	add a,high SCREEN
	ld h,a
	ld a,b
	and $07
	rrca
	rrca
	rrca
	add a,c
	ld l,a
	push bc
	ld b,8

loop_copy_cell:
	ld a,(de)
	ld (hl),a
	inc h
	inc de
	djnz loop_copy_cell

	pop bc

	ret
