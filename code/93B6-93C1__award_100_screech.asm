; --- award_100_screech --------------------------------------
; @done
; Play the screech SFX and add 100 to the score (100 iterations
; of loop_score_inc), then refresh the score display.
award_100_screech:
	call play_screech

	ld b,100
	call loop_score_inc
	call print_scoreinfo

	ret
