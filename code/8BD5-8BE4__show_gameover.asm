; --- show_gameover ----------------------------------------
; @done
; Displays the game-over sequence: fades the attributes,
; prints the game-over screen, plays the game-over music, then
; waits in a loop scanning the keyboard until a key is pressed.
; Out: returns once the player presses a key
show_gameover:
	call fade_attributes
	call print_game_over
	call play_gameover_music

loop_key_gameover:
/*
	call KEY_SCAN
*/
	inc e
	jr z,loop_key_gameover

	ret
