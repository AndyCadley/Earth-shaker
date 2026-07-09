; --- clear_fall_flags ---------------------------------------
; @done
; Clear the boulder flags boulder_fell and boulder_impact (a = 0 on
; entry). Called at the start of the antigravity pass.
clear_fall_flags:
	ld (boulder_fell),a
	ld (boulder_impact),a
	ret