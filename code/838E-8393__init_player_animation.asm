; --- init_player_animation ---------------------------------
; @done
; Reset the player's animation frame to the default facing
; sprite ($04).
; Out: PLAYER_SPRITE = $04
init_player_animation:
	ld hl,PLAYER_SPRITE
	ld (hl),$04

	ret
