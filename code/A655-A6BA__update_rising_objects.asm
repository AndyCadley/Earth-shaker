; --- update_rising_objects ----------------------------------
; @done
; ANTIGRAVITY physics pass (runs while the antigrav timer
; antigrav_timer > 0). Top-down scan of the level (19 rows x 30 cols):
; hl walks the lower cell (UNPACKED_LEVEL+$1E = UNPACKED_LEVEL+30), de the
; upper cell (UNPACKED_LEVEL), so rise_or_roll moves objects UP.
; A boulder ($02) meeting fire ($0F) becomes an explosion ($15)
; and arms the fire beep (fire_beep_timer = 7). Static tiles are
; skipped; anything dynamic is handed to rise_or_roll.
; Note: .earth_cmp is an SMC slot written by graphics_init.
; (Mirror of update_falling_objects, the normal-gravity engine.)
update_rising_objects:
	xor a
	call clear_fall_flags
	ld (object_moved),a

	ld hl,UNPACKED_LEVEL+$1E
	ld de,UNPACKED_LEVEL

	ld b,$13 ; 19
.row:
	push bc

	ld b,$1E ; 30
.col:
	ld a,OBJECT.BOULDER
	cp (hl)
	jr nz,.check

	ld a,(de)
	cp OBJECT.FIRE
	jr nz,.check

	ld (hl),$15
	ld a,$07
	ld (fire_beep_timer),a
.check:
	ld a,OBJECT.EARTH

.earth_cmp:
	cp (hl) ; !!! SMC
	jr z,.next

	xor a ; empty?
	cp (hl)
	jr z,.next

	ld a,OBJECT.BRICK
	cp (hl)
	jr z,.next

	ld a,OBJECT.WAVE
	cp (hl)
	jr z,.next

	ld a,OBJECT.BUBBLE
	cp (hl)
	jr z,.next

	ld a,OBJECT.TELEPORT
	cp (hl)
	jr z,.next

	ld a,OBJECT.EXIT
	cp (hl)
	jr z,.next

	ld a,OBJECT.MONITOR
	cp (hl)
	jr z,.next

	ld a,OBJECT.PLAYER1
	cp (hl)
	jr z,.next

	ld a,OBJECT.PLAYER2
	cp (hl)
	jr z,.next

	ld a,$10
	cp (hl)
	jr c,.next

	push bc
	call rise_or_roll
	pop bc

.next:
	inc hl
	inc de
	djnz .col

	pop bc
	djnz .row

	ret
