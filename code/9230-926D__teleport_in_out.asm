; --- teleport_in ------------------------------------------
; @done
; Animates the teleport colour effect one frame "inward".
; Advances COUNTER_4 (mod 4), steps the ATTRIB_TELEPORT base
; forward by that frame ($300 bytes each) and copies $300
; attribute bytes into the attribute file at $5800.
; In:  COUNTER_4
; Out: $5800 attributes = next teleport frame; COUNTER_4 += 1
teleport_in:
	ld hl,ATTRIB_TELEPORT
	ld de,ATTRIB_LEN
	ld a,(COUNTER_4)
	inc a
	and $03
	ld (COUNTER_4),a
	or a
	jr z,teleport_in_ldir

	ld b,a
loop_inc:
	add hl,de
	djnz loop_inc

teleport_in_ldir:
	ld de,ATTRIB
	ld bc,ATTRIB_LEN
	ldir

	ret


; --- teleport_out -----------------------------------------
; @done
; Animates the teleport colour effect one frame "outward" -
; as teleport_in but counts COUNTER_4 down (mod 4), so the
; teleport frames play in reverse.
; In:  COUNTER_4
; Out: $5800 attributes = previous teleport frame; COUNTER_4 -= 1
teleport_out:
	ld hl,ATTRIB_TELEPORT
	ld de,ATTRIB_LEN
	ld a,(COUNTER_4)
	dec a
	and $03
	ld (COUNTER_4),a
	or a
	jr z,teleport_out_ldir

	ld b,a
loop_dec:
	add hl,de
	djnz loop_dec

teleport_out_ldir:
	ld de,ATTRIB
	ld bc,ATTRIB_LEN
	ldir

	ret
