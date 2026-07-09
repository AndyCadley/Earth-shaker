; --- validate_unpacked -------------------------------------
; @done
; Sanitises the unpacked level buffer: masks every byte from
; UNPACKED_LEVEL to the low 5 bits ($1F), looping until HL
; wraps to $0000 (end of the 32K RAM span at start of ROM).
; In:  UNPACKED_LEVEL onward
; Out: each byte replaced with (byte AND $1F)
validate_unpacked:
	ld hl,UNPACKED_LEVEL

loop_validate:
	ld a,(hl)
	and $1F
	ld (hl),a
	inc hl
	ld a,h ; check till HL=0 (start of ROM)
	or l
	jr nz,loop_validate

	ret
