; --- up_object_dispatch -------------------------------------
; @done
; Object-interaction table for the UP direction (mirror of
; check_move_to). Branch by the object code in (hl); if none
; matched, clear the vacated player cell ($20) and return so the
; move handler can step the player up.
; In:  hl -> target cell
up_object_dispatch:
	ld a,OBJECT.CRYSTAL
	cp (hl)
	jr nz,.not_crystal

	call crystal_collected
	jp commit_move_up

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

	NOP_2

	ld a,OBJECT.BOTTLE
	cp (hl)
	call z,increase_lives ; up-bottle grants a life (cf. drink_bottle)

	ld a,OBJECT.TELEPORT
	cp (hl)
	jp z,teleport_up

	ld a,OBJECT.BUBBLE
	cp (hl)
	jp z,hit_bubble_up

	ld a,OBJECT.FIRE
	cp (hl)
	jp z,kill_player

	ld hl,(PLAYER_COORDS)
	inc hl
	ld de,$001E
	sbc hl,de
	ld (PLAYER_COORDS),hl
	add hl,de
	ld de,UNPACKED_LEVEL
	add hl,de
	ld (hl),$20 ; clear old cell

	ret
