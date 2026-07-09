; --- play_impact_sound --------------------------------------
; @done
; Per-frame impact SFX selector: if a boulder is settling
; (boulder_impact) or was just pushed (boulder_pushed) play the
; rumble; otherwise play the landing beep for a fallen boulder
; (boulder_fell) / moved object.
play_impact_sound:
	ld a,(boulder_impact)
	or a
	jr nz,.rumble

	ld a,(boulder_pushed)
	or a
	jr z,.landing

.rumble:
	call sfx_rumble
	ret

.landing:
	ld a,(boulder_fell)

	jp play_land_if_flagged
