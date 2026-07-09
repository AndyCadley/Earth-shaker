; --- print_scoreinfo ---------------------------------------
; @done
; Draws the 6-digit SCORE to its fixed screen position
; (row B=$17, column C=$1F) via print_number.
; Out: score display refreshed
print_scoreinfo:
	ld b,$17
	ld c,$1F
	ld hl,SCORE
	ld d,6

	call print_number

	ret
