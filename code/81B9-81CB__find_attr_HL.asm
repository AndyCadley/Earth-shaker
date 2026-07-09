; --- find_attr_hl ------------------------------------------
; @done
; Computes the attribute-file ($5800) address of a character
; cell into HL. High byte = high ATTRIB + (B >> 3); low byte =
; ((B AND 7) << 5) + C.
; In:  B = pixel row, C = column
; Out: HL = attribute address in $5800..$5AFF
; Note: destroys A.
find_attr_hl:
	ld a,b
	sra a
	sra a
	sra a
	add a,high ATTRIB
	ld h,a
	ld a,b
	and $07
	rrca
	rrca
	rrca
	add a,c
	ld l,a

	ret
