; --- check_walk_tile ----------------------------------------
; @done
; Test the destination tile (hl) during a walk. BRICK ($05) is
; impassable: discard the caller's return address and abort the
; move. EARTH ($06): set IS_WALKING so the dig sound/animation
; runs. Any other tile: return normally.
; In:  hl -> destination cell
check_walk_tile:
	ld a,OBJECT.BRICK
	cp (hl)
	jr nz,.not_brick

	pop af
	ret

.not_brick:
	ld a,OBJECT.EARTH
	cp (hl)
	jr nz,.done

	ld a,$FF
	ld (IS_WALKING),a

.done:
	ret
