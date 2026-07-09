; --- set_spr_colors ---------------------------------------
; @done
; Writes one object's 4-cell colour pattern at (HL) from a
; single base colour A: cells 0 and 3 get A with the bright
; bit set ($40), cells 1 and 2 get A with bright cleared.
; In:  A = base colour, HL = dest (4 attribute bytes)
; Out: 4 bytes written; HL advanced by 3
set_spr_colors:
	or COLOR.BRIGHT ; set brightness
	ld (hl),a
	and $3F ; reset brightness
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	or COLOR.BRIGHT ; set brightness
	inc hl
	ld (hl),a

	ret
