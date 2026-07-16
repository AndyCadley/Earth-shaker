; --- show_menu_pic ----------------------------------------
; @done
; Draws the menu picture bitmap (draw_menu_pic) then copies
; its 256 attribute bytes (MENU_PIC_ATTR) into the attribute
; area ATTRIB, colouring the menu screen.
; Out: menu bitmap + colours displayed
show_menu_pic:
	call draw_menu_pic
/*
	ld hl,MENU_PIC_ATTR
	ld de,ATTRIB
	ld bc,$100
	ldir
*/
	ret
