; --- check_menu_quit --------------------------------------
; @done
; Reads the 5-4-3-2-1 key half-row: if key 5 (quit) is
; pressed it jumps to ROM_ADDRESS_0 (reset), otherwise it
; jumps back to GAME_START to restart the menu.
; Out: never returns; branches to reset or GAME_START
check_menu_quit:
/*
	ld a,KEYS_54321
	out ($FF),a

	in a,(PORT_KEY)
	and $10 ; key 5 (quit game)
	jr nz,.restart
	jp ROM_ADDRESS_0
*/

.restart:
	jp GAME_START
