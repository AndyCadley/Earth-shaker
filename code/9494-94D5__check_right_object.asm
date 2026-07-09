; --- check_right_object ------------------------------------
; @done
; Object-interaction dispatcher for a rightward move. Records the
; rightward move handler (commit_move_right) in move_handler, then
; compares the target tile (HL) against the OBJECT.* codes and jumps
; to the matching handler: crystal, time bonus, wave, antigrav,
; monitor, bottle, teleport-right, bubble-right or fire. Falls
; through with RET if the tile is none of these.
; In:  HL -> target tile byte to the player's right
; Out: dispatches to the object handler; move_handler set
check_right_object:
	push hl
	ld hl,commit_move_right
	ld (move_handler),hl
	pop hl

	ld a,OBJECT.CRYSTAL
	cp (hl)
	jr nz,.not_crystal

	call crystal_collected
	jp commit_move_right

.not_crystal:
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
	jp z,teleport_right

	ld a,OBJECT.BUBBLE
	cp (hl)
	jp z,hit_bubble_right

	ld a,OBJECT.FIRE
	cp (hl)
	jp z,kill_player

	ret
