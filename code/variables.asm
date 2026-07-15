BANK 9
ORG #5000
NOCODE

;Lfd68:
	DB 0
	DB 0
	DB 0
	DB 0
	DB 0
	DB 0
	DB 0
	DB 0
view_offset:
	DW 0
COUNTER_4:
	DB 0
COUNTER_8:
	DB 6
COUNTER_12:
	DB 9
	DB 0
	DB 0
	DB 0
	DB 0
	DB 0
VARIABLES:
	DB 0
	DB 0
TIME_TICKER:
	DB 0
PLAYER_ALIVE:
	DB 0
level_tens:
	DB 0
LEVEL_NO:
	DB 0
KEY_PRESSED:
	DB 0
	DB 0
; tens digit of the 2-digit CRYSTALS_GOT display (the pair
; $FD82/83; print_number reads downward from CRYSTALS_GOT so
; $FD82 is the high digit). Cleared with CRYSTALS_GOT as a word
; by prepare_game.
crystals_got_tens:
	DB 0
CRYSTALS_GOT:
	DB 0
EXIT_STATUS:
	DB 0
EXIT_FLASH:
	DB 0
				; if value > 0 then
				;    skip to next level
PLAYER_SPRITE:
	DB 0
move_handler:
	DW 0
bubble_src:
	DW 0
antigrav_disp_hi:
	DB 0
antigrav_disp:
	DB 0
antigrav_timer:
	DB 0
exit_flash_dir:
	DB 1
EXIT_COLORFLASH:
	DB 0
; set to $63 (99) by set_variables at new-game start; never read
; during gameplay (RZX watch: 0 accesses over 8000 frames) ->
; vestigial / purpose unclear.
unused_FD90:
	DB $63
CURRENT_LEVEL:
	DB 1
DONE_CRYSTALS:
	DB 0
LIVES:
	DB 4
final_score:
	DB 0
score_hi:
	DB 0
	DB 0
	DB 0
	DB 0

SCORE:
	DB 0
CRYSTALS_COUNT:
	DB 0

CRYSTAL_PRICE:
	DB 0
PLAYER_COORDS:
	DB 0
player_coords_hi:
	DB 0
	DB 0
CRYSTALS_DIGITS:
	DB 0
earth_sprite_ptr:
	DW 0
GFX_SET:
	DW 0
COLOR_EXIT:
	DB 0
COLOR_BOULDER:
	DB 0
COLOR_BRICKS:
	DB 0
COLOR_EARTH:
	DB 0

UNPACKED_LEVEL:
	DS 77*8-1-16,0

	DB $00

CODE
