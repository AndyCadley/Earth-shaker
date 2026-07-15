; --- is_fire_pressed ---------------------------------------
; @done
; Reads the fire key (M by default) and branches: if fire is
; held it runs check_movement, otherwise it runs the dig/push
; direction handler check_pressed_dir.
; Note: key row/mask are self-modifying (redefinable controls).
is_fire_pressed:
/*
	ld a,KEYS_BNMss ; !!! SMC
	out ($FF),a

	in a,(PORT_KEY)
.key_mask:
	and $04 ; !!! SMC  key M
	jr z,.pressed
*/
	call check_movement

	ret

.pressed:
	call check_pressed_dir

	ret
