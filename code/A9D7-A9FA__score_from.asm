; --- score_from_time ---------------------------------------
; @done
; End-of-level time bonus: advances the on-screen timeline meter
; then adds 2 points to the score and refreshes the display.
; Out: timeline advanced; SCORE +2; score display updated
score_from_time:
	call increase_timeline

	ld b,2
	call loop_score_inc

	call print_scoreinfo

	ret


; --- score_from_waves --------------------------------------
; @done
; End-of-level wave bonus: plays the note flourish then adds 250
; points to the score and refreshes the display.
; Out: jingle played; SCORE +250; score display updated
score_from_waves:
	call play_selected

	ld b,250
	call loop_score_inc

	call print_scoreinfo

	ret


; --- score_from_gravity ------------------------------------
; @done
; End-of-level gravity bonus: plays the gravity sound then adds
; 200 points to the score and refreshes the display.
; Out: sound played; SCORE +200; score display updated
score_from_gravity:
	call play_gravity

	ld b,200
	call loop_score_inc

	call print_scoreinfo

	ret
