; --- prepare_game ------------------------------------------
; @done
; Prepare a level for play: clear EXIT_STATUS/EXIT_FLASH and the
; 2-digit crystals-got counter (crystals_got_tens+CRYSTALS_GOT),
; zero DONE_CRYSTALS, then build the screen - graphics_init,
; init_player_animation, and draw the status bar
; (print_info_line, print_scoreinfo, print_info_numbers).
; Out: variables reset and level screen/status bar drawn
prepare_game:
	ld hl,$0000
	ld (EXIT_STATUS),hl
	ld (crystals_got_tens),hl

	xor a
	ld (DONE_CRYSTALS),a

	call graphics_init
	call init_player_animation
	call print_info_line
	call print_scoreinfo
	call print_info_numbers

	ret
