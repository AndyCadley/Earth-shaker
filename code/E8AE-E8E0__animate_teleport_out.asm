; --- animate_teleport_out ---------------------------------
; @done
; Plays the player-dematerialise (teleport-out) effect: runs
; a two-oscillator warble on the speaker (OUT $FE, toggling
; bit $18) across 16 frames, redrawing the vanishing player
; each frame via teleport_out. Interrupts disabled during FX.
; Out: teleport-out animation drawn and sound played
animate_teleport_out:
	di
	xor a
	ld b,$10
	ld hl,$F1F2   ; warble tuning constant (NOT an address): its
	ld de,$F1F2   ; bytes $F1/$F2 are the two oscillator periods,
	              ; reloaded into d/e via h/l. Memory is never read.

.frame_loop:
	push bc
	ld bc,$0010

.osc_a:
	dec e
	jr nz,.osc_b

	xor $18
/*
	out (BORDER),a
*/
	ld e,l

.osc_b:
	dec d
	jr nz,.warble_next

	xor $18
/*
	out (BORDER),a
*/
	ld d,h

.warble_next:
	djnz .osc_a

	dec c
	jr nz,.osc_a

	push bc
	push hl
	push de
	push af

	call teleport_out

	pop af
	pop de
	pop hl
	pop bc
	pop bc
	djnz .frame_loop

	ei

	ret
