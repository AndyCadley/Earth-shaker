; --- game_init ---------------------------------------------
; @done
; One-time game start-up: clear the game variables and level
; buffer, then set the initial variable values.
game_init:
	call clear_vars_and_level
	call set_variables

	ret
