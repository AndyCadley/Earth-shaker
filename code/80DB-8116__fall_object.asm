; --- fall_object --------------------------------------------
; @done
; Gravity for one cell: hl -> cell, de -> the cell below. If below
; is empty the object falls into it (a boulder flags the fall via
; flag_boulder_fall, other objects set object_moved for the SFX);
; then if a player sits one row under the landing spot it is
; crushed (crush_player), and a monitor ($0B) there sets monitor_hit.
; If below is blocked, roll off to a side (roll_object).
; In:  hl -> cell, de -> cell below, b = column
fall_object:
	ld a,(de)
	or a
	jr nz,roll_object

	ld a,(hl)
	ld (hl),OBJECT.NONE
	ld (de),a

	cp OBJECT.BOULDER
	jr nz,.not_boulder

	call flag_boulder_fall

	NOP_2
	jr .check_below

.not_boulder:
	ld a,$FF
	ld (object_moved),a
.check_below:
	push hl

	ld hl,$001E
	add hl,de
	ld a,(hl)
	pop hl

	cp OBJECT.PLAYER1
	jr nz,.chk_p2

	jp crush_player

.pad1:
	DB $00,$00,$00


.chk_p2:
	cp OBJECT.PLAYER2
	jr nz,.chk_monitor

	jp crush_player

; Unused
.pad2:
	DB $00,$00,$00


.chk_monitor:
	cp OBJECT.MONITOR
	ret nz

	ld a,$FF
	ld (monitor_hit),a

	ret
