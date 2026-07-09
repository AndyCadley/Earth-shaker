; --- crystal_collected -------------------------------------
; @done
; High-level handler run when the player picks up a crystal:
; award its points (score_crystal), refresh the on-screen score
; (print_scoreinfo), and register the pickup (collect_crystal).
; If that opened the exit (EXIT_FLASH became $FF) play the
; door-opening sound.
; Out: score/counters updated; open-door sound when exit opens
crystal_collected:
	call score_crystal
	call print_scoreinfo
	call collect_crystal

	ld hl,EXIT_FLASH
	ld a,$FF
	cp (hl)

	ret nz

	call play_open_door

	NOP_4

	ret
