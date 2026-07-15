; --- is_2up_pressed ----------------------------------------
; @done
; Handles pressing the "up" key (Q by default). Bails if the
; key is up or the player is on the top row. Reads the level
; cell above the player: earth ($06) is dug out (set to $20)
; with a dig sound; a heavier object (>=$06) is pushed up.
; In:  PLAYER_COORDS, UNPACKED_LEVEL
is_2up_pressed:
/*
	ld a,KEYS_TREWQ
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $01 ; key Q
	ret nz
*/
	ld hl,(PLAYER_COORDS)
	ld de,$001E
	sbc hl,de
	ret c

	ld de,UNPACKED_LEVEL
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
	call push_object_up
	pop hl

	NOP_2

	ret
