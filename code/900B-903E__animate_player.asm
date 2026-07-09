; --- animate_player ---------------------------------------
; @done
; Advances the player's walk animation. Every 4th call
; (COUNTER_4 wraps) it resets the two player sprite pointers
; (ADDR_PLAYER1/2) to the first frame; otherwise it steps each
; pointer on by one 36-byte ($24) frame. Returns HL=view_offset.
; In:  COUNTER_4 = frame counter
; Out: ADDR_PLAYER1/ADDR_PLAYER2 point at the current frame;
;      HL = view_offset
animate_player:
	ld a,(COUNTER_4)
	inc a

	cp $04 ; player 4 sprites
	jr nz,next_COUNTER_4

	xor a
	ld (COUNTER_4),a

	ld hl,PLAYER1_COLORED
	ld (ADDR_PLAYER1),hl

	ld hl,PLAYER2_COLORED
	ld (ADDR_PLAYER2),hl

	ld hl,(view_offset)

	ret


next_COUNTER_4:
	ld (COUNTER_4),a

	ld hl,(ADDR_PLAYER1)
	ld de,$0024
	add hl,de
	ld (ADDR_PLAYER1),hl

	ld hl,(ADDR_PLAYER2)
	add hl,de
	ld (ADDR_PLAYER2),hl

	ld hl,(view_offset)

	ret
