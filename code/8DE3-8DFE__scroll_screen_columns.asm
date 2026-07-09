; --- scroll_screen_columns --------------------------------
; @done
; Screen wipe/transition effect: over 8 passes, shifts pixel
; bytes right/left across the whole SCREEN bitmap (odd columns
; SRL, even columns SLA in 16-column pairs, 192 rows each),
; squeezing the picture apart. Runs with interrupts disabled.
; Out: SCREEN bitmap progressively blanked
scroll_screen_columns:
	di
	ld b,$08

loop_by_line:
	push bc
	ld hl,SCREEN
	ld b,$C0 ; 192

loop_scroll_pairs:
	push bc
	ld b,$10 ; 16

loop_scroll_cols:
	srl (hl)
	inc hl
	sla (hl)
	inc hl
	djnz loop_scroll_cols

	pop bc
	djnz loop_scroll_pairs

	pop bc
	djnz loop_by_line

	ei

	ret
