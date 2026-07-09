; --- player_to_map ----------------------------------------
; @done
; Stamp the player onto the level map: write PLAYER_SPRITE into
; the UNPACKED_LEVEL cell at the player's current position.
; In:  PLAYER_COORDS = cell offset, PLAYER_SPRITE = tile code
; Out: UNPACKED_LEVEL[PLAYER_COORDS] = PLAYER_SPRITE
player_to_map:
	ld hl,(PLAYER_COORDS)
	ld de,UNPACKED_LEVEL
	add hl,de

	ld a,(PLAYER_SPRITE)
	ld (hl),a

	ret
