# Earth Shaker — architecture & memory map

Earth Shaker (Michael Batty, 1990) is a single-load 48K ZX Spectrum
Boulder-Dash-style game. The disassembly is **byte-exact recompilable**:
assemble `earth_rzx_loader.asm` and binary-diff the result against
`disasm/EARTHSHA.bin`.

- **Image:** `$6D42`–`$FFFF` (loads at `STARTBLOCK = $6D42`).
- **Build entry:** `earth_rzx_loader.asm` (`@entry GAME_START`). It sets
  `device`/`org`, includes `earth_rzx.asm`, and `savebin`/`savesna` with
  md5-check comments. **Never assemble `earth_rzx.asm` directly** — it has
  no `org` and uses constants the loader defines.
- `earth_rzx.asm` stitches everything together with `include`s in **address
  order**; code and data are interleaved.
- Verify: `python tools/py_diff_bin.py disasm/EARTHSHA.bin recompile/earth.bin`
  → `NO vital diffs found`.

## Memory map

Code (`code/`) lives roughly `$7F00`–`$FB81`, **interleaved** with the data
blocks below (each `data/`/`txt/` file is named `START-END__name`).

| Range | Contents |
|-------|----------|
| `$6D42-$6EF3` | `SCROLLER` — main-menu scroll text |
| `$6EF4-$72FD` | `MUSIC_WELLDONE` — level-complete tune |
| `$7300-$75FF` | `ATTRIB_TELEPORT` — teleport colour-ripple, frame 0 (32×24 attrs) |
| `$7600-$7EFF` | `ATTRIB_TELEPORT` frames 1-3 (stepped by `+$300`) |
| `$7F00-$FB81` | **CODE** (game logic), interleaved with the data below |
| `$8000-$803F` | `COLORED_SPRITES` — object-id → sprite-pointer table |
| `$9700-$997F` | `PASSWORDS_TABLE` — level password strings |
| `$9A00-$9A77` | `MAP_SPRITES` — 8×8 map/intro tile icons |
| `$9A80-$9AA4` | `MAP_TILE_COLORS` — tile-byte → attribute lookup |
| `$9B08-$A5FF` | `sprites_zigzag` — 78 × 16×16 coloured sprites (36 bytes each) |
| `$A900-$A977` | `KEYBOARD` — key-scan table |
| `$AA00-$AA4D` | `MUSIC_GAMEOVER` |
| `$AC5F-$ACFF` | `MUSIC_GAMMA` |
| `$AD00-$B26B` | `MUSIC_MAIN` — title/menu tune |
| `$B300-$BAFF` | `MAINMENU_PIC` — menu bitmap (native screen, top third) |
| `$BB80-$BBFB` | `MUSIC_LEVELS_A` |
| `$BC92-$BCD1` | `INFOLINE_ATTRIB` — status-bar colours |
| `$BD00-$BFFF` | `font` — 8×8 glyphs, char codes `$20`–`$7F` |
| `$C000-$E73F` | `LEVELS_DATA` — 32 levels × 314 bytes |
| `$E8E8-$E9AD` | `MUSIC_MAP` |
| `$E9C0-$E9FF` | `SPRITES_BORDER` |
| `$ED0C-$EE23` | `THEME_SPRITES_1` |
| `$EE49-$F01F` | `THEME_SPRITES_2` |
| `$F020-$F0FF` | `MAIN_SPRITES` |
| `$F100-$F49D` | `LEVEL_MUSIC_B..H` — per-level tunes |
| `$F49E-$FB6F` | `THEME_SPRITES_3` (tail `$FAE0`–`$FB6F` is a runtime sprite buffer) |
| `$FC00-$FCFF` | `MENU_PIC_ATTR` — top-8-rows attributes for `MAINMENU_PIC` |
| `$FD00-$FD13` | `ENTERED_PASS` — password/name input buffer |
| `$FD14-$FD67` | `HISCORES` — 5 × 15-byte slots (6 score digits + name) |
| `$FD70-$FDA7` | **VARIABLES** — game state (see below) |
| `$FDA8-$FFFF` | `UNPACKED_LEVEL` — the live playfield, 20 rows × 30 cols = 600 tiles |

`txt/` holds the readable strings (menu, status line, controls, hi-score
prompts). Small `unused_XXXX` gaps sit between routines.

## Core subsystems

- **Level load** — `unpack_level` indexes `LEVELS_DATA` by `CURRENT_LEVEL`
  (314 B/level), nibble-expands 300 packed bytes into 600 tiles in
  `UNPACKED_LEVEL`, then copies the 14-byte header (crystals, price, start
  coords, digit fields, `earth_sprite_ptr`/`GFX_SET`, 4 tile colours).
  `draw_map_picture` + `draw_map_colors` render bitmap + attributes.
- **Movement** — `is_{left,right,up,down}_pressed` (and `is_2*` push
  variants) read the keyboard, inspect the target cell of `UNPACKED_LEVEL`,
  and dispatch: dig earth, push/roll boulder, collect crystal, enter
  teleport/exit, drink bottle, etc.
- **Gravity / antigravity** — `update_falling_objects` scans the grid
  bottom-up → `fall_object`/`roll_object`. Antigravity mode mirrors it with
  `update_rising_objects` → `rise_or_roll`.
- **Sprites** — `colored_sprite` blits a 16×16 tile (36 bytes: 4 attribute
  cells + 32 bitmap bytes in a zig-zag order) chosen from `COLORED_SPRITES`
  by object id. `animate_player`/`animate_things` advance frame pointers by
  `$24` each, bounded by `COUNTER_4`/`COUNTER_8`/`COUNTER_12` (4/8/12 frames).
- **Themes** — each level header supplies `earth_sprite_ptr`/`GFX_SET`
  pointers into the `THEME_SPRITES_*` banks, so a level's earth/block tiles
  can be re-skinned.
- **Music / SFX** — `play_note` is the beeper tone generator; `muz_player`
  sequences a tune; per-level tunes are chosen via `LEVEL_MUSIC_PTRS` /
  `choose_level_music`.
- **HUD** — `print_number`/`print_string` render score/level/lives/crystals.
  Multi-digit HUD values are stored as one byte per decimal digit and read
  **downward** from the least-significant digit (e.g. `SCORE`, `LEVEL_NO`).

## Variables (`$FD70`–`$FDA7`, selected)

`view_offset`, `COUNTER_4/8/12` (animation), `TIME_TICKER`, `LEVEL_NO`
(+`level_tens`), `CRYSTALS_GOT` (+`crystals_got_tens`), `move_handler`,
`PLAYER_SPRITE`, `EXIT_STATUS`/`EXIT_FLASH`, antigravity timers,
`CURRENT_LEVEL`, `LIVES`, `SCORE` (+`score_hi`), `CRYSTALS_COUNT`,
`CRYSTAL_PRICE`, `PLAYER_COORDS` (cell index into `UNPACKED_LEVEL`),
`earth_sprite_ptr`/`GFX_SET`.

## Data-format references

- **Coloured sprites** — decoded with per-sprite block-art in
  `data/9B08-A5FF__sprites_zigzag.asm`; overview in `docs/sprite_sheet.md`.
- **Font / map icons / main sprites** — block-art in their `data/*.asm`.
- **Menu picture** — native screen top-third; editable via
  `tools/menu_pic/` (`scr_tool.py` round-trips a `.scr`).
- **Levels** — 314 bytes each: 300 packed map nibbles + 14-byte header.
- **Music / theme sprites** — opaque note/graphics blobs kept as `incbin`
  binaries alongside a thin labelled `.asm` wrapper.

## Conventions

Lowercase `snake_case` routines, `UPPER_SNAKE` data/constants, `$` UPPERCASE
hex; hardware/game values use named constants (`earth_constants.asm`,
`SCREEN`/`ATTRIB`/`OBJECT.*`/`COLOR.*`). Addresses into a labelled region are
written `SYMBOL±offset` for relocatability. Every rename/comment must keep the
rebuild byte-identical.
