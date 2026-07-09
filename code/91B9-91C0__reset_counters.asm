; --- reset_counters ---------------------------------------
; @done
; Resets the animation counter (reset_counter4) and clears
; the map flag (reset_map_flag with A = 0).
reset_counters:
	call reset_counter4

	xor a
	call reset_map_flag

	ret
