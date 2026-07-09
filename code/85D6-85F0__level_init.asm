; --- level_init --------------------------------------------
; @done
; Initialise per-level state: seed level_tens with $0100, decode
; the level from its password (password_to_level), reset LIVES
; to INIT_LIVES, then zero the following byte and propagate it
; across the 5-byte block at score_hi (via ldir).
; Out: level decoded and per-level variables reset
level_init:
	ld hl,$0100
	ld (level_tens),hl

	call password_to_level
	nop

	ld hl,LIVES
	ld (hl),INIT_LIVES

	inc hl
	ld (hl),$00
	ld de,score_hi
	ld bc,$0005
	ldir

	ret
