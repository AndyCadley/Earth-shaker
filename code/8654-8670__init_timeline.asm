; --- init_timeline -----------------------------------------
; @done
; Draws the full on-screen time bar: fills 4 pixel rows of
; 32 bytes each from SCREEN+$12C0 with $FF, then refreshes the info
; panel attributes via show_info_attr.
init_timeline:
	ld b,$04
	ld de,SCREEN+$12C1
	ld hl,SCREEN+$12C0

.loop:
	push bc
	ld bc,$001F
	push hl
	push de
	ld (hl),$FF
	ldir

	pop de
	pop hl
	pop bc
	inc h
	inc d
	djnz .loop

	call show_info_attr

	ret
