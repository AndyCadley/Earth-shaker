; --- activate_antigrav --------------------------------------
; @done
; Player collected the ANTIGRAV object: award the gravity bonus
; (score_from_gravity), start the antigravity timer (99 ticks:
; antigrav_timer=$63, display antigrav_disp/hi = "99"), print the
; countdown at $1712 and show the ARROW_UP indicator. While the
; timer runs, gravity_tick drives update_rising_objects so
; boulders fall upward.
activate_antigrav:
	call score_from_gravity

	ld a,$09
	ld (antigrav_disp_hi),a

	ld a,$09
	ld (antigrav_disp),a

	ld a,$63
	ld (antigrav_timer),a

	ld hl,antigrav_disp
	ld d,$02
	ld bc,$1712
	call print_number

	ld de,ARROW_UP
	ld bc,$170F
	call show_spritecell

	ret
