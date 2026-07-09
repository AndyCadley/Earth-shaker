; --- animate_objects --------------------------------------
; @done
; Refreshes the animated object colours for the frame: writes
; the current EXIT_COLORFLASH value (and neighbouring shades)
; into the CRYSTAL_COLORED attribute cells, then advances the
; player and "things" animation frames.
; In:  EXIT_COLORFLASH = current flash colour
; Out: CRYSTAL_COLORED updated; player/things animations stepped
animate_objects:
	ld a,(EXIT_COLORFLASH)
	ld hl,CRYSTAL_COLORED

	ld (hl),a
	dec a
	inc hl

	ld (hl),a
	dec a
	inc hl

	ld (hl),a
	inc a
	inc hl

	ld (hl),a

	call animate_player
	call animate_things

	ret
