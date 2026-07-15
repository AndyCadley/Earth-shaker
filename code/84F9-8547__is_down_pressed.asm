; --- is_down_pressed ---------------------------------------
; @done
; Poll the "down" key (A, keyboard half-row G-F-D-S-A) and, if
; held, try to move the player one row down (offset $1E). Sets
; KEY_PRESSED. Returns early at the bottom edge. Handles the
; tile below (at PLAYER_COORDS-$023A): OBJECT.EXIT (sets
; EXIT_STATUS when EXIT_FLASH is set), OBJECT.BOULDER (blocked),
; otherwise a walkable/diggable tile. On a successful step
; PLAYER_COORDS moves down and the vacated UNPACKED_LEVEL cell
; is set to $20 (blank).
; In:  PLAYER_COORDS, UNPACKED_LEVEL, EXIT_FLASH
; Out: player moved down; KEY_PRESSED=$FF if key was held
is_down_pressed:
/*
	ld a,KEYS_GFDSA
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $01 ; key A
	ret nz
*/
	ld hl,KEY_PRESSED
	ld (hl),$FF
	ld hl,(PLAYER_COORDS)
	ld de,$023A
	sbc hl,de
	ret nc

	ld de,UNPACKED_LEVEL+$1E
	ld hl,(PLAYER_COORDS)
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
	jp c,check_move_to

commit_move_down:
	ld hl,(PLAYER_COORDS)
	ld de,$001E
	add hl,de
	ld (PLAYER_COORDS),hl
	sbc hl,de

	ld de,UNPACKED_LEVEL
	add hl,de
	ld (hl),OBJECT.NONE

	ret
