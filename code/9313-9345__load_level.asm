; --- load_level -------------------------------------------
; @done
; Loads the current level into play: unpacks the map
; (unpack_level), points ADDR_EARTH / ADDR_ICEBLOCK at the
; active sprite sets, then builds the 4-cell colour patterns
; for the exit, boulder, bricks and earth sprites from the
; COLOR_EXIT table via set_spr_colors.
; Out: level unpacked; sprite pointers and colours initialised
load_level:
	call unpack_level

	ld hl,(earth_sprite_ptr)
	ld (ADDR_EARTH),hl

	ld hl,(GFX_SET)
	ld (ADDR_ICEBLOCK),hl

	ld de,COLOR_EXIT

	ld a,(de)
	inc de
	ld hl,EXIT_COLORED
	call set_spr_colors

	ld a,(de)
	inc de
	ld hl,BOULDER_COLORED
	call set_spr_colors

	ld a,(de)
	inc de
	ld hl,BRICKS_COLORED
	call set_spr_colors

	ld a,(de)
	inc de
	ld hl,EARTH_COLORED
	call set_spr_colors

	ret
