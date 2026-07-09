	include "earth_constants.asm"
	include "earth_macro.asm"

	include "data/6D42-6EF3__scroller.asm"
; MUSIC_WELLDONE - level-complete tune (play_welldone_music)
MUSIC_WELLDONE:
	incbin "data/6EF4-72FD__music_welldone.bin"


	DB $FF,$FF


	include "data/7300-75FF__attrib_teleport.asm"
	include "data/7600-7EFF__attrib_teleport_frames.asm"

			include "code/7F00-7F5F__enter_hiscore_name.asm"
			include "code/7F60-7F79__score_beats_rank.asm"
			include "code/7F7A-7FF2__check_and_enter_hiscore.asm"
	include "code/7FF3-7FF9__gameover_and_hiscore.asm"


unused_7FFA:
	DB $00
fire_beep_timer:
	DB $00
monitor_hit:
	DB $00
IS_PLAYER_KILLED:
	DB $00
object_moved:
	DB $00
boulder_fell
	DB $00


	include "data/8000-803F__colored_sprites.asm"

	include "code/8040-8058__show_spritecell.asm"
	include "code/8059-8074__draw_map_picture.asm"


; run one normal-gravity frame (a=0 → clear flags, then fall)
do_gravity_frame:
	xor a
	jp clear_flags_and_fall


	include "code/8079-80DA__update_falling_objects.asm"
	include "code/80DB-8116__fall_object.asm"
	include "code/8117-8155__roll_object.asm"
	include "code/8156-8179__play_gravity.asm"
	include "code/817A-81A6__remove_waves.asm"


; Unused
unused_81A7:
	DB $00,$00,$00,$00,$00


	include "code/81AC-81B8__validate_unpacked.asm"
	include "code/81B9-81CB__find_attr_hl.asm"
	include "code/81CC-81E6__draw_map_colors.asm"
	include "code/81E7-820F__animate_exit_flash.asm"
	include "code/8210-8219__draw_map_only.asm"
	include "code/821A-8227__clear_vars_and_level.asm"
	include "code/8228-8233__sfx_rumble.asm"


	; unused
unused_8234:
	pop hl
	dec hl
	ld a,4
	cp h
	jr nz,sfx_rumble.play+2
	ret


	include "code/823C-824F__play_xxx_beep.asm"


run_impact_sound:
	jp run_impact_sound_hi


	include "code/8253-8263__play_land_if_flagged.asm"


	; unused
unused_8264:
	DB $C9


	include "code/8265-8277__find_attr_de.asm"


; Unused
unused_8278:
	DS $3E


	include "code/82B6-82E5__unpack_level.asm"
	include "code/82E6-82F8__set_variables.asm"
	include "code/82F9-8314__play_bleep.asm"
	include "code/8315-8329__increase_score.asm"
	include "code/832A-8341__print_number.asm"
	include "code/8342-834E__print_scoreinfo.asm"
	include "code/834F-8369__print_string.asm"
	include "code/836A-8375__print_info_line.asm"
	include "code/8376-8381__score_crystal.asm"
	include "code/8382-838D__player_to_map.asm"
			include "code/838E-8393__init_player_animation.asm"
	include "code/8394-83C2__collect_crystal.asm"
	include "code/83C3-8436__is_left_pressed.asm"
	include "code/8437-84AC__is_right_pressed.asm"
	include "code/84AD-84F8__is_up_pressed.asm"
	include "code/84F9-8547__is_down_pressed.asm"
	include "code/8548-8555__play_walk_beep.asm"
	include "code/8556-8594__check_movement.asm"
	include "code/8595-85AC__crystal_collected.asm"
	include "code/85AD-85CE__print_info_numbers.asm"
	include "code/85CF-85D5__game_init.asm"
	include "code/85D6-85F0__level_init.asm"
	include "code/85F1-860D__prepare_game.asm"
	include "code/860E-861E__fade_attributes.asm"
	include "code/861F-862D__clear_bitmap.asm"
	include "code/862E-8642__play_ouch.asm"

	; unused
unused_8643:
	DB $C9,$00,$00,$00,$00,$00,$00,$00
	DB $00,$E8,$1D,$7B,$FE,$01,$20,$DD
	DB $C9


	include "code/8654-8670__init_timeline.asm"


; Unused
unused_8671:
	DS $16


	include "code/8687-8690__reset_level_state.asm"
	include "code/8691-86AC__decrease_timeline.asm"
	include "code/86AD-86D2__play_failed_beep.asm"


; Unused
unused_86D3:
	DS $0B


	include "code/86DE-8701__check_timeout.asm"
	include "code/8702-871B__time_to_score.asm"
	include "code/871C-872A__play_scoretime.asm"


; Unused
unused_872B:
	DB $00,$00


	include "code/872D-8758__check_quit_screen.asm"
	include "code/8759-876A__is_fire_pressed.asm"
	include "code/876B-87C2__is_2left_pressed.asm"
	include "code/87C3-881C__is_2right_pressed.asm"
	include "code/881D-8848__is_2up_pressed.asm"
	include "code/8849-8877__is_2down_pressed.asm"
	include "code/8878-8884__check_pressed_dir.asm"
	include "code/8885-88CD__process_level.asm"
	include "code/88CE-895C__muz_player.asm"
	include "code/895D-895F__choose_level_music.asm"
	include "code/8960-8963__play_music_wrapper.asm"
	include "code/8964-8978__row_to_screen.asm"
	include "code/8979-89A6__draw_menu_pic.asm"
	include "code/89A7-89E9__level_intro.asm"
	include "code/89EA-89F3__do_one_level.asm"
	include "code/89F4-8A34__play_a_level.asm"
	include "code/8A35-8A3B__play_main_note.asm"
	include "code/8A3C-8A73__print_main_menu.asm"
	include "code/8A74-8A82__colorize_string.asm"
	include "code/8A83-8AAB__color_menu_text.asm"
	include "code/8AAC-8AC7__scroll_scroller_left.asm"
	include "code/8AC8-8AEA__show_main_menu.asm"
	include "code/8AEB-8B1F__scroller.asm"
	include "code/8B20-8B57__main_menu_loop.asm"


unused_8B58:
	DB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00


	include "code/8B65-8B74__check_menu_quit.asm"


	DB $00,$00,$00


			include "code/8B78-8B7E__play_gameover_music.asm"
	include "code/8B7F-8BD4__print_game_over.asm"
	include "code/8BD5-8BE4__show_gameover.asm"
	include "code/8BE5-8BEB__play_until_gameover.asm"
	include "code/8BEC-8C0D__show_lvl_intro.asm"
	include "code/8C0E-8C1C__pause_and_row_to_screen.asm"
	include "code/8C1D-8C2F__scan_keyboard.asm"
	include "code/8C30-8D45__redefine_keys.asm"
	include "code/8D46-8D5C__animate_objects.asm"

	include "txt/8D5D-8D65__hi_scores.asm"

	include "code/8D66-8D6C__find_spritedata.asm"
	include "code/8D6D-8D74__write_two_cells.asm"
	include "code/8D75-8DA5__level_to_screen.asm"
	include "code/8DA6-8DE2__calc_view_offset.asm"
	include "code/8DE3-8DFE__scroll_screen_columns.asm"
	include "code/8DFF-8E17__print_enter_pass.asm"
	include "code/8E18-8E2C__keypress_beep.asm"
	include "code/8E2D-8E90__enter_password.asm"
	include "code/8E91-8EB5__check_password.asm"
	include "code/8EB6-8ED1__color_cycle_line.asm"
	include "code/8ED2-8EE3__animate_attrs.asm"
	include "code/8EE4-8F07__password_accepted_fx.asm"


just_a_ret:
	ret


unused_8F09:
		DB $1E


	include "code/8F0A-8F28__blink_string.asm"
	include "code/8F29-8F5F__password_to_level.asm"
	include "code/8F60-900A__colored_sprite.asm"
	include "code/900B-903E__animate_player.asm"
	include "code/903F-9051__show_killed_player.asm"
	include "code/9052-905A__reset_counter4.asm"
	include "code/905B-9071__do_exit_flash.asm"
	include "code/9072-9090__play_open_door.asm"
	include "code/9091-909F__show_menu_pic.asm"
	include "code/90A0-90B1__play_screech.asm"
	include "code/90B2-914B__animate_things.asm"
	include "code/914C-915E__hit_wave.asm"
	include "code/915F-91AD__up_object_dispatch.asm"
	include "code/91AE-91B5__kill_player.asm"


unused_91B6:
	DB $C3,$E6,$84


	include "code/91B9-91C0__reset_counters.asm"
	include "code/91C1-91C8__play_gamma.asm"
	include "code/91C9-91DA__increase_lives.asm"
	include "code/91DB-91F6__increase_timeline.asm"
	include "code/91F7-9223__add_time_units.asm"
	include "code/9224-922F__show_info_attr.asm"
	include "code/9230-926D__teleport_in_out.asm"
	include "code/926E-92B3__teleport_up.asm"
	include "code/92B4-92C3__high_beep_a.asm"
	include "code/92C4-92D3__high_beep_b.asm"
	include "code/92D4-9304__show_level_info.asm"
	include "code/9305-9312__set_spr_colors.asm"
	include "code/9313-9345__load_level.asm"
	include "code/9346-934E__fade_set_exit_color.asm"
	include "code/934F-9377__hit_bubble_up.asm"
	include "code/9378-937D__explode_and_score.asm"
	include "code/937E-93A4__animate_level_tiles.asm"
	include "code/93A5-93B5__check_level_quit.asm"
	include "code/93B6-93C1__award_100_screech.asm"

; Unused
unused_93C2:
	DB $00,$00,$00,$00,$00


	include "code/93C7-93CD__up_object_guard.asm"
			include "code/93CE-940F__check_move_to.asm"
	include "code/9410-9413__run_move_handler.asm"
	include "code/9414-941E__check_up_object.asm"
	include "code/941F-9464__teleport_down.asm"
	include "code/9465-946A__drink_bottle.asm"
	include "code/946B-9493__hit_bubble_down.asm"
	include "code/9494-94D5__check_right_object.asm"
	include "code/94D6-9517__check_left_object.asm"
	include "code/9518-955D__teleport_right.asm"
	include "code/955E-95A3__teleport_left.asm"
	include "code/95A4-95D4__hit_bubble_right.asm"
	include "code/95D5-9605__hit_bubble_left.asm"
	include "code/9606-9620__collect_object.asm"
	include "code/9621-964D__push_object_left.asm"
	include "code/964E-967A__push_object_right.asm"
	include "code/967B-96A7__push_object_up.asm"
	include "code/96A8-96D4__push_object_down.asm"


; Unused
unused_96D5:
	DS $2B


	include "data/9700-997F__passwords_table.asm"

	include "code/9980-999F__bubble_clear_right.asm"
	include "code/99A0-99BF__bubble_clear_left.asm"


; Unused
unused_99C0:
	DS $40

	include "data/9A00-9A77__map_sprites.asm"


unused_9A78:
	DB $2A,$AA,$EE,$7C,$7D,$7A,$BA,$96

MAP_TILE_COLORS:
	DB $40,$43,$46,$47
MAP_TILE_COLORS_ROW2:
	DB $47,$42,$41,$47
	DB $42,$43,$45,$45,$46,$47,$44,$47
	DB $CD,$59,$80,$CD,$CC,$81,$C9,$21

	DB $90,$9A,$11,$78,$8D,$01,$07,$00
	DB $ED,$B0,$C3,$20,$8B
fall_cushion:
	DB $00


	include "code/9AA6-9ABB__fall_or_roll.asm"
	include "code/9ABC-9ACB__crush_player.asm"

; Unused
unused_9ACC:
	DS $1C


	include "txt/9AE8-9B07__enter_password.asm"

	include "data/9B08-A5FF__sprites_zigzag.asm"

			include "code/A600-A614__init_colors.asm"
	include "code/A615-A61B__play_welldone_music.asm"
	include "code/A61C-A63D__congrats_pic.asm"
	include "code/A63E-A64A__arm_null_move.asm"
	include "code/A64B-A654__reset_exit_and_counter.asm"
	include "code/A655-A6BA__update_rising_objects.asm"
	include "code/A6BB-A712__rise_or_roll.asm"
	include "code/A713-A74A__play_note.asm"
	include "code/A74B-A772__play_selected.asm"
	include "code/A773-A791__tick_boulder_fire_beep.asm"
	include "code/A792-A79F__reset_exit_state.asm"
	include "code/A7A0-A7C6__activate_antigrav.asm"


; ANTIGRAV object handler: start antigravity, then finish the move
use_antigrav:
	call activate_antigrav
	jp run_move_handler


	include "code/A7CD-A814__gravity_tick.asm"
	include "code/A815-A86D__congratulations.asm"
	include "code/A86E-A8BE__colorize_congra.asm"
	include "code/A8BF-A8D4__show_congratulations.asm"
			include "code/A8D5-A8DF__loop_score_inc.asm"
			include "code/A8E0-A8F1__music_score.asm"


	DB $00,$00,$00,$00,$00,$00
	DB $00,$00,$00,$00,$00,$00,$00,$00


	include "data/A900-A977__keyboard.asm"

	include "txt/A978-A9D6__controls.asm"

	include "code/A9D7-A9FA__score_from.asm"


unused_A9FB:
	DB $00,$00,$00,$00,$00


; MUSIC_GAMEOVER - game-over tune (play_gameover_music)
MUSIC_GAMEOVER:
	incbin "data/AA00-AA4D__music_gameover.bin"

	include "txt/AA4E-AA71__level_end.asm"


EMPTYSPRITE_COLORED:
	DS 4 + 8*4

	DS $60

unused_AAF6:
	DM "1 ..... ST"


	include "txt/AB00-AC5E__main_menu.asm"

; MUSIC_GAMMA - gamma / antigrav SFX tune (play_gamma)
MUSIC_GAMMA:
	incbin "data/AC5F-ACFF__music_gamma.bin"
; MUSIC_MAIN - title / menu tune (play_main_note)
MUSIC_MAIN:
	incbin "data/AD00-B26B__music_main.bin"
MAIN_MUSIC_END EQU $-3


	include "code/B26C-B2C8__hiscores_table.asm"
	include "code/B2C9-B2E3__clear_screen_part.asm"
	include "code/B2E4-B2F8__scroller_and_main.asm"


unused_B2F9:
	DB $00,$00,$00,$00,$00,$00,$00


; MAINMENU_PIC - menu bitmap, native screen top third (edit via tools/menu_pic)
MAINMENU_PIC:
	incbin "data/B300-BAFF__mainmenu_pic.bin"

	include "txt/BB00-BB15__status.asm"


unused_BB16:
	DS 106,0


; LEVEL_MUSIC_A - level-A in-game tune (LEVEL_MUSIC_PTRS)
LEVEL_MUSIC_A:
	incbin "data/BB80-BBFB__music_levels_a.bin"

	DB $00,$00,$00,$00,$04,$00,$03,$C7
	DB $03,$90,$03,$5D,$03,$2D,$02,$FF
	DB $02,$D4,$02,$AB,$02,$85,$02,$61
	DB $02,$3F,$02,$1E,$02,$00,$01,$E3
	DB $01,$C8,$01,$AF,$01,$96,$01,$80
	DB $01,$6A,$01,$56,$01,$43,$01,$30
	DB $01,$1F,$01,$0F,$01,$00,$00,$F2
	DB $00,$E4,$00,$D7,$00,$CB,$00,$C0
	DB $00,$B5,$00,$AB,$00,$A1,$00,$98
	DB $00,$90,$00,$88,$00,$80,$00,$79
	DB $00,$72,$00,$6C,$00,$66,$00,$60
	DB $00,$5B,$00,$55,$00,$51,$00,$4C
	DB $00,$48,$00,$44,$00,$40,$00,$3C
	DB $00,$39,$00,$36,$00,$33,$00,$30
	DB $00,$2D,$00,$2B,$00,$28,$00,$26
	DB $00,$24,$00,$22,$00,$20,$00,$1E
	DB $00,$1D,$00,$1B,$00,$19,$00,$18
	DB $00,$17,$00,$15,$00,$14,$00,$13
	DB $00,$12,$00,$11,$00,$10

	include "data/BC92-BCD1__infoline_attrib.asm"

	DB $00,$00,$00,$00,$00,$00,$00,$00
	DB $00,$00,$00,$00,$00,$00


	include "txt/BCE0-BCFF__status_line.asm"


FONT_start EQU $-$100
; standard 768-byte 8x8 ZX font, char $20-$7F (editable in a font editor)
	incbin "data/BD00-BFFF__font.bin"
ARROW_UP   equ FONT_start+$318 ; glyph $63, blitted by the antigrav HUD
ARROW_DOWN equ FONT_start+$320 ; glyph $64
	include "data/C000-E73F__levels.asm"

	include "code/E740-E77B__play_falling_beep.asm"
	include "code/E77C-E78B__play_rumble.asm"
	include "code/E78C-E7A7__flag_boulder_fall.asm"

; Unused
boulder_impact:
	DB $00


	include "code/E7A9-E7E4__play_land_sfx.asm"


run_impact_sound_hi:
	jp play_impact_sound


unused_E7E8:
	DB $B7,$28,$04,$CD,$28,$82,$C9,$3A
	DB $FF,$7F,$C3,$53,$82


	include "code/E7F5-E7FD__clear_flags_and_fall.asm"
	include "code/E7FE-E81E__play_dig_sound.asm"
	include "code/E81F-E82D__try_push_boulder.asm"


boulder_pushed:
	DB $00


	include "code/E82F-E839__clear_move_flags.asm"
	include "code/E83A-E84F__play_impact_sound.asm"
	include "code/E850-E856__clear_fall_flags.asm"


IS_WALKING:
	DB $00


	include "code/E858-E85F__stop_walking.asm"
	include "code/E860-E868__walking_sound.asm"
	include "code/E869-E87A__check_walk_tile.asm"
	include "code/E87B-E8AD__animate_teleport_in.asm"
	include "code/E8AE-E8E0__animate_teleport_out.asm"
	include "code/E8E1-E8E7__play_map_music.asm"

; MUSIC_MAP - level-map screen tune (play_map_music)
MUSIC_MAP:
	incbin "data/E8E8-E9AD__music_map.bin"

	include "code/E9AE-E9BC__draw_map_cell.asm"


	DB $00,$00,$00


	include "data/E9C0-E9FF__sprites_border.asm"

	include "code/EA00-EA7F__draw_border.asm"
	include "code/EA80-EA95__show_level_map.asm"
	include "code/EA96-EAB2__check_map_show.asm"
	include "code/EAB3-EAC2__color_map_cell.asm"


	DB $C9


	include "code/EAC4-EC94__joy_keyboard_procs.asm"

	include "txt/EC95-ECC4__joy_keyboard_control.asm"


	include "code/ECC5-ECDB__print_menu_controls.asm"
	include "code/ECDC-ECE2__fade_and_restore_keys.asm"
	include "code/ECE3-ED0B__check_menu_keys.asm"

; THEME_SPRITES_1 - theme sprite set 1 (earth_sprite_ptr/GFX_SET)
THEME_SPRITES_1:
	incbin "data/ED0C-EE23__theme_sprites_1.bin"


LEVEL_MUSIC_PTRS:
	DW LEVEL_MUSIC_A
	DW LEVEL_MUSIC_B
	DW LEVEL_MUSIC_C
	DW LEVEL_MUSIC_D
	DW LEVEL_MUSIC_E
	DW LEVEL_MUSIC_F
	DW LEVEL_MUSIC_G
	DW LEVEL_MUSIC_H


	include "code/EE34-EE49__choose_music.asm"

; THEME_SPRITES_2 - theme sprite set 2
THEME_SPRITES_2:
	incbin "data/EE49-F01F__theme_sprites_2.bin"
	include "data/F020-F0FF__main_sprites.asm"
; per-level in-game tunes B-H (one .bin each, so a tune can be
; moved independently). Memory order is B,H,C,D,G,E,F.
LEVEL_MUSIC_B:
	incbin "data/F100-F151__level_music_b.bin"
LEVEL_MUSIC_H:
	incbin "data/F152-F1CF__level_music_h.bin"
LEVEL_MUSIC_C:
	incbin "data/F1D0-F211__level_music_c.bin"
LEVEL_MUSIC_D:
	incbin "data/F212-F297__level_music_d.bin"
LEVEL_MUSIC_G:
	incbin "data/F298-F301__level_music_g.bin"
LEVEL_MUSIC_E:
	incbin "data/F302-F397__level_music_e.bin"
LEVEL_MUSIC_F:
	incbin "data/F398-F49D__level_music_f.bin"
; THEME_SPRITES_3 - theme sprite set 3 (tail $FAE0-$FB6F = runtime sprite buffer)
THEME_SPRITES_3:
	incbin "data/F49E-FB6F__theme_sprites_3.bin"

	include "code/FB70-FB80__set_colored_sprites_ptr.asm"
	include "code/FB81-FB9F__graphics_init.asm"


THEME_SPRITE_FBA0:
	DB $42,$02,$02,$42,$77,$77,$F8,$F8
	DB $77,$77,$8F,$8F,$57,$57,$A8,$A8
	DB $57,$57,$8F,$8F,$77,$77,$F8,$F8
	DB $75,$75,$8A,$8A,$75,$75,$F8,$F8
	DB $77,$77,$8F,$8F,$42,$02,$02,$42
	DB $6D,$B6,$B6,$6E,$76,$B6,$BE,$B6
	DB $CE,$5D,$83,$DD,$DD,$FD,$7E,$DA
	DB $DD,$86,$DE,$2E,$C6,$E4,$7B,$FE
	DB $3D,$BF,$CE,$43,$77,$F0,$36,$B6
	DB $00,$00,$00,$00,$00,$00,$00,$00
	DB $00,$00,$00,$00,$00,$00,$00,$00
	DB $00,$00,$00,$00,$00,$00,$00,$00


; MENU_PIC_ATTR - top-8-rows attributes for MAINMENU_PIC
MENU_PIC_ATTR:
	incbin "data/FC00-FCFF__menu_pic_attr.bin"

	include "txt/FD00-FD13__entered_pass.asm"
	include "txt/FD14-FD67__hi_scores.asm"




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




































