; --- walking_sound ----------------------------------------
; @done
; Plays the footstep beep, but only while the player is
; actually walking (IS_WALKING = $FF).
; In:  IS_WALKING
; Out: play_walk_beep called when walking
walking_sound:
	ld a,(IS_WALKING)
	cp $FF
	call z,play_walk_beep

	ret
