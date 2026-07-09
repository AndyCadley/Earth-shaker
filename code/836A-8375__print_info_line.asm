; --- print_info_line --------------------------------------
; @done
; Draw the $20-character bottom status line (text at
; LEVEL_BOTTOM) at screen row $17 using print_string.
; Out: bottom info row rendered
print_info_line:
	ld d,$20 ; length
	ld bc,$1700 ; position
	ld hl,LEVEL_BOTTOM
	call print_string

	ret
