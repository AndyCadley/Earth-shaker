; --- explode_and_score --------------------------------------
; @done
; Start a tile explosion/collect animation ($10 = first frame,
; stepped by animate_level_tiles) and award 100 points with the
; screech SFX. Called when a bubble reaches a FIRE tile.
; In:  hl -> tile cell
explode_and_score:
	ld (hl),$10
	call award_100_screech
	ret
