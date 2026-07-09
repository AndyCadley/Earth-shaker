; --- check_timeout -----------------------------------------
; @done
; Advances the time counter by TIME_SPEED each call; on wrap
; to zero it ticks the time bar down and clicks the beeper.
; When the bar is fully empty ($52C0 = 0) it plays the fail
; sound and marks the player dead (PLAYER_ALIVE = $FF).
; Out: PLAYER_ALIVE set to $FF when time runs out.
check_timeout:
	ld a,(TIME_TICKER)
	add a,TIME_SPEED
	ld (TIME_TICKER),a
	or a
	ret nz

	call decrease_timeline

	ld hl,$0000
	ld de,$0000
	call BEEPER

	ld a,($52C0)
	or a
	ret nz

	call play_failed_beep

	ld a,$FF
	ld (PLAYER_ALIVE),a

	ret
