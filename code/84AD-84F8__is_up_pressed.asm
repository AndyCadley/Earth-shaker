; --- is_up_pressed -----------------------------------------
; @done
; Poll the "up" key (Q, keyboard half-row T-R-E-W-Q) and, if
; held, try to move the player one row up (offset $1E). Sets
; KEY_PRESSED. Returns early at the top edge. Handles the
; target tile: EXIT ($01, sets EXIT_STATUS when EXIT_FLASH is
; set), BOULDER ($02, blocked), otherwise a walkable/diggable
; tile. On a successful step PLAYER_COORDS moves up and the
; vacated UNPACKED_LEVEL cell is set to $20 (blank).
; In:  PLAYER_COORDS, UNPACKED_LEVEL, EXIT_FLASH
; Out: player moved up; KEY_PRESSED=$FF if key was held
is_up_pressed:
/*
	ld a,KEYS_TREWQ
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $01 ; key Q
	ret nz
*/
	ld hl,KEY_PRESSED
	ld (hl),$FF
	ld hl,(PLAYER_COORDS)
	ld de,$001E
	sbc hl,de
	ret c
	ld de,UNPACKED_LEVEL
	add hl,de
	ld a,OBJECT.EXIT
	cp (hl)
	jr nz,.not_exit
	ld a,(EXIT_FLASH)
	or a
	ret z
	ld a,$FF
	ld (EXIT_STATUS),a
	ret
.not_exit:
	ld a,OBJECT.BOULDER
	cp (hl)
	ret z
	call check_walk_tile
	nop
	ld a,OBJECT.EARTH
	cp (hl)
	jp c,check_up_object

commit_move_up:
	ld hl,(PLAYER_COORDS)
	ld de,$001E
	sbc hl,de
	ld (PLAYER_COORDS),hl
	add hl,de
	ld de,UNPACKED_LEVEL
	add hl,de
	ld (hl),OBJECT.NONE
	ret
