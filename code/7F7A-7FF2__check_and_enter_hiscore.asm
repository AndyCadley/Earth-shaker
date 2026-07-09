; --- check_and_enter_hiscore --------------------------------
; @done
; Scan hi-score slots 1..5 for the first one the new score beats
; (score_beats_rank). If none, return. Otherwise fade, shift the
; lower slots down by one 15-byte record, insert the new score,
; redraw the table (show_scores), blank the name field and let
; the player type it in (enter_hiscore_name).
check_and_enter_hiscore:
	ld b,$01
.scan:
	push bc
	call score_beats_rank
	pop bc
	jr nc,.qualifies

	inc b

	ld a,b
	cp $06
	jr nz,.scan

	ret

.qualifies:
	push bc
	call fade_attributes
	pop bc
	push bc
	ld hl,HISCORES-$0F
	ld de,$000F

.addr1:
	add hl,de
	djnz .addr1

	pop bc
	push bc
	push hl
	pop de
	push de

	ld a,$05
	sub b
	jr z,.store

	ld b,a
	ld hl,SCORE_PREV
	ld de,SCORE_LAST

.shift:
	push bc
	push hl
	push de
	ld bc,$000F ; 15 = length of score + name
	ldir

	pop de
	pop hl
	pop bc
	ld a,l
	sub $0F
	ld l,a
	ld a,e
	sub $0F
	ld e,a
	djnz .shift

.store:
	pop de
	ld hl,final_score
	ld bc,$0006
	ldir
	call show_scores

	pop bc
	push bc
	ld a,b
	rlca
	add a,$0A
	ld b,a
	ld c,$0F

	ld d,$09
	ld hl,str_emptystring
	call print_string

	pop bc
	push bc
	ld hl,HISCORES-$09
	ld de,$000F

.addr2:
	add hl,de
	djnz .addr2

	ld b,$09
.clear_name:
	ld (hl),$20
	inc hl
	djnz .clear_name

	pop bc
	call enter_hiscore_name

	ret
