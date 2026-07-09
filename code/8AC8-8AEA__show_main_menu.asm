; --- show_main_menu ---------------------------------------
; @done
; Builds the main menu screen: clears the display bitmap
; ($4000) to black and the attributes to bright white on
; black, then prints and colours the menu text and draws the
; menu picture.
; Out: full menu screen rendered
show_main_menu:
	ld hl,SCREEN
	ld de,SCREEN+1
	ld bc,LEN_SCR
	ld (hl),COLOR.BLACK + PAPER.BLACK
	ldir ; clear screen bitmap (hl now = ATTRIB)

	ld bc,ATTRIB_LEN-1
	ld (hl),COLOR.WHITE + PAPER.BLACK + COLOR.BRIGHT ; $47
	ldir ; clear screen attributes

	ld hl,ATTRIB+ATTRIB_LEN-1
	ld (hl),0

	call print_main_menu
	call color_menu_text
	call show_menu_pic

	ret
