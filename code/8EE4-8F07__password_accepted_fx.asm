; --- password_accepted_fx -----------------------------------
; @done
; Screen flourish after a correct password (called from
; password_to_level): colour-cycle line 1 (color_cycle_line),
; then sweep the border tone (period d rising 1..255, toggling
; the border bits) while animating the attributes (animate_attrs)
; on every step.
password_accepted_fx:
	call color_cycle_line

	di
	ld d,1
	xor a

.sweep:
	ld e,d
	ld bc,4

.tone:
	dec e
	jr nz,.tone_next

	xor $18
	/*
	out (BORDER),a
	*/
	ld e,d

.tone_next:
	djnz .tone

	dec c
	jr nz,.tone

	push af

	push de
	call animate_attrs
	pop de

	pop af
	inc d
	jr nz,.sweep

	ei

	ret
