; --- show_level_map ---------------------------------------
; @done
; Displays the whole-level overview screen: draws the border,
; the map picture and its colours, then plays the map jingle.
; Out: level map screen drawn and music started
show_level_map:
	call draw_border
	call draw_map_picture
	call draw_map_colors
	call play_map_music

	ret

MAP_IS_SHOWN:
	DB $00


; --- reset_map_flag ---------------------------------------
; @done
; Clears the map-shown and player-killed state flags, e.g. at
; the start of a level.
; Out: MAP_IS_SHOWN=0, IS_PLAYER_KILLED=0
reset_map_flag:
	xor a
	ld (MAP_IS_SHOWN),a
	ld (IS_PLAYER_KILLED),a

	ret
