; --- play_land_if_flagged -----------------------------------
; @done
; Play the landing SFX (play_land_sfx) if a boulder landed
; (a != 0, passed as boulder_fell) or a non-boulder object moved
; (object_moved); otherwise stay silent.
; In:  a = boulder_fell (boulder-fell flag)
play_land_if_flagged:
	or a
	ld a,a
	jr z,.from_flag

	call play_land_sfx

	ret

.from_flag:
	ld a,(object_moved)
	or a
	ret z

	call play_land_sfx

	ret
