; --- write_two_cells ----------------------------------------
; @done
; Unreferenced (no caller found). Store a into the two cells at
; hl+$1F and hl+$20 (one row down, two adjacent columns).
; In:  a = value, hl = base cell
write_two_cells:
	ld de,$001F
	add hl,de
	ld (hl),a
	inc hl
	ld (hl),a

	ret
