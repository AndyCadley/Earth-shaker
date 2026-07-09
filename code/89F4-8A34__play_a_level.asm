; --- play_a_level -----------------------------------------
; @done
; Outer level-play loop. Initialises the level, then repeats
; do_one_level: on death costs a life and retries (returning
; when lives hit zero); on reaching the exit advances LEVEL_NO
; and CURRENT_LEVEL, wrapping after level 32 with a
; congratulations screen back to level 1.
; In:  LIVES, EXIT_STATUS, LEVEL_NO, CURRENT_LEVEL game vars
; Out: returns (Z set) when the player runs out of lives
play_a_level:
	call level_init
loop_level_play:
	call fade_attributes

	xor a
	ld (IS_PLAYER_KILLED),a
	ld (PLAYER_ALIVE),a
	ld (EXIT_STATUS),a

	call do_one_level

	ld a,(EXIT_STATUS)
	or a
	jr nz,level_done

	ld a,(LIVES)
	dec a
	ld (LIVES),a
	or a
	ret z

	jr loop_level_play

level_done:
	ld b,$02
	ld hl,LEVEL_NO
	call increase_digit

	ld a,(CURRENT_LEVEL)
	inc a
	ld (CURRENT_LEVEL),a

	cp 33 ; 32 levels in game
	jr nz,next_level

	call show_congratulations

	ld a,$01
	ld (CURRENT_LEVEL),a
next_level:
	jr loop_level_play
