#!/usr/bin/env python3
"""Round-trip the main-menu picture between the build .bin files and a
viewable/editable full-screen .scr, so it can be edited in any ZX
Spectrum graphics editor (Multipaint, ZX-Paintbrush, online SCR tools).

The game only uses the TOP THIRD of the screen (top 8 character rows):
  data/B300-BAFF__mainmenu_pic.bin  - 2048 bytes, top-third bitmap (native layout)
  data/FC00-FCFF__menu_pic_attr.bin -  256 bytes, top 8 attribute rows

  pack   : bins  -> data/mainmenu_pic.scr   (6912-byte SCR; edit this)
  unpack : scr   -> bins                    (writes the two .bin back)

When editing the .scr, ONLY change the top 8 character rows - the lower
two thirds are padding and are ignored by unpack.
"""
import sys, os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
BMP  = os.path.join(ROOT, 'data', 'B300-BAFF__mainmenu_pic.bin')   # 2048
ATTR = os.path.join(ROOT, 'data', 'FC00-FCFF__menu_pic_attr.bin')  # 256
SCR  = os.path.join(ROOT, 'data', 'mainmenu_pic.scr')              # 6912

def pack():
    bmp  = open(BMP, 'rb').read()
    attr = open(ATTR, 'rb').read()
    assert len(bmp) == 2048 and len(attr) == 256, "unexpected .bin sizes"
    scr = bytearray(6912)
    scr[0:2048] = bmp                 # top-third bitmap; middle+bottom stay 0
    scr[6144:6400] = attr             # top 8 attribute rows
    scr[6400:6912] = b'\x00' * 512    # padding attrs (ignored)
    open(SCR, 'wb').write(scr)
    print("wrote", SCR)

def unpack():
    scr = open(SCR, 'rb').read()
    assert len(scr) == 6912, "SCR must be 6912 bytes"
    open(BMP, 'wb').write(scr[0:2048])
    open(ATTR, 'wb').write(scr[6144:6400])
    print("wrote", BMP, "and", ATTR, "- rebuild to verify byte-exact")

if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else ''
    if cmd == 'pack':   pack()
    elif cmd == 'unpack': unpack()
    else: print(__doc__); sys.exit(1)
