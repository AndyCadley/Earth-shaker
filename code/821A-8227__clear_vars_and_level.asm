; --- clear_vars_and_level ----------------------------------
; @done
; Zero-fills the game variable/level block: writes $00 across
; $028B (651) bytes starting at VARIABLES using an LDIR fill.
; Out: VARIABLES..VARIABLES+$028A cleared to 0
clear_vars_and_level:
	ld hl,VARIABLES
	ld de,VARIABLES+1
	ld bc,$028A
	ld (hl),$00
	ldir

	ret
