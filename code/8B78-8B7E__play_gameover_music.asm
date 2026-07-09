; --- play_gameover_music ----------------------------------
; @done
; Plays the game-over tune by pointing HL at MUSIC_GAMEOVER
; and running muz_player.
play_gameover_music:
	ld hl,MUSIC_GAMEOVER
	call muz_player

	ret
