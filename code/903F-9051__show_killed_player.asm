; --- show_killed_player -----------------------------------
; @done
; Points the two player sprite pointers at the death/kill
; sprite frames (PLAYERKILL1/2_COLORED) and redraws the
; visible level so the player appears killed on screen.
; Out: ADDR_PLAYER1/2 set to kill frames; screen redrawn
show_killed_player:
	ld hl,PLAYERKILL1_COLORED
	ld (ADDR_PLAYER1),hl

	ld hl,PLAYERKILL2_COLORED
	ld (ADDR_PLAYER2),hl
	ld hl,(view_offset)

	call sprites_to_screen

	ret
