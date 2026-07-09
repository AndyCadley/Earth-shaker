; --- teleport_down ------------------------------------------
; @done
; TELEPORT tile entered moving DOWN. Animate entry, blank the
; vacated cell, then scan UNPACKED_LEVEL ($0258 = 600 cells) for
; the paired exit teleport ($0D). If found, place the player
; there and animate the exit; if none exists, abort.
; In:  hl -> teleport cell
teleport_down:
	call animate_teleport_in

	NOP_9

	call commit_move_up

	ld de,$001E
	add hl,de
	ld (hl),$20 ; blank cell below
	sbc hl,de
	ld bc,$0258 ; 600 = level cell count
	ld hl,UNPACKED_LEVEL

	ld a,OBJECT.TELEPORT
	cpir

	ld a,b
	or c
	ret z

	dec hl
	ld de,UNPACKED_LEVEL
	sbc hl,de
	ld (PLAYER_COORDS),hl

	call calc_view_offset

	ld hl,(view_offset)

	call sprites_to_screen
	call animate_teleport_out

	NOP_9

	call show_info_attr

	ret
