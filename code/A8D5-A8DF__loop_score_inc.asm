; --- loop_score_inc ----------------------------------------
; @done
; Adds B units to the score by calling increase_score B times,
; then refreshes the on-screen score display (print_scoreinfo).
; In:  B = number of score increments
; Out: SCORE increased by B; score display updated
loop_score_inc:
	push bc

	call increase_score

	pop bc
	djnz loop_score_inc

	call print_scoreinfo

	ret
