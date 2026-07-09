; --- play_main_note ---------------------------------------
; @done
; Plays the title-screen tune by pointing HL at MUSIC_MAIN
; and running muz_player.
; Out: hl advanced past the stream by muz_player
play_main_note:
	ld hl,MUSIC_MAIN
	call muz_player

	ret
