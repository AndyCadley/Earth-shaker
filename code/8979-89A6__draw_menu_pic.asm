; --- draw_menu_pic ----------------------------------------
; @done
; Copies the menu picture to the display file column-block by
; column-block. For each of 64 blocks it pauses, resolves the
; screen row address, then LDIRs 32 bytes per pixel row down
; the third of the screen until the row address reaches $48xx.
; Out: menu bitmap drawn to the screen
draw_menu_pic:
/*
	ld c,0

.block_loop:
	push bc

	call pause_and_row_to_screen

	push hl
	pop de
	ld a,d
	add a,$73
	ld d,a

.row_loop:
	push bc
	push de
	push hl

	push hl ; same as  ex de, hl
	pop bc
	push de
	pop hl
	push bc
	pop de ; optimize these push's/pop's

	ld bc,$20
	ldir

	pop hl
	pop de
	pop bc
	inc c

	call row_to_screen

	ld a,$48
	cp h
	jr nz,.row_loop

	pop bc
	inc c
	ld a,$40
	cp c
	jr nz,.block_loop
*/
	ret
