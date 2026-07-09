; --- find_spritedata --------------------------------------
; @done
; Converts a sprite/tile id in A into a pointer into the
; COLORED_SPRITES pointer table: masks to 0..31, doubles it
; for a word index, and builds DE = table base + index*2.
; In:  A = sprite id
; Out: DE = address of the sprite's data pointer in COLORED_SPRITES
find_spritedata:
	and $1F
	rlca
	ld e,a
	ld d,high COLORED_SPRITES ;$80

	ret
