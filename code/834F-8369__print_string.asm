; --- print_string -----------------------------------------
; @done
; Render a run of characters as 8x8 font cells to the screen.
; For each character its glyph is found at FONT_start + code*8
; and drawn via show_spritecell, advancing one column (c) per
; character.
; In:  hl -> character codes, bc = screen cell (b row, c col),
;      d  = character count
; Out: d glyphs drawn; c and hl advanced past the string
print_string:
	push de
	push hl
	push bc
	ld b,(hl)
	ld de,8
	ld hl,FONT_start

scan_font:
	add hl,de
	djnz scan_font

	push hl
	pop de
	pop bc

	call show_spritecell

	pop hl
	pop de
	inc c
	inc hl
	dec d
	jr nz,print_string

	ret
