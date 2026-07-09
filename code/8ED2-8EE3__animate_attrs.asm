; --- animate_attrs ----------------------------------------
; @done
; Rotates one row of attribute cells left by one: saves the
; first cell (ATTRIB+$86), shifts the 19 following cells down one
; address, and wraps the saved value into the last cell
; ($5899) - a colour-cycling marquee effect.
; Out: attribute row ATTRIB+$86..$5899 rotated left
animate_attrs:
	ld a,(ATTRIB+$86)
	ld hl,ATTRIB+$87
	ld de,ATTRIB+$86
	ld bc,$13
	ldir

	ld ($5899),a

	ret
