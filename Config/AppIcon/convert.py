import re, sys
src, out = sys.argv[1], sys.argv[2]
svg = open(src).read()
m = re.search(r'translate\(([\d.]+),([\d.]+)\) scale\(([\d.]+),(-?[\d.]+)\)', svg)
tx, ty, sx, sy = map(float, m.groups())
W = float(re.search(r'viewBox="0 0 ([\d.]+)', svg).group(1))
def T(x, y): return ((tx + sx*x)/W, (ty + sy*y)/W)
subs = []
for d in re.findall(r'<path d="([^"]+)"', svg):
    toks = re.findall(r'[MmLlCcZz]|-?\d+\.?\d*', d)
    i, cmd, cx, cy, cur, start = 0, None, 0.0, 0.0, None, (0,0)
    def num():
        global i
    while i < len(toks):
        t = toks[i]
        if t in 'MmLlCcZz':
            cmd = t; i += 1
            if t in 'Zz':
                cur.append('Z'); subs.append(cur); cur=None; cx, cy = start
            continue
        n = {'M':2,'m':2,'L':2,'l':2,'C':6,'c':6}[cmd]
        v = list(map(float, toks[i:i+n])); i += n
        rel = cmd.islower()
        if cmd in 'Mm':
            x, y = (cx+v[0], cy+v[1]) if rel else (v[0], v[1])
            if cur: subs.append(cur)
            cur = [('M', [T(x,y)])]; cx, cy = x, y; start = (x, y)
            cmd = 'l' if rel else 'L'
        elif cmd in 'Ll':
            x, y = (cx+v[0], cy+v[1]) if rel else (v[0], v[1])
            cur.append(('L', [T(x,y)])); cx, cy = x, y
        else:
            pts = [(cx+v[k], cy+v[k+1]) if rel else (v[k], v[k+1]) for k in (0,2,4)]
            cur.append(('C', [T(*p) for p in pts])); cx, cy = pts[2]
    if cur: subs.append(cur)
def bbox(s):
    ps = [p for c in s if c != 'Z' for p in c[1]]
    return min(p[0] for p in ps), min(p[1] for p in ps), max(p[0] for p in ps), max(p[1] for p in ps)
subs.sort(key=lambda s: (bbox(s)[0]))
allb = [bbox(s) for s in subs]
print('subpaths', len(subs), 'bbox', min(b[0] for b in allb), min(b[1] for b in allb), max(b[2] for b in allb), max(b[3] for b in allb))
X0=min(b[0] for b in allb); Y0=min(b[1] for b in allb); H=max(b[3] for b in allb)-Y0; Wd=max(b[2] for b in allb)-X0
print('aspect w/h', Wd/H)
lines = ['# genie outline, potrace. Units: height = 10000. width = %d' % round(Wd/H*10000)]
for s in subs:
    parts = []
    for c in s:
        if c == 'Z': parts.append('Z')
        else: parts.append(c[0] + ' '.join('%d,%d' % (round((a-X0)/H*10000), round((b-Y0)/H*10000)) for a,b in c[1]))
    lines.append(' '.join(parts))
open(out,'w').write('\n'.join(lines)+'\n')
