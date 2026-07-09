; --- check_pressed_dir -------------------------------------
; @done
; Polls all four direction keys in turn by calling
; is_2left_pressed, is_2right_pressed, is_2up_pressed and
; is_2down_pressed, so any pressed direction digs/pushes.
check_pressed_dir:
	call is_2left_pressed
	call is_2right_pressed
	call is_2up_pressed
	call is_2down_pressed

	ret
