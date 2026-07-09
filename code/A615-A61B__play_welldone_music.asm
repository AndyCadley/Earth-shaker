; --- play_welldone_music -----------------------------------
; @done
; Plays the "well done" end-of-game tune by pointing HL at the
; MUSIC_WELLDONE data and calling the music player.
; Out: tune played via muz_player
play_welldone_music:
	ld hl,MUSIC_WELLDONE
	call muz_player

	ret
