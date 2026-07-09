; --- hiscores_table ----------------------------------------
; @done
; Draws the five hi-score rows. For each of the 5 slots it prints
; the score value (print_number) and then the name (print_string),
; computing each row's screen line from the loop counter and
; stepping the record pointer by 15 bytes ($0F) per slot.
; Out: five score/name rows printed to the display
hiscores_table:
	ld hl,HISCORES + 5
	ld b,5

loop_hiscores:
	push bc
	push hl
	ld c,$0D
	ld a,6
	sub b
	rlca
	add a,$0A
	ld b,a
	ld d,6

	call print_number

	pop hl
	push hl
	ld d,9
	inc hl
	ld c,$0F

	call print_string

	pop hl
	pop bc
	ld de,$0F
	add hl,de
	djnz loop_hiscores

	ret


; --- print_hiscores ----------------------------------------
; @done
; Prints the "HI-SCORES" heading then draws the table body
; (hiscores_table).
; Out: heading and hi-score table printed
print_hiscores:
	ld hl,str_hiscores
	ld d,9
	ld bc,$0A0B

	call print_string
	call hiscores_table

	ret

; --- show_scores -------------------------------------------
; @done
; Renders the full hi-score screen: colours each of the 5 rows
; with a bright colour that increments per row (colorize_string),
; prints the heading and table (print_hiscores), then highlights
; the heading line.
; Out: hi-score table drawn and coloured on screen
show_scores:
	ld b,5

colorize_scores:
	push bc
	ld c,8
	ld a,6
	sub b
	rlca
	add a,$0A
	ld e,a
	ld d,$10
	ld a,COLOR.BRIGHT + COLOR.BLUE
	add a,b
	ld b,e

	call colorize_string

	pop bc
	djnz colorize_scores

	call print_hiscores

	ld bc,$0A0B
	ld d,9
	ld a,$47
	call colorize_string
	ret
