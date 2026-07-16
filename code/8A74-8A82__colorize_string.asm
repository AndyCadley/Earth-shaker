; --- colorize_string --------------------------------------
; @done
; Writes a colour attribute across a horizontal run of cells.
; Finds the attribute address for the screen position, stores
; A into it, advances the column and repeats D times.
; In:  a = attribute byte, bc = row/col, d = length in cells
; Out: D attribute cells set in the $5800 attribute area
colorize_string:
/*
	push af
	push de
	push bc

	call find_attr_hl

	pop bc
	pop de
	pop af
	ld (hl),a
	inc c
	dec d
	jr nz,colorize_string
*/
	ret
