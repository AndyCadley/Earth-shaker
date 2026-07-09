; --- print_enter_pass -------------------------------------
; @done
; Fades the screen out, then prints the str_enter prompt on
; the top row and colours that row (attr $43).
; Out: "enter password" prompt shown at row 0
print_enter_pass:
	call fade_attributes

	ld bc,$0000
	ld d,$20
	ld hl,str_enter
	call print_string

	ld bc,$0000
	ld d,$20
	ld a,$43
	call colorize_string

	ret
