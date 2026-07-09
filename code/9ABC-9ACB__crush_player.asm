; --- crush_player -------------------------------------------
; @done
; A falling object has a player directly below. Unless the column
; is cushioned by earth (fall_cushion set), kill the player
; (IS_PLAYER_KILLED = $FF).
crush_player:
	push af
	ld a,(fall_cushion)
	or a
	jr z,.kill
	pop af
	ret
.kill:
	ld a,$FF
	ld (IS_PLAYER_KILLED),a
	pop af
	ret