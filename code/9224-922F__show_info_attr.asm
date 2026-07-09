; --- show_info_attr ---------------------------------------
; @done
; Copies the 64-byte INFOLINE_ATTRIB block into the attribute
; file at ATTRIB+$2C0, colouring the bottom info line.
; Out: info-line attributes refreshed
show_info_attr:
	ld de,ATTRIB+$2C0
	ld bc,$0040
	ld hl,INFOLINE_ATTRIB
	ldir

	ret
