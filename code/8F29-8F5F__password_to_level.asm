; --- password_to_level ------------------------------------
; @done
; Prompts for a password, looks it up, and jumps to the
; matching level. On no match resets to level 1; on a match
; sets CURRENT_LEVEL to the entry index+1, advances LEVEL_NO
; by incrementing its digits that many times, and plays the
; accepted fanfare.
; Out: CURRENT_LEVEL, LEVEL_NO and level_tens set for the level
password_to_level:
	call enter_password
	call check_password

	ld a,b
	cp $32 ; 50?! passwords to check
	jr nz,set_matched_level

pass_mismatch:
	call just_a_ret

	ld a,$01
	ld (CURRENT_LEVEL),a
	ld hl,$0100
	ld (level_tens),hl
	ret

set_matched_level:
	inc a
	ld (CURRENT_LEVEL),a

	ld hl,$0000
	ld (level_tens),hl

loop_level_search:
	ld hl,LEVEL_NO
	ld b,$02

	push hl
	push af
	call increase_digit
	pop af
	pop hl

	dec a
	jr nz,loop_level_search

	call password_accepted_fx

	ret
