; --- scroll_scroller_left -----------------------------------
; @done
; Scroll the scroller band left by one pixel: 8 pixel rows, each
; 32 bytes wide, rotated left through carry (the carry from each
; byte feeds the next-lower address, moving pixels leftward).
; Fixed band anchored at SCREEN+$10FF (bottom-right byte).
scroll_scroller_left:
	ld hl,SCREEN+($18 * SCR_BYTE_WIDTH) -1; last cell of the band
	ld b,8 ; 8 pixel rows

.row:
	push bc
	push hl
	di
	; need ROM out of the way and thus interrupts disabled for now
	RMR ROM_DISABLE, ROM_DISABLE, 2
	ld b,SCR_BYTE_WIDTH
	xor a
.byte:
	rl (hl)
	dec hl
	djnz .byte

	dec hl
	RMR ROM_ENABLE, ROM_DISABLE, 2
	pop hl
	ld bc,$0800 ; next pixel row down
	add hl,bc
	pop bc
	djnz .row

	ret
