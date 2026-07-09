; --- teleport_up --------------------------------------------
; @done
; TELEPORT tile entered moving UP. As teleport_down but blanks
; the cell above and re-enters via the up handler.
; In:  hl -> teleport cell
teleport_up:
	call animate_teleport_in

	NOP_9

	call commit_move_up

	ld de,$001E
	sbc hl,de
	ld (hl),$20 ; blank cell above
	add hl,de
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
