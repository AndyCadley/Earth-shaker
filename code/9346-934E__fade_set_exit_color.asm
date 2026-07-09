; --- fade_set_exit_color ------------------------------------
; @done
; Fade the screen attributes out, then arm the exit colour-flash
; (EXIT_COLORFLASH = $45) so the exit begins its flashing cycle.
fade_set_exit_color:
	call fade_attributes

	ld a,$45
	ld (EXIT_COLORFLASH),a

	ret
