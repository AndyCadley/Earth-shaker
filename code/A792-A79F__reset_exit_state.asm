; --- reset_exit_state ---------------------------------------
; @done
; Fade out and arm the exit colour-flash (fade_set_exit_color),
; then clear the antigravity display/timer (antigrav_disp_hi,
; antigrav_disp, antigrav_timer) so a new level starts normal.
reset_exit_state:
	call fade_set_exit_color
	xor a
	ld (antigrav_disp_hi),a
	ld (antigrav_disp),a
	ld (antigrav_timer),a
	ret
