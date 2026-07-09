; --- show_lvl_intro ---------------------------------------
; @done
; Sets the attribute colours for the three level-intro
; heading rows (title yellow, LIVES green, SCORE red) then
; calls level_intro to print the text and numbers.
; Out: level-intro screen drawn and coloured
show_lvl_intro:
	ld bc,$060B ; position
	ld d,$08 ; length
	ld a,PAPER.BLACK + COLOR.YELLOW + COLOR.BRIGHT
	call colorize_string

	ld bc,$0A09
	ld d,$0D
	ld a,PAPER.BLACK + COLOR.GREEN + COLOR.BRIGHT
	call colorize_string

	ld bc,$0C09
	ld d,$0D
	ld a,PAPER.BLACK + COLOR.RED + COLOR.BRIGHT
	call colorize_string

	call level_intro

	ret
