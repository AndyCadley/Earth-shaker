; --- set_colored_sprites_ptr --------------------------------
; @done
; Unreferenced (no caller found). Point COLORED_SPRITES at
; $FAE0 + de*COUNTER_4 — i.e. select a coloured-sprite frame by
; the COUNTER_4 animation index, de being the per-frame stride.
; In:  de = frame stride
set_colored_sprites_ptr:
	ld hl,$FAE0

	ld a,(COUNTER_4)
	or a
	jr z,.store

	ld b,a

.add:
	add hl,de
	djnz .add

.store:
	ld (COLORED_SPRITES),hl

	ret
