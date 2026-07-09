; --- push_object_left ---------------------------------------
; @done
; Push-scheme (2nd control set) interaction moving LEFT. Reject
; impassable tiles (FIRE/TELEPORT/MONITOR/WAVE); collect any item
; via collect_object; if the tile is a BUBBLE, shove it left
; (hit_bubble_left) and register a continuation that blanks the
; source cell (bubble_src). Otherwise just blank the cell.
; In:  a = object code, hl -> target cell
push_object_left:
	cp OBJECT.FIRE
	ret z

	cp OBJECT.TELEPORT
	ret z

	cp OBJECT.MONITOR
	ret z

	cp OBJECT.WAVE
	ret z

	push hl
	call collect_object
	pop hl

	ld a,(hl)
	cp OBJECT.BUBBLE
	jr z,.bubble

	ld (hl),OBJECT.NONE

	ret

.bubble:
	push hl
	ld hl,.clear_src
	ld (move_handler),hl
	pop hl
	ld (bubble_src),hl

	jp hit_bubble_left

.clear_src:
	ld hl,(bubble_src)
	ld (hl),OBJECT.NONE

	ret
