#!/usr/bin/env python3
# cmp_lanetree.py A B RA RB -- every file of two lanes' sizer trees: byte-equal, equal but the lane path (RA / RB, read
# as R/), equal but timings, or REAL; symlinks by target text (lane path masked); files only on one side listed
# (a pruned lane has no .json / .sdf / arcs.tsv).
import os, sys, re
A, B, RA, RB = sys.argv[1:5]
def files(r):
    out=set()
    for d,dn,fn in os.walk(r):
        for f in fn + [x for x in dn if os.path.islink(os.path.join(d,x))]: out.add(os.path.relpath(os.path.join(d,f), r))
    return out
def read(p):
    return ('link:'+os.readlink(p)).encode() if os.path.islink(p) else open(p,'rb').read()
fa, fb = files(A), files(B)
T=[re.compile(r'\d+(\.\d+)?(?=\s*(s\b|ms\b|s wall|wall|cpu\b|KB\b|user|sys))'), re.compile(r'base [\d.]+, sensitivities [\d.]+, verify [\d.]+')]
same=0; cls={}
for f in sorted(fa & fb):
    a=read(os.path.join(A,f)); b=read(os.path.join(B,f))
    if a==b: same+=1; continue
    sa=a.decode(errors='replace').replace(RA,'R/'); sb=b.decode(errors='replace').replace(RB,'R/')
    if sa==sb: c='path'
    else:
        for r in T: sa=r.sub('T',sa); sb=r.sub('T',sb)
        c='timing' if sa==sb else 'REAL'
    cls.setdefault(c,[]).append(f)
print(f'common {len(fa&fb)}, byte-equal {same}; ' + ', '.join(f'{k} {len(v)}' for k,v in cls.items()) + f'; only in A {len(fa-fb)}, only in B {len(fb-fa)}')
for f in cls.get('REAL',[])[:20]: print('  REAL', f)
for f in cls.get('timing',[])[:20]: print('  timing', f)
for f in sorted(fb-fa)[:12]: print('  only B', f)
for f in sorted(fa-fb)[:12]: print('  only A', f)
