; --- blink_string -----------------------------------------
; @done
; Blinks a 20-char string at row 4, col 6 B times: recolours
; it (attr 1 then attr 7) with a bleep between each flash.
; In:  B = number of blink cycles
; Out: string attributes flashed; bleeps played
blink_string:
		push bc

	ld a,1
	ld d,$14
	ld bc,$0406
	call colorize_string

	call play_bleep

	ld a,7
	ld d,$14
	ld bc,$0406
	call colorize_string

	call play_xxx_beep

	pop bc
	djnz blink_string

	ret
