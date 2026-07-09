; --- clear_screen_part ------------------------------------
; @done
; Blanks the main play-field by drawing the empty coloured
; cell across every column (C=32..0) and rows B=21..9,
; leaving the score/status rows at the top untouched.
; In:  EMPTYSPRITE_COLORED (blank cell graphic)
; Out: play area filled with the blank cell
clear_screen_part:
	ld c,$20 ; 32

loop_scr_part:
	push bc
	ld b,$15 ; 21

loop_vertically:
	push bc
	ld de,EMPTYSPRITE_COLORED
	call show_spritecell

	pop bc
	dec b
	ld a,b
	cp 8
	jr nz,loop_vertically

	pop bc
	dec c
	ld a,c
	cp $FF
	jr nz,loop_scr_part

	ret
