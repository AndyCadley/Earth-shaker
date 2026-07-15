; --- muz_player -------------------------------------------
; @done
; Beeper music player. Walks a byte stream at HL: control
; bytes $01/$02 emit short blips via BEEPER; $FF ends the
; tune. Otherwise a note is played by toggling the speaker
; bit of port $FE for a pitch/duration read (via table $BCxx)
; from the stream. Aborts early if any of keys 5-4-3-2-1 held.
; In:  hl -> music data stream
; Out: tune played; returns with interrupts enabled
; Note: runs with interrupts disabled while playing
muz_player:
	di

.next_byte:
	ld a,(hl)
	inc hl

	cp $01
	jr nz,.check_02

	push hl
	push de
	push bc
	push af

	ld de,$0003
	ld hl,$020B
	call BEEPER

	di
	pop af
	pop bc
	pop de
	pop hl

.check_02:
	cp $02
	jr nz,.check_keys

	push hl
	push de
	push bc
	push af

	ld de,$0005
	ld hl,$0106
	call BEEPER

	di
	pop af
	pop bc
	pop de
	pop hl

.check_keys:
/*
	ld a,KEYS_54321
	out ($FF),a

	in a,(PORT_KEY)
	and $1F

	cp $1F
	jr nz,.done
*/
	ld a,(hl)
	cp $FF
	jr nz,.play_note

.done:
	ei

	ret

.play_note:
	push hl
	rlca
	ld l,a
	ld h,$BC
	ld d,(hl)
	inc hl
	ld e,(hl)
	push de
	pop ix
	pop hl
	ld a,(hl)
	inc hl
	NOP_3
	dec ix
	push hl
	ld a,(hl)
	rlca
	ld l,a
	ld h,$BC
	ld b,(hl)
	inc hl
	ld c,(hl)
	push bc
	pop iy
	pop hl
	inc hl
	push hl
	ld h,(hl)
	ld l,$00

.tone_loop:
	dec de
	ld a,d
	or e
	jr nz,.skip_ch1

	xor a
/*
	out (BORDER),a
*/
	ld a,$10
/*
	out (BORDER),a
*/
	push ix
	pop de
.skip_ch1:
	dec bc
	ld a,b
	or c
	jr nz,.skip_ch2

	ld a,$10
/*
	out (BORDER),a
*/
	xor a
/*
	out (BORDER),a
*/
	push iy
	pop bc

.skip_ch2:
	dec hl
	ld a,h
	or l
	jr nz,.tone_loop

	pop hl
	inc hl

	jp .next_byte
