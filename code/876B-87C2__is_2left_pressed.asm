; --- is_2left_pressed --------------------------------------
; @done
; Handles pressing the "left" key (O by default). Bails if the
; key is up or the player is against the left screen edge.
; Reads the level cell left of the player: earth ($06) is dug
; out (set to $20) with a dig sound; a heavier object (>$06)
; is pushed left; a boulder ($02) on empty ground is shifted.
; In:  PLAYER_COORDS
; Note: key mask is self-modifying (redefinable controls).
is_2left_pressed:
/*
	ld a,KEYS_YUIOP ; !!! SMC
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $02 ; !!! SMC   key O
	ret nz
*/
	ld hl,(PLAYER_COORDS)
	ld b,$15
	ld de,$001E
.edge_loop:
	sbc hl,de
	ret z
	djnz .edge_loop

	ld hl,(PLAYER_COORDS)
	ld de,COLOR_EARTH
	add hl,de

	ld a,(hl)
	cp OBJECT.EARTH
	jr nz,.not_earth

	ld (hl),OBJECT.NONE
	call play_dig_sound

	ret
.not_earth:
	cp OBJECT.EARTH
	jr c,.push_boulder

	push hl
	call push_object_left
	pop hl

	ret

; Unused
.unused:
	DB $00,$00


.push_boulder:
	cp OBJECT.BOULDER
	ret nz

	ld hl,(PLAYER_COORDS)
	dec hl
	ld b,$15
	ld de,$001E
.boulder_edge:
	sbc hl,de
	ret z
	djnz .boulder_edge

	ld hl,(PLAYER_COORDS)
	ld de,COLOR_BRICKS
	add hl,de

	xor a
	cp (hl)
	ret nz

	ld (hl),OBJECT.BOULDER
	inc hl

	ld (hl),OBJECT.NONE
	call sfx_rumble

	ret
