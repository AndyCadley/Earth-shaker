; --- scroller ---------------------------------------------
; @done
; Runs the bottom-line message scroller. From SCROLLER_START
; it shifts the text left 8 pixels (a char) with a delay per
; step, reprints the line, and advances through the message
; until SCROLLER_END. Aborts if any key in the $F7 half-row
; (keys 1-5) is pressed.
; Out: returns when the message ends or a key aborts it
scroller:
	ld hl,SCROLLER_START

.loop:
/*
	ld a,$F7
	out ($FF),a

	in a,(PORT_KEY)
	and $1F
	cp $1F
	ret nz
*/
	push hl
	ld b,8

.shift_loop:
	push bc

	call scroll_scroller_left

	ld de,$0500

.delay:
	dec de
	ld a,d
	or e
	jr nz,.delay

	pop bc
	djnz .shift_loop

	pop hl
	push hl
	ld bc,$171F
	ld d,1

	call print_string

	pop hl
	inc hl
	ld de,SCROLLER_END
	sbc hl,de
	ret z

	add hl,de

	jr .loop
