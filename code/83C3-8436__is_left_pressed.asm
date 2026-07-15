; --- is_left_pressed ---------------------------------------
; @done
; Poll the "left" key (O, keyboard half-row Y-U-I-O-P) and, if
; held, try to move the player one cell left. Sets the
; left-facing sprite ($04) and KEY_PRESSED. Returns early at
; the level edge. Handles the target tile: EXIT ($01, sets
; EXIT_STATUS when EXIT_FLASH is set), BOULDER ($02, pushed via
; try_push_boulder), otherwise a walkable/diggable tile. On a
; successful step PLAYER_COORDS moves left and the vacated
; UNPACKED_LEVEL cell is cleared to $00.
; In:  PLAYER_COORDS, UNPACKED_LEVEL, EXIT_FLASH
; Out: player moved left; KEY_PRESSED=$FF if key was held
; Note: OUT ($FF)/AND opcodes are self-modified (SMC)
is_left_pressed:
/*
	ld a,KEYS_YUIOP
	out ($FF),a ; !!! SMC

	in a,(PORT_KEY)
.key_mask:
	and $02 ; !!! SMC  key O
	ret nz
*/
	ld hl,PLAYER_SPRITE
	ld (hl),$04

	ld hl,KEY_PRESSED
	ld (hl),$FF

	ld hl,(PLAYER_COORDS)
	ld b,$14
	ld de,$001E
.edge_loop:
	sbc hl,de
	ret z
	djnz .edge_loop

	ld hl,(PLAYER_COORDS)
	dec hl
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
	jr nz,.not_boulder
	ld hl,(PLAYER_COORDS)
	dec hl
	ld b,$14
	ld de,$001E
.push_edge_loop:
	sbc hl,de
	ret z
	djnz .push_edge_loop
	ld hl,(PLAYER_COORDS)
	dec hl
	dec hl

	ld de,UNPACKED_LEVEL
	add hl,de
	xor a
	call try_push_boulder
	nop
	jr commit_move_left
.not_boulder:
	call check_walk_tile
	nop
	ld a,OBJECT.EARTH
	cp (hl)
	jp c,check_left_object

commit_move_left:
	ld hl,(PLAYER_COORDS)
	dec hl
	ld (PLAYER_COORDS),hl
	inc hl
	ld de,UNPACKED_LEVEL
	add hl,de
	ld (hl),OBJECT.EMPTY
	ret
