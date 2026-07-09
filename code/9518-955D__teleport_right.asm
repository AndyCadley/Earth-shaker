; --- teleport_right -----------------------------------------
; @done
; TELEPORT tile entered moving RIGHT. As teleport_down but
; blanks the cell to the right and re-enters via the right
; handler. (Mirror of teleport_left.)
; In:  hl -> teleport cell
teleport_right:
	call animate_teleport_in

	NOP_9

	call commit_move_right

	inc hl
	ld (hl),$20 ; blank cell to the right
	dec hl

	NOP_4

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
