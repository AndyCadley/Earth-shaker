; --- unpack_level ------------------------------------------
; @done
; Unpacks the current level into UNPACKED_LEVEL. Indexes into
; LEVELS_DATA by CURRENT_LEVEL (314 bytes/level), then expands
; 300 packed bytes into 600 tile bytes (low nibble, then high
; nibble). Finally copies the 14-byte level header into the
; CRYSTALS_COUNT variables.
; In:  CURRENT_LEVEL, LEVELS_DATA
; Out: UNPACKED_LEVEL filled; CRYSTALS_COUNT..+14 set
unpack_level:
	ld a,(CURRENT_LEVEL)
	ld b,a
	ld hl,LEVELS_DATA-314 ; BEC6 ; 48838 = 49152-314 (level length)
	ld de,$013A ; 314

loop_search:
	add hl,de
	djnz loop_search

	ld bc,$012C ; 300 bytes of level
	ld de,UNPACKED_LEVEL

unpack_map:
	ld a,(hl)
	and $0F
	ld (de),a
	inc de
	ld a,(hl)
	and $F0
	rrca
	rrca
	rrca
	rrca
	ld (de),a
	inc de
	inc hl
	dec bc
	ld a,b
	or c
	jr nz,unpack_map

	; the 14-byte level header follows the packed map: crystals,
	; price, start coords, digits, earth_sprite_ptr + GFX_SET
	; (iceblock) sprite pointers, and the 4 tile colours
	ld de,CRYSTALS_COUNT
	ld bc,$000E
	ldir

	ret
