; ZX-M8XXX helpers
; @main
; @entry GAME_START
; @define DISPLAYLEVELS
; @define INFINITE_MAPS

	device zxspectrum48

STARTBLOCK		EQU $6D42

INIT_LIVES		EQU 5
ADDITIONAL_TIME	EQU $20
TIME_SPEED		EQU $40


L5800	EQU $5800

	org STARTBLOCK
	include "earth_rzx.asm"
	
	savebin "recompile/earth.bin",STARTBLOCK,$FFFF-STARTBLOCK+1	; md5 check: a00e0680df845e1b1c142f58eded96f6
	savesna "recompile/earth.sna",GAME_START			; md5 check: ce73602aaf491cce07350c6a991d000c
