; --- play_until_gameover ------------------------------------
; @done
; Menu -> game entry: play a level (play_a_level), then run the
; game-over flow (gameover_and_hiscore).
play_until_gameover:
	call play_a_level
	call gameover_and_hiscore
	ret
