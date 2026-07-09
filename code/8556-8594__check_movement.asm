; --- check_movement ----------------------------------------
; @done
; Per-frame player input/movement driver. Stops any current
; walk, clears the player's map cell, then polls the four
; direction keys (left/right/up/down) in turn. As soon as one
; reports a move (KEY_PRESSED=$FF) it plays the walking sound
; and returns; if none are pressed it returns without sound.
; Out: player moved and walking_sound played when a key is held
check_movement:
	call stop_walking

	ld (hl),$00

	ld a,(player_coords_hi)
	ld hl,PLAYER_COORDS
	or (hl)
	jr z,.check_right

	call is_left_pressed

	ld hl,KEY_PRESSED

	ld a,$FF
	cp (hl)
	jr z,.moved

.check_right:
	call is_right_pressed

	ld hl,KEY_PRESSED

	ld a,$FF
	cp (hl)
	jr z,.moved

	call is_up_pressed

	ld hl,KEY_PRESSED

	ld a,$FF
	cp (hl)
	jr z,.moved

	call is_down_pressed

	ld hl,KEY_PRESSED

	ld a,$FF
	cp (hl)
	jr z,.moved

	ret

.moved:
	call walking_sound

	ret
