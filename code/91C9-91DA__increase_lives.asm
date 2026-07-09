; --- increase_lives ---------------------------------------
; @done
; Awards an extra life: increments LIVES (capped at 9),
; redraws the info panel numbers, and plays the score jingle.
; In:  LIVES
; Out: LIVES incremented (max 9), panel + sound updated
increase_lives:
	ld a,(LIVES)
	cp 9
	jr z,no_lives_inc

	inc a

no_lives_inc:
	ld (LIVES),a
	call print_info_numbers

	call music_score

	ret
