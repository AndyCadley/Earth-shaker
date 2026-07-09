; --- sfx_rumble ---------------------------------------------
; @done
; Register-preserving wrapper around play_rumble so callers can
; fire the boulder-push SFX mid-logic without clobbering regs.
sfx_rumble:
	push af
	push de
	push hl
	push bc

.play:
	call play_rumble

	pop bc
	pop hl
	pop de
	pop af

	ret
