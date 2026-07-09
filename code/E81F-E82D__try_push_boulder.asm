; --- try_push_boulder ---------------------------------------
; @done
; While moving left/right: if the target cell equals a (the tile
; the caller can push into), turn it into a boulder ($02) and flag
; boulder_pushed for the rumble SFX. Otherwise discard the
; caller's return address and abort the push.
; In:  a = expected tile, hl -> target cell
try_push_boulder:
	cp (hl)
	jr z,.match
	pop af
	ret
.match:
	ld (hl),$02
	push af
	ld a,$FF
	ld (boulder_pushed),a
	pop af
	ret
