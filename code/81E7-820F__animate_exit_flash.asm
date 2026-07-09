; --- animate_exit_flash ------------------------------------
; @done
; Advances the pulsing colour of the level exit. Uses
; exit_flash_dir as a direction flag: reverses to count-down at the
; top bound ($46) and to count-up at the low bound ($43), then
; increments or decrements EXIT_COLORFLASH and repaints via
; do_exit_flash.
; In:  EXIT_COLORFLASH, exit_flash_dir (direction)
; Out: EXIT_COLORFLASH stepped; exit attributes updated
animate_exit_flash:
	ld a,(EXIT_COLORFLASH)
	cp $46
	jr nz,.check_low

	ld hl,exit_flash_dir
	ld (hl),$FF
.check_low:
	cp $43
	jr nz,.step

	ld hl,exit_flash_dir
	ld (hl),$01

.step:
	ld hl,EXIT_COLORFLASH

	ld a,(exit_flash_dir)
	cp $FF
	jr z,.count_down

	inc (hl)
	call do_exit_flash

	ret

.count_down:
	dec (hl)

	call do_exit_flash

	ret
