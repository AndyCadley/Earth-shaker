; --- check_menu_keys --------------------------------------
; @done
; Main-menu option: if key 3 (half-row 5-4-3-2-1) is pressed,
; select keyboard control - plays the confirm sound, installs
; the keyboard handlers and jumps into the game.
; In:  keyboard key 3
; Out: keyboard control installed; jumps to GAME_START
; Note: falls through to check_menu_joy when 3 not pressed
check_menu_keys:
/* TEMP Remove Key Scans
	ld a,KEYS_54321
	out ($FF),a

	in a,(PORT_KEY)
	and $04 ; key 3 (keyboard control)
	jr nz,check_menu_joy
*/
	call play_selected
	call restore_keys

	jp GAME_START

; --- check_menu_joy ---------------------------------------
; @done
; Main-menu option: if key 4 is pressed, select joystick
; control - plays the confirm sound, installs the joystick
; handlers and jumps into the game.
; In:  keyboard key 4
; Out: joystick control installed; jumps to GAME_START
; Note: falls through to check_quit when 4 not pressed
check_menu_joy:
/* TEMP Remove Key Scans
	ld a,KEYS_54321
	out ($FF),a

	in a,(PORT_KEY)
	and $08 ; key 4 (joystick control)
	jr nz,check_quit
*/
	call play_selected
	call restore_joystick

	jp GAME_START

; --- check_quit -------------------------------------------
; @done
; Menu tail: hands off to the quit-check handler.
; Out: jumps to check_menu_quit
check_quit:
	jp check_menu_quit
