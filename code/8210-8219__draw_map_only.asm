; --- draw_map_only -----------------------------------------
; @done
; Redraws the whole play-field: tile graphics, then colours,
; then one step of the exit-flash animation.
; Out: display file and attributes refreshed for the level
draw_map_only:
	call draw_map_picture
	call draw_map_colors
	call animate_exit_flash

	ret
