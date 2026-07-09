; --- collect_crystal ---------------------------------------
; @done
; Register that a crystal has been picked up: bump
; DONE_CRYSTALS, and when it reaches CRYSTALS_COUNT open the
; exit (EXIT_FLASH = $FF). Advance the on-screen CRYSTALS_GOT
; counter, redraw it at row $17 col $09, then play a bleep.
; Out: DONE_CRYSTALS/CRYSTALS_GOT updated, EXIT_FLASH set when
;      all crystals are done
collect_crystal:
	ld a,(DONE_CRYSTALS)
	inc a
	ld (DONE_CRYSTALS),a

	ld hl,CRYSTALS_COUNT
	cp (hl)
	jr nz,after_flash

	ld hl,EXIT_FLASH
	ld (hl),$FF
after_flash:

	NOP_6

	ld hl,CRYSTALS_GOT
	ld b,$02
	call increase_digit

	ld hl,CRYSTALS_GOT
	ld bc,$1709
	ld d,$02
	call print_number

	call play_bleep

	ret
