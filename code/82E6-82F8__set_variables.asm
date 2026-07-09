; --- set_variables -----------------------------------------
; @done
; Initialises the new-game state: level counter and exit_flash_dir
; to 1, LIVES to 4. Also writes $63 to unused_FD90, which nothing
; ever reads (vestigial/leftover state).
; Out: CURRENT_LEVEL=1, LIVES=4, exit_flash_dir=1
set_variables:
	ld a,$01
	ld (exit_flash_dir),a
	ld (CURRENT_LEVEL),a

	ld a,$04
	ld (LIVES),a

	ld a,$63
	ld (unused_FD90),a

	ret
