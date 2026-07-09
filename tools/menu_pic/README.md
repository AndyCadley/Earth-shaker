# Editing the main-menu picture

`MAINMENU_PIC` is a **native ZX Spectrum screen bitmap, top third only**
(2048 bytes = the top 8 character rows / pixel rows 0-63, in the standard
interleaved screen layout). Its colours are separate: `MENU_PIC_ATTR`
(256 bytes = the top 8 attribute rows).

`draw_menu_pic` blits it with `source = screen_addr + $7300`
(`$B300 - $4000`); `show_menu_pic` then LDIRs the 256 attribute bytes to
`$5800`. Only the top third of the screen is used (the menu text is drawn
separately below it).

## Files
- `data/B300-BAFF__mainmenu_pic.bin`  - 2048-byte top-third bitmap (built in via `incbin`)
- `data/FC00-FCFF__menu_pic_attr.bin` -  256-byte top-8-rows attributes (`incbin`)
- `data/mainmenu_pic.scr`             - derived 6912-byte SCR for editing (git-ignored)

## Edit workflow
```
python tools/menu_pic/scr_tool.py pack     # bins -> data/mainmenu_pic.scr
#  edit data/mainmenu_pic.scr in a ZX paint tool (Multipaint, ZX-Paintbrush,
#  an online SCR editor, ...). ONLY touch the top 8 character rows - the
#  lower two thirds are zero padding and are ignored.
python tools/menu_pic/scr_tool.py unpack   # scr -> bins
#  rebuild and confirm the picture changed as intended:
../_tools/sjasmplus.exe --syntax=abF --nologo earth_rzx_loader.asm
python tools/py_diff_bin.py disasm/EARTHSHA.bin recompile/earth.bin
```
`pack`/`unpack` are lossless: unpacking an unedited SCR reproduces the
original `.bin` byte-for-byte.
