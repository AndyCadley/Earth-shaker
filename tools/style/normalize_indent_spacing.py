import re, sys, glob

def indent_units(prefix):
    units=0; i=0
    while i<len(prefix):
        if prefix[i]=='\t': units+=1; i+=1
        elif prefix[i]==' ':
            j=i
            while j<len(prefix) and prefix[j]==' ': j+=1
            units += (j-i)//2
            i=j
        else: i+=1
    return units

def split_comment(s):
    i=0;n=len(s)
    while i<n:
        c=s[i]
        if c in '"\'':
            q=c;i+=1
            while i<n and s[i]!=q:i+=1
            i+=1;continue
        if c==';': return s[:i], s[i:]
        i+=1
    return s,''

def collapse_code(code):
    # protect strings; collapse whitespace runs; drop spaces around commas
    parts=[];i=0;n=len(code);buf=''
    while i<n:
        c=code[i]
        if c in '"\'':
            parts.append(('c',buf));buf=''
            q=c;j=i+1
            while j<n and code[j]!=q:j+=1
            parts.append(('s',code[i:j+1] if j<n else code[i:]))
            i=j+1;continue
        buf+=c;i+=1
    parts.append(('c',buf))
    out=''
    for t,v in parts:
        if t=='s': out+=v
        else:
            v=re.sub(r'[ \t]+',' ',v)
            v=re.sub(r' *, *',',',v)
            out+=v
    return out.strip()

def norm_line(line):
    if line.strip()=='': return ''
    stripped=line.lstrip('\t ')
    prefix=line[:len(line)-len(stripped)]
    if stripped.startswith(';'): return line   # comment line: leave as-is
    code,comment=split_comment(stripped)
    code2=collapse_code(code)
    if comment:
        line2 = (code2+' '+comment.rstrip()) if code2 else comment.rstrip()
    else:
        line2 = code2
    units=indent_units(prefix)
    if prefix and units==0: units=1
    return ('\t'*units)+line2

def process(path):
    raw=open(path,'rb').read()
    crlf=b'\r\n' in raw
    text=raw.decode('latin-1')
    lines=text.split('\r\n') if crlf else text.split('\n')
    new=[norm_line(l) for l in lines]
    nl='\r\n' if crlf else '\n'
    out=nl.join(new).encode('latin-1')
    if out!=raw: open(path,'wb').write(out); return True
    return False

if __name__=='__main__':
    if '--test' in sys.argv:
        process(sys.argv[-1]); sys.exit()
    files=[]
    for pat in ['earth_rzx.asm','earth_rzx_loader.asm','earth_constants.asm','earth_macro.asm',
                'code/*.asm','data/*.asm','txt/*.asm']:
        files+=glob.glob(pat)
    ch=sum(process(f) for f in files)
    print(f'changed {ch}/{len(files)} files')
