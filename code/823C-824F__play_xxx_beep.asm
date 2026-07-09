; --- play_xxx_beep -----------------------------------------
; @done
; Plays a short fixed beep: drives BEEPER with period DE=1
; while sweeping the length counter HL down from $0046 until
; its low byte reaches $32.
; Out: tone emitted via the speaker
; Note: destroys A/DE/HL.
play_xxx_beep:
	ld hl,$0046
	ld de,$0001

.loop:
	push hl
	push de
	call BEEPER
	pop de
	pop hl
	dec hl

	ld a,$32
	cp l
	jr nz,.loop

	ret
