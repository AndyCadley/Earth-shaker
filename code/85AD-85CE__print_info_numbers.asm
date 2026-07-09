; --- print_info_numbers ------------------------------------
; @done
; Draw the three status-bar numbers on row $17 via
; print_number: LEVEL_NO (2 digits) at col $02, CRYSTALS_DIGITS
; (2 digits) at col $06, and LIVES (1 digit) at col $0C.
; Out: level / crystals / lives counters rendered
print_info_numbers:
	ld bc,$1702
	ld d,$02
	ld hl,LEVEL_NO
	call print_number

	ld bc,$1706
	ld d,$02
	ld hl,CRYSTALS_DIGITS
	call print_number

	ld bc,$170C
	ld d,$01
	ld hl,LIVES
	call print_number

	ret
