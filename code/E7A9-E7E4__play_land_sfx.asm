; --- play_land_sfx ------------------------------------------
; @done
; The boulder/object landing sound: a short border-buzz effect
; that reads a pitch envelope from ROM ($010A) and toggles the
; border (OUT $FE) with interrupts off. (Same engine family as
; play_falling_beep, different envelope source.)
play_land_sfx:
	di
	ld hl,$010A
	xor a
/*
	out (BORDER),a
*/
.l0:
	ld bc,$0001
	ld d,$01

.l1:
	ld a,(hl)
	and $3F
	cp d
	jr c,.l2

	or $07

.l2:
	sub d
	ld e,a

.l3:
	dec e
	jr nz,.l4

	ld a,$18
/*
	out (BORDER),a
*/
	jr .l5

.l4:
	djnz .l3

	dec c
	jr nz,.l3
	jr .l8

.l5:
	ld e,d

.l6:
	dec e
	jr nz,.l7

	xor a
/*
	out (BORDER),a
*/
	jr .l1

.l7:
	djnz .l6

	dec c
	jr nz,.l6

.l8:
	dec l
	jr nz,.l0

	dec h
	jr nz,.l0

	ei

	ret
