/*
; 000FUDLR Kempston joystick
;     8421 

; --- check_joy_left ---------------------------------------
; @done
; Kempston "left" probe: reads PORT_JOY, masks JOY_LEFT and
; returns if not held (ret z), else falls into the handler.
; Out: returns to caller when left not pressed
; Note: 9-byte relocatable probe (NOP_4 pad) copied into the
;       is_left_pressed dispatch slot by restore_joystick
check_joy_left:
	NOP_4
	in a,(PORT_JOY)
	and JOY_LEFT
	ret z

; --- check_joy_right --------------------------------------
; @done
; Kempston "right" probe: reads PORT_JOY, masks JOY_RIGHT and
; returns if not held (ret z), else falls into the handler.
; Out: returns to caller when right not pressed
; Note: 9-byte relocatable probe copied into is_right_pressed
check_joy_right:
	NOP_4
	in a,(PORT_JOY)
	and JOY_RIGHT
	ret z

; --- check_joy_up -----------------------------------------
; @done
; Kempston "up" probe: reads PORT_JOY, masks JOY_UP and
; returns if not held (ret z), else falls into the handler.
; Out: returns to caller when up not pressed
; Note: 9-byte relocatable probe copied into is_up_pressed
check_joy_up:
	NOP_4
	in a,(PORT_JOY)
	and JOY_UP
	ret z

; --- check_joy_down ---------------------------------------
; @done
; Kempston "down" probe: reads PORT_JOY, masks JOY_DOWN and
; returns if not held (ret z), else falls into the handler.
; Out: returns to caller when down not pressed
; Note: 9-byte relocatable probe copied into is_down_pressed
check_joy_down:
	NOP_4
	in a,(PORT_JOY)
	and JOY_DOWN
	ret z

; --- check_joy_fire ---------------------------------------
; @done
; Kempston "fire" probe: reads PORT_JOY and masks JOY_FIRE.
; Ends with a raw DB $20 (jr nz) so it matches the branch
; front-end of is_fire_pressed rather than a plain ret.
; Out: Z flag reflects fire held; branch taken accordingly
; Note: 9-byte relocatable probe copied into is_fire_pressed
check_joy_fire:
	NOP_4
	in a,(PORT_JOY)
	and JOY_FIRE
	DB $20 ; jr nz,...

	; ----------------------------

; --- check_2joy_left --------------------------------------
; @done
; Player-2 Kempston "left" probe: as check_joy_left but for
; the second player's input slot.
; Out: returns to caller when left not pressed
; Note: 9-byte relocatable probe copied into is_2left_pressed
check_2joy_left:
	NOP_4
	in a,(PORT_JOY)
	and JOY_LEFT
	ret z

; --- check_2joy_right -------------------------------------
; @done
; Player-2 Kempston "right" probe.
; Out: returns to caller when right not pressed
; Note: 9-byte relocatable probe copied into is_2right_pressed
check_2joy_right:
	NOP_4
	in a,(PORT_JOY)
	and JOY_RIGHT
	ret z

; --- check_2joy_up ----------------------------------------
; @done
; Player-2 Kempston "up" probe.
; Out: returns to caller when up not pressed
; Note: 9-byte relocatable probe copied into is_2up_pressed
check_2joy_up:
	NOP_4
	in a,(PORT_JOY)
	and JOY_UP
	ret z

; --- check_2joy_down --------------------------------------
; @done
; Player-2 Kempston "down" probe.
; Out: returns to caller when down not pressed
; Note: 9-byte relocatable probe copied into is_2down_pressed
check_2joy_down:
	NOP_4
	in a,(PORT_JOY)
	and JOY_DOWN
	ret z

	; ----------------------------

; --- check_key_left ---------------------------------------
; @done
; Keyboard "left" probe: selects half-row Y-U-I-O-P via
; OUT ($FF), reads PORT_KEY, masks key O and returns if not
; held (ret nz), else falls into the handler.
; Out: returns to caller when O not pressed
; Note: 9-byte relocatable probe copied into is_left_pressed
check_key_left:
	ld a,KEYS_YUIOP ;$DF
	out ($FF),a
	in a,(PORT_KEY)
	and $02 ; key O
	ret nz

; --- check_key_right --------------------------------------
; @done
; Keyboard "right" probe: half-row Y-U-I-O-P, masks key P;
; returns if not held (ret nz), else falls into the handler.
; Out: returns to caller when P not pressed
; Note: 9-byte relocatable probe copied into is_right_pressed
check_key_right:
	ld a,KEYS_YUIOP ;$DF
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key P
	ret nz

; --- check_key_up -----------------------------------------
; @done
; Keyboard "up" probe: half-row T-R-E-W-Q, masks key Q;
; returns if not held (ret nz), else falls into the handler.
; Out: returns to caller when Q not pressed
; Note: 9-byte relocatable probe copied into is_up_pressed
check_key_up:
	ld a,KEYS_TREWQ ;$FB
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key Q
	ret nz

; --- check_key_down ---------------------------------------
; @done
; Keyboard "down" probe: half-row G-F-D-S-A, masks key A;
; returns if not held (ret nz), else falls into the handler.
; Out: returns to caller when A not pressed
; Note: 9-byte relocatable probe copied into is_down_pressed
check_key_down:
	ld a,KEYS_GFDSA ;$FD
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key A
	ret nz

; --- check_key_fire ---------------------------------------
; @done
; Keyboard "fire" probe: half-row B-N-M-Sym-Space, masks key
; N. Ends with a raw DB $28 (jr z) to match the branch
; front-end of is_fire_pressed rather than a plain ret.
; Out: Z flag reflects N held; branch taken accordingly
; Note: 9-byte relocatable probe copied into is_fire_pressed
check_key_fire:
	ld a,KEYS_BNMss ;$7F
	out ($FF),a
	in a,(PORT_KEY)
	and $04 ; key N
	DB $28 ; jr z, ...

	; ----------------------------

; --- check_2key_left --------------------------------------
; @done
; Player-2 keyboard "left" probe (half-row Y-U-I-O-P, key O).
; Out: returns to caller when O not pressed
; Note: 9-byte relocatable probe copied into is_2left_pressed
check_2key_left:
	ld a,KEYS_YUIOP ;$DF
	out ($FF),a
	in a,(PORT_KEY)
	and $02 ; key O
	ret nz

; --- check_2key_right -------------------------------------
; @done
; Player-2 keyboard "right" probe (half-row Y-U-I-O-P, key P).
; Out: returns to caller when P not pressed
; Note: 9-byte relocatable probe copied into is_2right_pressed
check_2key_right:
	ld a,KEYS_YUIOP ;$DF
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key P
	ret nz

; --- check_2key_up ----------------------------------------
; @done
; Player-2 keyboard "up" probe (half-row T-R-E-W-Q, key Q).
; Out: returns to caller when Q not pressed
; Note: 9-byte relocatable probe copied into is_2up_pressed
check_2key_up:
	ld a,KEYS_TREWQ ;$FB
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key Q
	ret nz

; --- check_2key_down --------------------------------------
; @done
; Player-2 keyboard "down" probe (half-row G-F-D-S-A, key A).
; Out: returns to caller when A not pressed
; Note: 9-byte relocatable probe copied into is_2down_pressed
check_2key_down:
	ld a,KEYS_GFDSA ;$FD
	out ($FF),a
	in a,(PORT_KEY)
	and $01 ; key A
	ret nz

	; ----------------------------

; --- save_keys --------------------------------------------
; @done
; Backs up the currently installed input handlers: copies the
; 9-byte front-ends from the live is_*_pressed slots (both
; players, incl. any redefined keys) into the check_key_*
; template buffers so they can be reinstalled later.
; Out: check_key_* / check_2key_* buffers refreshed
save_keys:
	ld bc,$0009
	ld hl,is_left_pressed
	ld de,check_key_left ; LD DE's can be optimized by removing, all are consequent
	ldir

	ld bc,$0009
	ld hl,is_right_pressed
	ld de,check_key_right
	ldir

	ld bc,$0009
	ld hl,is_up_pressed
	ld de,check_key_up
	ldir

	ld bc,$0009
	ld hl,is_down_pressed
	ld de,check_key_down
	ldir

	ld bc,$0009
	ld hl,is_fire_pressed
	ld de,check_key_fire
	ldir

	ld bc,$0009
	ld hl,is_2left_pressed
	ld de,check_2key_left
	ldir

	ld bc,$0009
	ld hl,is_2right_pressed
	ld de,check_2key_right
	ldir

	ld bc,$0009
	ld hl,is_2up_pressed
	ld de,check_2key_up
	ldir

	ld bc,$0009
	ld hl,is_2down_pressed
	ld de,check_2key_down
	ldir

	ret



; --- restore_keys -----------------------------------------
; @done
; Selects keyboard control: copies the check_key_* /
; check_2key_* probe front-ends into the live is_*_pressed
; dispatch slots for both players.
; Out: keyboard probes installed as the active input handlers
restore_keys:
	ld bc,$0009
	ld de,is_left_pressed
	ld hl,check_key_left ; LD HL's can be optimized by removing, all are consequent
	ldir

	ld bc,$0009
	ld de,is_right_pressed
	ld hl,check_key_right
	ldir

	ld bc,$0009
	ld de,is_up_pressed
	ld hl,check_key_up
	ldir

	ld bc,$0009
	ld de,is_down_pressed
	ld hl,check_key_down
	ldir

	ld bc,$0009
	ld de,is_fire_pressed
	ld hl,check_key_fire
	ldir

	ld bc,$0009
	ld de,is_2left_pressed
	ld hl,check_2key_left
	ldir

	ld bc,$0009
	ld de,is_2right_pressed
	ld hl,check_2key_right
	ldir

	ld bc,$0009
	ld de,is_2up_pressed
	ld hl,check_2key_up
	ldir

	ld bc,$0009
	ld de,is_2down_pressed
	ld hl,check_2key_down
	ldir

	ret




; --- restore_joystick -------------------------------------
; @done
; Selects Kempston joystick control: first calls save_keys to
; preserve the current key config, then copies the
; check_joy_* / check_2joy_* probe front-ends into the live
; is_*_pressed dispatch slots for both players.
; Out: joystick probes installed as the active input handlers
restore_joystick:
	call save_keys
	ld bc,$0009
	ld de,is_left_pressed
	ld hl,check_joy_left ; LD HL's can be optimized by removing, all are consequent
	ldir

	ld bc,$0009
	ld de,is_right_pressed
	ld hl,check_joy_right
	ldir

	ld bc,$0009
	ld de,is_up_pressed
	ld hl,check_joy_up
	ldir

	ld bc,$0009
	ld de,is_down_pressed
	ld hl,check_joy_down
	ldir

	ld bc,$0009
	ld de,is_fire_pressed
	ld hl,check_joy_fire
	ldir

	ld bc,$0009
	ld de,is_2left_pressed
	ld hl,check_2joy_left
	ldir

	ld bc,$0009
	ld de,is_2right_pressed
	ld hl,check_2joy_right
	ldir

	ld bc,$0009
	ld de,is_2up_pressed
	ld hl,check_2joy_up
	ldir

	ld bc,$0009
	ld de,is_2down_pressed
	ld hl,check_2joy_down
	ldir

	ret
*/

; placeholders
restore_keys:
restore_joystick:
ret
