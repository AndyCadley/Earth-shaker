; --- kill_player ------------------------------------------
; @done
; Flags the player as dead (IS_PLAYER_KILLED = $FF) and tail-
; jumps into run_move_handler so the death is processed.
; Out: IS_PLAYER_KILLED = $FF
; Note: does not return; jumps to run_move_handler
kill_player:
	ld a,$FF
	ld (IS_PLAYER_KILLED),a

	jp run_move_handler
