; --- clear_flags_and_fall -----------------------------------
; @done
; Normal-gravity frame entry (reached via do_gravity_frame with a = 0):
; clear the boulder flags (boulder_impact, boulder_fell) then run one
; update_falling_objects pass.
; In:  a = 0
clear_flags_and_fall:
	ld (boulder_impact),a
	ld (boulder_fell),a
	jp update_falling_objects
