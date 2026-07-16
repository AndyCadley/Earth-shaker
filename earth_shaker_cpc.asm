BUILDCPR

BANK 0

ROM_ENABLE EQU 0
ROM_DISABLE EQU 1

macro RMR lower_rom_enable, upper_rom_enable, mode
    ld bc, #7f80 | (%100 * {lower_rom_enable}) | (%1000 * {upper_rom_enable}) | {mode}
    out (c),c
mend

macro RMR2 asic_enable, lower_rom_number, bank_number
    ld bc,#7fa0 | (%11000 * {asic_enable}) | (8 * {bank_number}) | {lower_rom_number}  
    out (c),c
endm

macro UPPER_ROM cart_rom
    ld bc, #df00 | 128 | {cart_rom}
    out (c),c
endm

di

; set up interrupt mode
im 1
ld sp,#6000

init_sequence

call reset_cpc
call copy_from_ROM

RMR ROM_ENABLE,ROM_DISABLE,2
jp GAME_START

ALIGN #38

interrupt_handler
ei
ret

testcode
    call clear_screen
	ld hl,str_startgame ; "1 ..... START GAME"
	ld d,$12
	ld bc,$1700
	call print_string
.loop
    call scroller
    jp .loop

BEEPER
ret

copy_from_ROM

RMR ROM_ENABLE,ROM_ENABLE,0
UPPER_ROM 1
ld hl,#c000
ld de,#6000
ld bc,#2000
ldir
UPPER_ROM 2
ld hl,#c000
ld de,#8000
ld bc,#4000
ldir
UPPER_ROM 3
ld hl,#c000
ld de,#c000
ld bc,#4000
ldir
RMR ROM_ENABLE,ROM_DISABLE,0

ret

reset_cpc

; preset PPI
ld bc,#F782 : out (c),c
ld b,#F4 : out (c),0
ld b,#F6 : out (c),0

; Lower ROM Enabled, Upper ROM Disabled, Mode 0
;ld bc,#7f80 | %1000 | 0 : out (c),c
RMR ROM_ENABLE,ROM_DISABLE,0

; setup a screen (not the one when prompt Basic on CPC...)
ld bc,#BC00 : out (c),c : ld bc,#BD00+63 : out (c),c
ld bc,#BC01 : out (c),c : ld bc,#BD00+40 : out (c),c
ld bc,#BC02 : out (c),c : ld bc,#BD00+46 : out (c),c
ld bc,#BC03 : out (c),c : ld bc,#BD8E    : out (c),c
ld bc,#BC04 : out (c),c : ld bc,#BD00+38 : out (c),c
ld bc,#BC05 : out (c),c : ld bc,#BD00+00 : out (c),c
ld bc,#BC06 : out (c),c : ld bc,#BD00+25 : out (c),c
ld bc,#BC07 : out (c),c : ld bc,#BD00+30 : out (c),c
ld bc,#BC08 : out (c),c : ld bc,#BD00+00 : out (c),c
ld bc,#BC09 : out (c),c : ld bc,#BD00+7  : out (c),c
ld bc,#BC0C : out (c),c : ld bc,#BD00    : out (c),c
ld bc,#BC0D : out (c),c : ld bc,#BD00    : out (c),c

; unlock asic
ld bc,#bc11
ld hl,asic_unlock_sequence
.unlock_asic
inc b
outi
dec c
jr nz,.unlock_asic


RMR2 1, 0, 0

ld hl, zx_palette
ld de, #6400
ld a,#77
ld bc,32
ld (hl),a
ldir

ld hl,#6420
ld a,#ff
ld (hl),a

RMR2 0,0,0

ret

clear_screen
ld hl,SCREEN
ld bc,SCREEN_LEN
ld d,0
.loop
ld (hl),d
inc hl
dec bc
ld a,b
or c
jp nz, .loop

ret


asic_unlock_sequence defb #ff,#00,#ff,#77,#b3,#51,#a8,#d4,#62,#39,#9c,#46,#2b,#15,#8a,#cd,#ee
zx_palette defb #00,#00,#ff,#ff,#70,#00,#77,#00,#00,#07,#07,#07,#70,#07,#77,#07
defb #55,#55,#0f,#00,#f0,#00,#ff,#00,#00,#0f,#0f,#0f,#f0,#0f,#ff,#0f

include "code/variables.asm"

BANK 1

STARTBLOCK EQU $6000

INIT_LIVES EQU 5
ADDITIONAL_TIME EQU $20
TIME_SPEED EQU $40



	org STARTBLOCK
	include "earth_rzx.asm"