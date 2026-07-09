; --- fade_attributes ---------------------------------------
; @done
; Fills the whole attribute area with $47 (bright white ink
; on black paper), then runs the column-scroll screen effect.
; Note: despite the name it resets colours to a flat value
;       before scrolling, rather than fading gradually.
fade_attributes:
	ld hl,ATTRIB
	ld de,ATTRIB+1
	ld bc,ATTRIB_LEN-1
	ld (hl),$47
	ldir
	call scroll_screen_columns

	ret
