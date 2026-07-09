; --- scroller_and_main ------------------------------------
; @done
; Title-sequence driver: clears the screen, shows the score
; line and runs the intro scroller, then clears again and
; draws the coloured main menu.
; Out: title/menu screen presented; AF preserved across it
scroller_and_main:
	call clear_screen_part
	call show_scores
	call scroller

	push af

	call clear_screen_part
	call print_main_menu
	call color_menu_text
	pop af

	ret
