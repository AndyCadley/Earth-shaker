; --- increase_digit ----------------------------------------
; @done
; Increments a decimal-digit string in place with carry. Adds
; 1 to (HL); if it reaches 10 the digit is reset to 0 and the
; carry propagates left (dec hl) up to B digits.
; In:  HL = least-significant digit, B = digit count
; Out: digit string incremented with carry
increase_digit:
	ld a,(hl)
	inc a
	ld (hl),a
	cp $0A
	ret nz

	ld (hl),0
	dec hl
	djnz increase_digit

	ret

; --- increase_score ----------------------------------------
; @done
; Adds one to the 6-digit SCORE (stored as decimal digits) by
; calling increase_digit at the units place.
; Out: SCORE incremented by 1 with carry
increase_score:
	ld hl,SCORE
	ld b,6

	call increase_digit

	ret
