; --- enter_password ---------------------------------------
; @done
; Shows the password prompt, clears the 19-char ENTERED_PASS
; buffer, then reads keys via scan_keyboard: accepts letters
; A-Z and space (echoed and stored), handles delete/backspace
; ($30 key) and finishes on ENTER ($65) or when 26 chars are
; entered. Beeps on each accepted key.
; Out: ENTERED_PASS filled with the typed password
enter_password:
	call print_enter_pass
	ld hl,ENTERED_PASS
	ld de,ENTERED_PASS+1
	ld bc,$0013
	ld (hl),$20
	ldir ; clear pass

	ld de,ENTERED_PASS
	ld bc,$0406
.read_key:
	push bc
	push de
	call scan_keyboard
	pop de
	pop bc

	inc hl
	ld a,(hl)

	cp $30
	jr nz,.not_delete

	ld a,c

	cp $06
	jr z,.read_key

	dec de
	ld a,$20
	ld (de),a
	dec c
	push de
	push bc

	ld d,$01
	ld hl,str_enterpassword
	call print_string

	pop bc
	pop de

	call keypress_beep
	jr .read_key

.not_delete:
	cp $65 ; enter
	ret z

	cp ' ' ;$20
	jr z,.store_char

	cp 'A'-1 ;$40
	jr c,.read_key

	cp 'Z'+1 ;$5B
	jr nc,.read_key

.store_char:
	ld (de),a
	push de
	pop hl
	push de
	ld d,$01
	push bc
	call print_string

	pop bc
	pop de

	call keypress_beep

	inc c
	inc de
	ld a,c

	cp $1A
	jr nz,.read_key

	ret
