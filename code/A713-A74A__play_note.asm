; --- play_note ---------------------------------------------
; @done
; Software tone generator: with interrupts off, runs $40 pitch
; cycles (HL=$0140) reading duration bytes and toggling the speaker
; via OUT ($FE) to sound one note. The two inner rotate loop counts
; ($05 at .smc_hi, $01 at .smc_lo) are self-modified by the caller to
; select the timbre/pitch.
; Out: note played on the beeper; interrupts re-enabled on exit
; Note: self-modifying code targets (.smc_hi+1, .smc_lo+1)
play_note:
	di
	ld hl,$0140

.pitch_loop:
	ld c,(hl)
	ld e,c
	ld d,$80

.hi_phase:
	dec e
	jr nz,.hi_next

	ld a,c

.smc_hi:
	ld b,$05 ; !!! SMC

.rotate_hi:
	rrca
	and $7F
	djnz .rotate_hi

	ld e,a
	ld a,$18
/*
	out (BORDER),a
*/
	jr .lo_phase

.hi_next:
	dec d
	jr nz,.hi_phase
	jr .pitch_next

.lo_phase:
	dec e
	jr nz,.lo_next

	ld a,c

.smc_lo:
	ld b,$01 ; !!! SMC

.rotate_lo:
	rrca
	and $7F
	djnz .rotate_lo

	ld e,a
	xor a
/*
	out (BORDER),a
*/
	jr .hi_phase

.lo_next:
	dec d
	jr nz,.lo_phase

.pitch_next:
	dec l
	jr nz,.pitch_loop

	ei

	ret
