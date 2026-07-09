import re, sys, glob, os
DIRS = {'defb':'DB','defw':'DW','defs':'DS','defm':'DM','defd':'DD',
        'db':'DB','dw':'DW','ds':'DS','dm':'DM','dz':'DZ','dc':'DC','equ':'EQU'}
hex_re = re.compile(r'\$([0-9a-fA-F]+)')
dir_re = re.compile(r'(?<=\s)(defb|defw|defs|defm|defd|db|dw|ds|dm|dz|dc|equ)(?=\s|$)', re.I)

def transform_code(seg):
    seg = hex_re.sub(lambda m: '$'+m.group(1).upper(), seg)
    seg = dir_re.sub(lambda m: DIRS[m.group(1).lower()], seg)
    return seg

def norm_line(line):
    # Walk chars; protect string literals ("..." and '...') from transforms.
    # A ';' outside a string starts a comment -> uppercase hex only, no directive change.
    out=''; i=0; n=len(line); code=''
    while i<n:
        c=line[i]
        if c==';':
            out += transform_code(code); code=''
            # comment: uppercase hex only (byte-neutral, cosmetic)
            out += hex_re.sub(lambda m:'$'+m.group(1).upper(), line[i:])
            return out
        if c in '"\'':
            out += transform_code(code); code=''
            q=c; j=i+1
            while j<n and line[j]!=q: j+=1
            out += line[i:j+1] if j<n else line[i:]
            i = j+1
            continue
        code+=c; i+=1
    out += transform_code(code)
    return out

def process(path):
    raw=open(path,'rb').read()
    crlf = b'\r\n' in raw
    text=raw.decode('latin-1')
    nl = '\r\n' if crlf else '\n'
    lines=text.split('\r\n') if crlf else text.split('\n')
    new=[norm_line(l) for l in lines]
    out=nl.join(new).encode('latin-1')
    if out!=raw:
        open(path,'wb').write(out); return True
    return False

if __name__=='__main__':
    files=[]
    for pat in ['earth_rzx.asm','earth_rzx_loader.asm','earth_constants.asm','earth_macro.asm',
                'code/*.asm','data/*.asm','txt/*.asm']:
        files+=glob.glob(pat)
    if '--test' in sys.argv:
        files=[sys.argv[-1]]
    ch=0
    for f in files:
        if process(f): ch+=1
    print(f'changed {ch}/{len(files)} files')
