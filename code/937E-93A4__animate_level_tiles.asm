; --- animate_level_tiles ------------------------------------
; @done
; Clear finished waves, then step the animation frame of every
; animated tile in UNPACKED_LEVEL (600 cells): codes < $10 and
; the empty tile ($20) are skipped; any other tile has its frame
; incremented, and a frame reaching $15 or $1C is retired to
; empty ($20).
animate_level_tiles:
	call remove_waves

	ld hl,UNPACKED_LEVEL
	ld bc,$0258 ; 30x20 = 600

.loop:
	ld a,(hl)
	cp $10
	jr c,.skip

	cp OBJECT.NONE
	jr z,.skip

	inc a

	cp $15
	jr nz,.not_15
	ld a,OBJECT.NONE ; retire finished animation

.not_15:
	cp $1C
	jr nz,.store
	ld a,OBJECT.NONE ; retire finished animation

.store:
	ld (hl),a

.skip:
	inc hl
	dec bc

	ld a,b
	or c
	jr nz,.loop

	ret
