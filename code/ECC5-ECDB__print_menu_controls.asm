; --- print_menu_controls ----------------------------------
; @done
; Prints the two control-option lines ("keyboard" and
; "joystick") on the main menu at fixed screen positions.
; In:  str_keyboard, str_joystick
; Out: two menu option strings printed
print_menu_controls:
	ld hl,str_keyboard
	ld d,$18
	ld bc,$0F04
	call print_string

	ld hl,str_joystick
	ld d,$18
	ld bc,$1104
	call print_string

	ret
