; --- reset_counter4 ---------------------------------------
; @done
; Seeds the 4-phase animation frame counter (COUNTER_4 = 3)
; and clears per-level state via reset_level_state.
; Out: COUNTER_4 = 3, level state reset
reset_counter4:
	ld a,$03
	ld (COUNTER_4),a

	call reset_level_state

	ret
