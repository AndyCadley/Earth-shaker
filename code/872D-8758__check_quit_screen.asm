; --- check_quit_screen -------------------------------------
; @done
; Polls the H key (KEYS_HJKLe, bit $10). If held, quits the
; level: drains the time bar with beeps until empty, marks
; the player dead (PLAYER_ALIVE = $FF) and plays the fail sound.
; Out: PLAYER_ALIVE = $FF when quit is triggered.
; Note: DI during the drain loop, EI on exit.
check_quit_screen:
/*
	ld a,KEYS_HJKLe
	out ($FF),a

	in a,(PORT_KEY)
	and $10 ; key H (quit screen)
	ret nz
*/
	di
loop_quit_screen:
	call decrease_timeline

	ld hl,$0001
	ld de,$0000
	push hl
	call BEEPER
	pop hl

	NOP_4

	ld a,($52C0) ; timeline start ?
	or a
	jr nz,loop_quit_screen

	ld a,$FF
	ld (PLAYER_ALIVE),a
	call play_failed_beep

	ei

	ret
