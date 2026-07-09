; --- play_map_music ---------------------------------------
; @done
; Plays the level-map jingle by handing the MUSIC_MAP tune
; data to the music player.
; Out: MUSIC_MAP tune played via muz_player
play_map_music:
	ld hl,MUSIC_MAP
	call muz_player

	ret
