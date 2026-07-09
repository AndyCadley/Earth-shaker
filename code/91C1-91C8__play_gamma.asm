; --- play_gamma -------------------------------------------
; @done
; Plays the rising scale ("gamma") tune through muz_player
; using the MUSIC_GAMMA data.
; Note: leaves interrupts disabled (di) on return
play_gamma:
	ld hl,MUSIC_GAMMA
	call muz_player

	di

	ret
