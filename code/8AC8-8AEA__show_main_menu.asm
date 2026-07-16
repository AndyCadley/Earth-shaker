; --- show_main_menu ---------------------------------------
; @done
; Builds the main menu screen: clears the display bitmap
; ($4000) to black and the attributes to bright white on
; black, then prints and colours the menu text and draws the
; menu picture.
; Out: full menu screen rendered
show_main_menu:
	call clear_screen

	call print_main_menu
	call color_menu_text
	call show_menu_pic

	ret
