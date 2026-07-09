; --- check_move_to -----------------------------------------
; @done
; Object-interaction dispatcher for a downward move. Records the
; downward move handler (commit_move_down) in move_handler, then
; compares the target tile (HL) against the OBJECT.* codes and
; jumps to the matching handler: crystal, time bonus, wave, anti-
; grav, monitor, bottle, teleport-down, bubble-down or fire. Falls
; through with RET if the tile is none of these.
; In:  HL -> target tile byte the player is moving onto
; Out: dispatches to the object handler; move_handler set
check_move_to:
	push hl
	ld hl,commit_move_down
	ld (move_handler),hl
	pop hl

	ld a,OBJECT.CRYSTAL
	cp (hl)
	jr nz,check_goodies

	call crystal_collected

	jp commit_move_down

check_goodies:
	ld a,OBJECT.TIME
	cp (hl)
	jp z,add_time_units

	ld a,OBJECT.WAVE
	cp (hl)
	jp z,hit_wave

	ld a,OBJECT.ANTIGRAV
	cp (hl)
	jp z,use_antigrav

	ld a,OBJECT.MONITOR
	cp (hl)
	ret z

	ld a,OBJECT.BOTTLE
	cp (hl)
	jp z,drink_bottle

	ld a,OBJECT.TELEPORT
	cp (hl)
	jp z,teleport_down

	ld a,OBJECT.BUBBLE
	cp (hl)
	jp z,hit_bubble_down

	ld a,OBJECT.FIRE
	cp (hl)
	jp z,kill_player

	ret
