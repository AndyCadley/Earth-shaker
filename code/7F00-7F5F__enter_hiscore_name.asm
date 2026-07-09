; --- enter_hiscore_name -------------------------------------
; @done
; Read the player's hi-score name from the keyboard into the
; entry record (HISCORES-$09 + row*15): ENTER ($65) finishes; $30
; backspaces and redraws str_enterpassword; space and $40-$5A
; (A-Z) are accepted, up to 24 columns. Each keypress beeps
; (keypress_beep).
; In:  b = table row
enter_hiscore_name:
	ld a,b
	rlca
	add a,$0A
	ld hl,HISCORES-$09
	ld de,$000F

.addr:
	add hl,de
	djnz .addr

	push hl
	pop de
	ld b,a
	ld c,$0F

.key_loop:
	push bc
	push de
	call scan_keyboard
	pop de
	pop bc
	inc hl

	ld a,(hl)
	cp $30
	jr nz,.not_zero

	ld a,c
	cp $0F
	jr z,.do_del

	dec de
	dec c

.do_del:
	ld a,$20
	ld (de),a
	push de
	push bc

	ld d,1
	ld hl,str_enterpassword
	call print_string

	pop bc
	pop de
	call keypress_beep

	jr .key_loop

.not_zero:
	cp $65
	ret z

	cp $20
	jr z,.put_char

	cp $40
	jr c,.key_loop

	cp $5B
	jr nc,.key_loop

.put_char:
	ld (de),a
	push de
	pop hl
	push de

	ld d,1
	push bc
	call print_string

	pop bc
	pop de
	call keypress_beep

	inc c
	inc de

	ld a,c
	cp $18
	jr nz,.key_loop

	ret
