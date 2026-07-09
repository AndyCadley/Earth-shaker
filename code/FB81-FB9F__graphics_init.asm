; --- graphics_init ----------------------------------------
; @done
; Initialises graphics state: sets up the colour tables and
; the COLORED_SPRITES pointer, then patches the earth-tile
; compare opcode (SMC) in the falling/rising object updaters -
; using "cp (hl)" ($BE) normally, or a NOP when the earth
; graphic sits at page $A4.
; In:  ADDR_EARTH high byte
; Out: colour init done; earth-compare SMC patched in two
;      routines
graphics_init:
	call init_colors

	ld hl,EMPTYSPRITE_COLORED
	ld (COLORED_SPRITES),hl

	ld a,$BE ; cp (hl)
	ld (update_falling_objects.earth_cmp),a ; !!! set SMC
	ld (update_rising_objects.earth_cmp),a ; !!! set SMC

	ld a,(ADDR_EARTH + 1) ; !!! high byte

	cp $A4
	ret nz

	xor a
	ld (update_falling_objects.earth_cmp),a ; !!! set SMC
	ld (update_rising_objects.earth_cmp),a ; !!! set SMC

	ret