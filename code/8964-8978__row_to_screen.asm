; --- row_to_screen -------------------------------------------
; @done
; Compute the ZX screen bitmap address for a pixel row, column 0.
; Standard interleaved-screen formula: builds
;   h = 010 y7 y6 y2 y1 y0 , l = y5 y4 y3 0 0 0 0 0
; In:  c = pixel row (0-191)
; Out: hl = screen address of that row at column 0
row_to_screen:
	ld a,c
	and $38
	rlca
	rlca
	ld l,a ; l = y5 y4 y3 shifted into bits 7-5

	ld a,c
	and $C0
	rrca
	rrca
	rrca
	or high SCREEN ; screen base ($40xx)
	ld h,a

	ld a,c
	and $07 ; y2 y1 y0 -> low 3 bits of h
	or h
	ld h,a

	ret
