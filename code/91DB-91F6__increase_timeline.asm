; --- increase_timeline ------------------------------------
; @done
; Grows the on-screen timeline/progress bar by one pixel.
; Across the 4 pixel rows of the bar at screen SCREEN+$12C0 (32
; bytes wide each) it rotates the row right with a set carry
; (scf + rr (hl)), feeding a lit bit in from the left edge.
; Out: bar extended one pixel on the display
; Note: nops are timing padding
increase_timeline:
	ld hl,SCREEN+$12C0 ; timeline screen address
	ld b,$04 ; timeline thickness

loop_increase_line:
	push bc
	push hl
	ld b,$20
	NOP_3
	scf

loop_byte_grow:
	rr (hl)
	inc hl
	djnz loop_byte_grow

	nop
	pop hl
	ld bc,$0100 ; next line (inc HL)
	add hl,bc
	pop bc
	djnz loop_increase_line

	ret
