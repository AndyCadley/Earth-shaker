; --- update_falling_objects ---------------------------------
; @done
; NORMAL-GRAVITY physics pass (runs while the antigrav timer
; antigrav_timer == 0). Bottom-up scan of the level (19 rows x 30):
; hl walks the upper cell (UNPACKED_LEVEL+$239), de the lower (UNPACKED_LEVEL+$257), so the
; per-cell handler moves objects DOWN. A boulder ($02) landing on
; fire ($0F) becomes an explosion ($15) and arms the fire beep
; (fire_beep_timer = 7). Static tiles are skipped; dynamic ones go to
; fall_or_roll.
; Note: .earth_cmp is an SMC slot written by graphics_init.
; (Mirror of update_rising_objects, the antigravity engine.)
update_falling_objects:
	ld (object_moved),a
	ld hl,UNPACKED_LEVEL+$239
	ld de,UNPACKED_LEVEL+$257
	ld b,$13
.row:
	push bc
	ld b,$1E
.col:
	ld a,OBJECT.BOULDER
	cp (hl)
	jr nz,.check

	ld a,(de)
	cp OBJECT.FIRE
	jr nz,.check

	ld (hl),$15
	ld a,$07 ; crystal
	ld (fire_beep_timer),a

.check:
	ld a,OBJECT.EARTH

.earth_cmp:
	cp (hl) ; !!! SMC
	jr z,.next
	xor a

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

	ld a,$10 ; ???
	cp (hl)
	jr c,.next

	push bc
	call fall_or_roll
	pop bc
.next:
	dec hl
	dec de
	djnz .col

	pop bc
	djnz .row

	ret
