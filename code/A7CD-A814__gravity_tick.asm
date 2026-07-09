; --- gravity_tick -------------------------------------------
; @done
; Per-frame gravity/physics tick (called from remove_waves).
; While the timer antigrav_timer is zero just restart the screen
; (do_gravity_frame). Otherwise count it down, show the ARROW_DOWN indicator
; as it expires, tick the two-digit counter at antigrav_disp, redraw
; it, run one update_rising_objects pass, and beep at a pitch
; scaled by the remaining time.
gravity_tick:
	ld a,(antigrav_timer)
	or a
	jr nz,.active

	call do_gravity_frame

	ret

.active:
	dec a

	ld (antigrav_timer),a
	or a
	jr nz,.after_arrow

	ld de,ARROW_DOWN
	ld bc,$170F
	call show_spritecell

.after_arrow:
	ld hl,antigrav_disp
	ld b,$02
.dec_loop:
	ld a,(hl)
	dec a
	ld (hl),a

	cp $FF
	jr nz,.print

	ld (hl),$09
	dec hl
	djnz .dec_loop

.print:
	ld hl,antigrav_disp
	ld bc,$1712
	ld d,$02
	call print_number

	call update_rising_objects

	ld a,(antigrav_timer)
	rlca

	ld de,$000A
	ld l,a
	ld h,$00
	call BEEPER
	di

	ret
