; --- is_2down_pressed --------------------------------------
; @done
; Handles pressing the "down" key (A by default). Bails if the
; key is up or the player is on the bottom row. Reads the level
; cell below the player: earth ($06) is dug out (set to $20)
; with a dig sound; a heavier object (>=$06) is pushed down.
; In:  PLAYER_COORDS
is_2down_pressed:
/*
	ld a,KEYS_GFDSA
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $01 ; key A
	ret nz
*/
	ld hl,(PLAYER_COORDS)
	ld de,$023A
	sbc hl,de
	ret nc

	ld de,UNPACKED_LEVEL+$1E
	ld hl,(PLAYER_COORDS)
	add hl,de

	ld a,(hl)
	cp OBJECT.EARTH
	jr nz,.not_earth

	ld (hl),OBJECT.NONE
	call play_dig_sound

	ret
.not_earth:
	cp OBJECT.EARTH
	ret c

	push hl
	call push_object_down
	pop hl

	NOP_2

	ret
