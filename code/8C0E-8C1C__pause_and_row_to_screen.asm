; --- pause_and_row_to_screen ---------------------------------
; @done
; Short busy-wait delay (~256*30 djnz), then compute the screen
; address for pixel row C. Used by draw_menu_pic to reveal the
; picture with a per-strip pause.
; In:  c = pixel row
; Out: hl = screen address of that row, column 0
pause_and_row_to_screen:
	push bc
	ld c,30

.pause:
	ld b,0 ; 256 inner iterations

.wait:
	djnz .wait

	dec c
	jr nz,.pause

	pop bc

	call row_to_screen

	ret
