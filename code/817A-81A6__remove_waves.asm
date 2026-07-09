; --- remove_waves ------------------------------------------
; @done
; When the monitor_hit flag is set, scans the 20x30 UNPACKED_LEVEL
; grid and clears every WAVE and MONITOR object to space ($20),
; awards the wave bonus, then clears the flag. Always ticks
; gravity before returning.
; In:  monitor_hit flag, UNPACKED_LEVEL grid
; Out: waves/monitors removed; score updated; monitor_hit=0
; Note: calls score_from_waves and gravity_tick.
remove_waves:
	ld a,(monitor_hit)
	or a
	jr z,.tick_gravity

	ld hl,UNPACKED_LEVEL
	ld b,20

.rows:
	push bc

	ld b,30

.cols:
	ld a,(hl)
	cp OBJECT.WAVE
	jr nz,.check_mon

	ld (hl),$20
.check_mon:
	ld a,(hl)
	cp OBJECT.MONITOR
	jr nz,.next

	ld (hl),$20
.next:
	inc hl
	djnz .cols

	pop bc
	djnz .rows

	call score_from_waves

	xor a
	ld (monitor_hit),a

.tick_gravity:
	call gravity_tick

	ret
