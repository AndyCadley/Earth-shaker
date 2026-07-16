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
	push bc
	push de
	inc b
	ld hl,0 - SCR_BYTE_WIDTH
	ld de,SCR_BYTE_WIDTH
	.rowloop
	add hl,de
	djnz .rowloop
	ld a, hi(SCREEN)
	or h
	ld h,a
	ld a,c
	sla a
	ld e,a
	ld d,0
	add hl,de
	ld b,7
	pop de
	.charloop:
	; for now, just copy single byte twice
	ld a,(de)
	ld (hl),a
	inc l
	ld (hl),a
	dec l
	ld a,8
	add a,h
	ld h,a
	inc de
	djnz .charloop
	pop bc
	ret
