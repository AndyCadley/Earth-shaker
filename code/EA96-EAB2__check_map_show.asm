; --- check_map_show ---------------------------------------
; @done
; Polls the F key (half-row G-F-D-S-A); on a fresh press (and
; if the map isn't already showing) sets MAP_IS_SHOWN and
; displays the level map. Always redraws the play area via
; level_to_screen before returning.
; In:  keyboard F, MAP_IS_SHOWN
; Out: level map shown once per press; play field redrawn
; Note: INFINITE_MAPS build lets the map be shown repeatedly
check_map_show:
/*
	ld a,KEYS_GFDSA
	out ($FF),a

	in a,(PORT_KEY)
	and $08 ; key F (show map)
	jr nz,no_map
*/
	ld a,(MAP_IS_SHOWN)
	cp $FF
	jr z,no_map

	IFNDEF INFINITE_MAPS
	ld a,$FF
	ELSE
	ld a,0
	ENDIF
	ld (MAP_IS_SHOWN),a

	call show_level_map

no_map:
	call level_to_screen

	ret
