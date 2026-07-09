; --- level_to_screen --------------------------------------
; @done
; Steps the object animations then renders the visible level
; to the screen. Falls through into sprites_to_screen.
; In:  HL = offset into UNPACKED_LEVEL of the top-left cell
; Out: visible 32x22 sprite grid drawn to screen
level_to_screen:
	call animate_objects

; --- sprites_to_screen ------------------------------------
; @done
; Renders the unpacked level map to the screen: walks a
; 16-row x 32-column window of UNPACKED_LEVEL (30 map cells
; per row, so +14 to skip to the next map row) and draws each
; cell's coloured sprite at its screen cell position.
; In:  HL = offset into UNPACKED_LEVEL of the top-left cell
; Out: visible sprite grid drawn via colored_sprite
sprites_to_screen:
	ld de,UNPACKED_LEVEL
	add hl,de

	ld bc,$0000
loop_next_sprite:
	ld a,(hl)

	push de
	push af
	push bc
	push hl

	call colored_sprite

	pop hl
	pop bc
	pop af
	pop de

	NOP_5

	inc hl
	inc c
	inc c

	ld a,c
	cp $20 ; 32 cols
	jr nz,loop_next_sprite

	ld c,$00
	inc b
	inc b

	ld de,$000E ; 30 map cells = 60 screen cells,  (60-32)=14
	add hl,de ; start of next row in map

	ld a,b
	cp $16 ; 22 rows
	jr nz,loop_next_sprite

	ret
