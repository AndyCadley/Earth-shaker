; --- animate_things ---------------------------------------
; @done
; Advances the animation-frame pointers for all animated
; objects (fire, potion, bubble, wave, gravity, teleport,
; extra-time). For each it starts from the object's base
; colour table and steps forward N frames of $24 bytes,
; where N is COUNTER_4 (most objects), COUNTER_8 (wave) or
; COUNTER_12 (teleport), storing the result in ADDR_*.
; Also advances COUNTER_8 (mod 8) and COUNTER_12 (mod 12).
; In:  COUNTER_4/COUNTER_8/COUNTER_12
; Out: ADDR_FIRE/POTION/BUBBLE/WAVE/GRAVITY/TELEPORT/EXTRATIME
; Note: HL/DE/BC preserved; also calls L9dfc (sprite area)
animate_things:
	push hl
	push de
	push bc

	call L9dfc ; sprite area

	NOP_8

	ld de,$0024

	ld hl,FIRE_COLORED
	ld a,(COUNTER_4)
	or a
	jr z,.fire_done

	ld b,a
.fire_loop:
	add hl,de
	djnz .fire_loop

.fire_done:
	ld (ADDR_FIRE),hl

	ld hl,POTION_COLORED
	ld a,(COUNTER_4)
	or a
	jr z,.potion_done

	ld b,a
.potion_loop:
	add hl,de
	djnz .potion_loop

.potion_done:
	ld (ADDR_POTION),hl

	ld hl,BUBBLE_COLORED
	ld a,(COUNTER_4)
	or a
	jr z,.bubble_done

	ld b,a
.bubble_loop:
	add hl,de
	djnz .bubble_loop

.bubble_done:
	ld (ADDR_BUBBLE),hl

	ld a,(COUNTER_8)
	inc a
	and $07
	ld (COUNTER_8),a

	ld hl,WAVE1_COLORED
	ld a,(COUNTER_8)
	or a
	jr z,.wave_done

	ld b,a
.wave_loop:
	add hl,de
	djnz .wave_loop

.wave_done:
	ld (ADDR_WAVE),hl

	ld hl,GRAVITY_COLORED
	ld a,(COUNTER_4)
	or a
	jr z,.gravity_done

	ld b,a
.gravity_loop:
	add hl,de
	djnz .gravity_loop

.gravity_done:
	ld (ADDR_GRAVITY),hl

	ld a,(COUNTER_12)
	inc a
	cp $0C
	jr nz,.c12_store

	xor a
.c12_store:
	ld (COUNTER_12),a

	ld hl,TELEPORT1_COLORED
	ld a,(COUNTER_12)
	or a
	jr z,.teleport_done

	ld b,a
.teleport_loop:
	add hl,de
	djnz .teleport_loop

.teleport_done:
	ld (ADDR_TELEPORT),hl

	ld hl,EXTRATIME_COLORED
	ld a,(COUNTER_4)
	or a
	jr z,.extratime_done

	ld b,a
.extratime_loop:
	add hl,de
	djnz .extratime_loop

.extratime_done:
	ld (ADDR_EXTRATIME),hl

	pop bc
	pop de
	pop hl

	ret
