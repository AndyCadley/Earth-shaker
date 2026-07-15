; --- play_falling_beep ------------------------------------
; @done
; Beeper sound effect: sweeps a falling/descending tone by
; toggling the speaker bit ($18) on OUT ($FE) with a pitch
; derived from a table walk (HL). Interrupts are disabled
; during playback and re-enabled on exit.
; Out: sound played via port $FE (border/speaker)
; Note: contains an SMC-tuned duration byte (ld d,$02)
play_falling_beep:
	di
	ld hl,$0140

	xor a
/*
	out (BORDER),a
*/
.loop:
	ld bc,$1001
pitch_smc:
	ld d,$02 ; !!! SMC
.sample:
	ld a,(hl)
	and $3F
	cp d
	jr c,.dur_ok

	or $07
.dur_ok:
	sub d
	ld e,a

.hi_wait:
	dec e
	jr nz,.hi_count

	ld a,$18
/*
	out (BORDER),a
*/
	jr .lo_start

.hi_count:
	djnz .hi_wait
	dec c
	jr nz,.hi_wait
	jr .next

.lo_start:
	ld e,d
.lo_wait:
	dec e
	jr nz,.lo_count

	xor a
/*
	out (BORDER),a
*/
	jr .sample

.lo_count:
	djnz .lo_wait

	dec c
	jr nz,.lo_wait

.next:
	dec l
	jr nz,play_falling_beep.loop

	dec h
	jr nz,play_falling_beep.loop

	ei

	ret
