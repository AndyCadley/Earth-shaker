; --- print_game_over --------------------------------------
; @done
; Prints the game-over screen text ("GAME OVER", "YOU SCORED"
; with SCORE, "AND REACHED LEVEL" with LEVEL_NO) and then sets
; the colour attributes of those three lines.
; In:  SCORE, LEVEL_NO game vars
; Out: game-over text drawn and coloured
print_game_over:
	ld hl,aGameOver
	ld bc,$080C
	ld d,$09
	call print_string

	ld hl,aYouScored
	ld bc,$0A08
	ld d,$0A
	call print_string

	ld bc,$0A18
	ld d,$06
	ld hl,SCORE
	call print_number

	ld hl,aAndReachedLeve
	ld bc,$0C07
	ld d,$11
	call print_string

	ld bc,$0C1A
	ld d,$02
	ld hl,LEVEL_NO
	call print_number

	ld bc,$080C
	ld d,$09
	ld a,$44
	call colorize_string

	ld bc,$0A08
	ld d,$0A
	ld a,$45
	call colorize_string

	ld bc,$0C07
	ld d,$11
	ld a,$45
	call colorize_string

	ret
