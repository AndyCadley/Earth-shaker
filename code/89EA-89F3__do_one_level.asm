; --- do_one_level -----------------------------------------
; @done
; Plays a single level end to end: shows the level info
; screen, selects the level music, then runs the game loop.
do_one_level:
	call show_level_info
	call choose_level_music
	call process_level

	ret
