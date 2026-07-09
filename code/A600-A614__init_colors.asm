; --- init_colors -------------------------------------------
; @done
; Loads the current level, then sets up the colour attributes for
; the boulder sprite set: starting at BROKBOULDER1_COLORED it calls
; set_spr_colors 7 times, advancing the source pointer by $21 each
; iteration to colour successive boulder sprites.
; Out: level loaded; boulder sprite colours initialised
init_colors:
	call load_level

	ld a,(BOULDER_COLORED)
	ld hl,BROKBOULDER1_COLORED
	ld de,$0021
	ld b,7

loop_init_colors:
	call set_spr_colors

	add hl,de
	djnz loop_init_colors

	ret
