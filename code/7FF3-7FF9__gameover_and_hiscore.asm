; --- gameover_and_hiscore -----------------------------------
; @done
; End-of-game flow: offer the score to the hi-score table
; (check_and_enter_hiscore), then show the GAME OVER screen.
gameover_and_hiscore:
	call check_and_enter_hiscore
	call show_gameover
	ret