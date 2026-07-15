; --- animate_teleport_in ----------------------------------
; @done
; Plays the player-materialise (teleport-in) effect: runs a
; two-oscillator warble on the speaker (OUT $FE, toggling bit
; $18) across 16 frames, redrawing the appearing player each
; frame via teleport_in. Interrupts disabled during the FX.
; Out: teleport-in animation drawn and sound played
animate_teleport_in:
	di
	xor a
	ld b,$10
	ld hl,$00FF
	ld de,$00FF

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

	call teleport_in

	pop af
	pop de
	pop hl
	pop bc
	pop bc
	djnz .frame_loop

	ei

	ret
