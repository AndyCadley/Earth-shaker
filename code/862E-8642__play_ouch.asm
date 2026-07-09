; --- play_ouch ---------------------------------------------
; @done
; Plays a short "ouch" sound effect by calling BEEPER in a
; loop, deriving each tone value from memory as it counts L
; down from 0 through 255 passes.
; Note: self-referential loop target (play_ouch+2).
play_ouch:
	ld hl,$0000
	ld a,l
	rrca
	rrca
	and $0F
	ld e,a
	ld d,$00
	push hl
	ld l,(hl)

	call BEEPER

	pop hl
	dec l
	jr nz,play_ouch + 2 ;$8630

	ret
