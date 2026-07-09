; --- tick_boulder_fire_beep ---------------------------------
; @done
; Called each frame from process_level. Run run_impact_sound (post-move
; handler), then, while the boulder-in-fire counter fire_beep_timer is
; non-zero, count it down and play one descending beep (pitch =
; remaining count << 4) so a boulder landing in fire crackles.
tick_boulder_fire_beep:
	call run_impact_sound

	NOP_5

	ld a,(fire_beep_timer)
	or a
	ret z

	dec a
	ld (fire_beep_timer),a
	rlca
	rlca
	rlca
	rlca
	ld l,a
	ld h,$00
	ld de,$0014
	call BEEPER
	ret
