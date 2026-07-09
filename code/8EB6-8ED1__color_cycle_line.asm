; --- color_cycle_line ---------------------------------------
; @done
; Colour-cycle the 26 cells of line 1: write a stepping attribute
; to each column via colorize_string, starting at $43 and
; wrapping $47 -> $41.
color_cycle_line:
	ld bc,$0406
	ld e,$43

.next:
	ld a,e
	ld d,1

	push bc
	call colorize_string
	pop bc

	inc e
	ld a,e

	cp $48
	jr nz,.no_wrap

	ld e,$41

.no_wrap:
	inc c
	ld a,c
	cp $1A
	jr nz,.next

	ret
