; --- fade_and_restore_keys ----------------------------------
; @done
; Fade the screen attributes out and restore the key table.
; Used when leaving the redefine-keys screen.
fade_and_restore_keys:
	call fade_attributes
	call restore_keys
	ret
