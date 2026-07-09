; --- clear_bitmap ------------------------------------------
; @done
; Shifts each pixel byte of a screen block one bit right
; (SRL), progressively dissolving/clearing the bitmap.
; Processes B rows until the high byte of HL reaches D.
; In:  B = number of $100-byte lines, D = high-byte boundary
; Note: starts at SCREEN; call repeatedly to animate the wipe.
clear_bitmap:
	ld hl,SCREEN

loop_clear_bmp:
	ld a,h
	cp d
	jr z,next_bmp_line

	srl (hl)
	inc hl
	jr loop_clear_bmp

next_bmp_line:
	djnz clear_bitmap

	ret
