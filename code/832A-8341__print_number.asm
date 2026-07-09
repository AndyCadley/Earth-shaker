; --- print_number ------------------------------------------
; @done
; Prints a right-justified decimal string as font sprites.
; For each of D digits: uses the digit value *8 as an offset
; into the font digit table (FONT_start+$180) and blits it via
; show_spritecell, stepping the screen column (C) and source
; pointer (HL) left each time.
; In:  HL = least-significant digit, B/C = screen position,
;      D = digit count
; Out: digits drawn to the display file
print_number:
	push de
	ld a,(hl)
	rlca
	rlca
	rlca
	ld de,FONT_start + $180 ; font digits
	add a,e
	ld e,a
	push bc
	push hl

	call show_spritecell

	pop hl
	pop bc
	pop de
	dec c
	dec hl
	dec d
	jr nz,print_number

	ret
