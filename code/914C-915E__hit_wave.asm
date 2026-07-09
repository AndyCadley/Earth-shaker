; --- hit_wave -----------------------------------------------
; @done
; Player entered a WAVE tile. Run check_timeout up to 12 times,
; stopping early once PLAYER_ALIVE == $FF (killed during the
; wave). Shared by all four move directions.
; In:  hl = player cell (preserved via caller)
hit_wave:
	ld b,$0C

.loop:
	push bc

	call check_timeout

	ld a,(PLAYER_ALIVE)
	cp $FF
	jr nz,.next

	pop bc
	ret

.next:
	pop bc
	djnz .loop

	ret
