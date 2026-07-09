; --- choose_music -----------------------------------------
; @done
; Picks the in-game tune for the current level - one of 8
; songs, switching every 4 levels - by indexing a pointer
; table at $EE24 and starting it on the music player.
; In:  CURRENT_LEVEL
; Out: selected tune started via muz_player
choose_music:
  ; choose new track every 4 levels from 8 songs
	ld a,(CURRENT_LEVEL)
	dec a
	and $FC
	rrca
	add a,$24
	ld e,a
	ld d,$EE ; addresses $EE24 - $EE32
	ld a,(de)
	ld l,a
	inc de
	ld a,(de)
	ld h,a
	call muz_player

	ret
