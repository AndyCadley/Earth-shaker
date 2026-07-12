	MACRO COPY_MEM
		ld a,(hl)
		ld (de),a
	ENDM

	MACRO COPY_AND_RIGHT
		COPY_MEM
		inc l
		inc e
	ENDM

	MACRO COPY_AND_DOWN
		COPY_MEM
		inc l
		inc d
	ENDM

	MACRO COPY_AND_LEFT
		COPY_MEM
		inc l
		dec e
	ENDM

; --- colored_sprite ---------------------------------------
; @done
; Draws one 16x16 coloured sprite (a 2x2 character cell tile)
; to the screen: looks up the sprite data pointer from its id,
; writes the four attribute cells, then copies 16 rows of
; pixel data (2 bytes wide) to the screen bitmap, handling the
; character-row / third crossings of the Spectrum layout.
; In:  A = sprite id; B/C = screen cell row/col
; Out: sprite pixels and attributes written to the screen
colored_sprite:
	call find_spritedata

	nop

	ld a,(de)
	ld l,a
	inc de
	ld a,(de)
	ld h,a

	call find_attr_de

	; --------------------------
	COPY_AND_RIGHT ; top left attribute

	COPY_MEM ; top right
	inc l
	set 5,e

	COPY_AND_LEFT ; bottom right

	COPY_MEM ; bottom left
	inc hl
	res 5,e
	ld a,d
	and $03
	rlca
	rlca
	rlca
	or hi(SCREEN)
	ld d,a ; screen address

	REPEAT 3
		COPY_AND_RIGHT
		COPY_AND_DOWN
		COPY_AND_LEFT

		COPY_MEM
		inc hl
		inc d
	REND

	COPY_AND_RIGHT
	COPY_AND_DOWN
	COPY_AND_LEFT

	COPY_MEM
	inc hl

	ld a,d
	sub $07
	ld d,a
	set 5,e

	REPEAT 3
		COPY_AND_RIGHT
		COPY_AND_DOWN
		COPY_AND_LEFT

		COPY_MEM
		inc hl
		inc d
	REND

	COPY_AND_RIGHT
	COPY_AND_DOWN
	COPY_AND_LEFT

	COPY_MEM

	ret
