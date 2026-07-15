; --- redefine_keys ----------------------------------------
; @done
; Runs the redefine-controls screen: colours the prompt rows,
; then for each control (left/right/up/down/fire) prints the
; label, waits for a keypress via scan_keyboard, echoes the
; chosen key and patches its row-mask and bit-mask into the
; movement-scanning code via self-modifying code, playing a
; screech after each. Fades the screen back in at the end.
; Out: SMC key masks patched throughout the movement handlers
; Note: overwrites operands at is_left_pressed.key_mask/8771/is_*_pressed etc.
redefine_keys:
/*
	call fade_and_restore_keys

	ld b,$06

.color_loop:
	ld c,$05 ; start column
	ld a,COLOR.GREEN + PAPER.BLACK + COLOR.BRIGHT
	ld d,$13 ; length
	call colorize_string

	ld c,$19
	ld d,$01
	ld a,COLOR.YELLOW + PAPER.BLACK + COLOR.BRIGHT
	call colorize_string

	inc b
	inc b
	ld a,b

	cp $10
	jr nz,.color_loop

	ld bc,$0605
	ld d,$13
	ld hl,str_key_left
	call print_string

	call scan_keyboard
	inc hl

	ld bc,$0619
	ld d,$01
	push hl
	call print_string

	pop hl
	dec hl
	ld a,(hl)
	ld (is_left_pressed.key_mask+1),a ; !!! set SMC
	ld (is_2left_pressed.key_mask+1),a ; !!! set SMC
	dec hl
	ld a,(hl)
	ld (is_left_pressed+1),a ; !!! set SMC
	ld (is_2left_pressed+1),a ; !!! set SMC
	call play_screech

	NOP_6

	ld bc,$0805
	ld d,$13
	ld hl,str_key_right
	call print_string

	call scan_keyboard
	inc hl

	ld bc,$0819
	ld d,$01
	push hl
	call print_string

	pop hl
	dec hl
	ld a,(hl)
	ld (is_right_pressed.key_mask+1),a ; !!! set SMC
	ld (is_2right_pressed.key_mask+1),a ; !!! set SMC
	dec hl
	ld a,(hl)
	ld (is_right_pressed+1),a ; !!! set SMC
	ld (is_2right_pressed+1),a ; !!! set SMC
	call play_screech

	NOP_6

	ld bc,$0A05
	ld d,$13
	ld hl,str_key_up
	call print_string

	call scan_keyboard
	inc hl

	ld bc,$0A19
	ld d,$01
	push hl
	call print_string

	pop hl
	dec hl
	ld a,(hl)
	ld (is_up_pressed.key_mask+1),a ; !!! set SMC
	ld (is_2up_pressed.key_mask+1),a ; !!! set SMC
	dec hl
	ld a,(hl)
	ld (is_up_pressed+1),a ; !!! set SMC
	ld (is_2up_pressed+1),a ; !!! set SMC
	call play_screech

	NOP_6

	ld bc,$0C05
	ld d,$13
	ld hl,str_key_down
	call print_string

	call scan_keyboard
	inc hl

	ld bc,$0C19
	ld d,$01
	push hl
	call print_string

	pop hl
	dec hl
	ld a,(hl)
	ld (is_down_pressed.key_mask+1),a ; !!! set SMC
	ld (is_2down_pressed.key_mask+1),a ; !!! set SMC
	dec hl
	ld a,(hl)
	ld (is_down_pressed+1),a ; !!! set SMC
	ld (is_2down_pressed+1),a ; !!! set SMC
	call play_screech

	NOP_6

	ld bc,$0E05
	ld d,$13
	ld hl,str_key_fire
	call print_string

	call scan_keyboard
	inc hl

	ld bc,$0E19
	ld d,$01
	push hl
	call print_string

	pop hl
	dec hl
	ld a,(hl)
	ld (is_fire_pressed.key_mask+1),a ; !!! set SMC
	dec hl
	ld a,(hl)
	ld (is_fire_pressed+1),a ; !!! set SMC
	call play_screech

	NOP_6

	call fade_attributes
*/
	ret
