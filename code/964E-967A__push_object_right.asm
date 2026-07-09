; --- push_object_right --------------------------------------
; @done
; Push-scheme (2nd control set) interaction moving RIGHT. As
; push_object_left but shoves a BUBBLE right (hit_bubble_right).
; In:  a = object code, hl -> target cell
push_object_right:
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

	jp hit_bubble_right

.clear_src:
	ld hl,(bubble_src)
	ld (hl),OBJECT.NONE

	ret
