; --- clear_move_flags ---------------------------------------
; @done
; Clear the key-pressed flag and the push/boulder flag (boulder_pushed).
; Called when the player stops moving (from stop_walking).
clear_move_flags:
	ld hl,KEY_PRESSED
	ld (hl),$00
	ld hl,boulder_pushed
	ld (hl),$00
	ret
