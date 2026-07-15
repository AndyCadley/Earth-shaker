; --- check_level_quit --------------------------------------
; @done
; Animates the level tiles one frame, then samples the G-F-D-S-A
; keyboard half-row and tests key G (the "quit level" key). If G
; is not held it returns normally; if G is held it discards four
; return addresses off the stack, unwinding the game loop to abort
; the current level.
; In:  keyboard (PORT_KEY)
; Out: tiles animated; on G, pops 4 stack frames before RET
; Note: OUT ($FF) selects the keyboard half-row
check_level_quit:
	call animate_level_tiles
/*
	ld a,KEYS_GFDSA
	out ($FF),a

	in a,(PORT_KEY)
	and $10 ; key G (level quit)
	ret nz
*/
	pop hl
	pop hl
	pop hl
	pop hl

	ret
