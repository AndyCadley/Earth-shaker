; --- show_congratulations ----------------------------------
; @done
; Orchestrates the final congratulations screen: draws the picture
; (congrats_pic), prints and colours the text, and plays the well-
; done tune. Then clears level_tens and resets LEVEL_NO to 1.
; Out: congratulations screen shown; LEVEL_NO=1, level_tens=0
show_congratulations:
	call congrats_pic
	call congratulations
	call colorize_congra
	call play_welldone_music

	xor a
	ld (level_tens),a

	ld a,1
	ld (LEVEL_NO),a

	ret
