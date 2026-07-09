; --- do_exit_flash ----------------------------------------
; @done
; If the exit-flash flag is set, refreshes the exit sprite's
; 4 colour cells from EXIT_COLORFLASH: outer cells (0,3) get
; the bright value, inner cells (1,2) the same masked to $3F
; (bright bit cleared), giving the flashing exit effect.
; In:  EXIT_FLASH (flag), EXIT_COLORFLASH (colour byte)
; Out: EXIT_COLORED[0..3] updated; returns early if flag zero
do_exit_flash:
	ld a,(EXIT_FLASH)
	or a
	ret z

	ld a,(EXIT_COLORFLASH) ; left part is bright
	ld (EXIT_COLORED),a
	ld (EXIT_COLORED+3),a
	and $3F ; right part is dark
	ld (EXIT_COLORED+1),a
	ld (EXIT_COLORED+2),a

	ret
