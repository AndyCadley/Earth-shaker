; --- find_attr_de ------------------------------------------
; @done
; Computes the attribute-file ($5800) address of a character
; cell into DE. High byte = high ATTRIB + (B >> 3); low byte =
; ((B AND 7) << 5) + C. Same as find_attr_hl but returns DE.
; In:  B = pixel row, C = column
; Out: DE = attribute address in $5800..$5AFF
; Note: destroys A.
find_attr_de:
	ld a,b
	sra a
	sra a
	sra a
	add a,high ATTRIB
	ld d,a
	ld a,b
	and $07
	rrca
	rrca
	rrca
	add a,c
	ld e,a

	ret
