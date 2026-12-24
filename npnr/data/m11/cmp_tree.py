#!/usr/bin/env python3
# m11 copy of scratch/m10/cmp_tree.py: A = v341b's tree, B = m11's; B's "runs/m11/" read as "runs/v341b/".
# cmp_tree.py A B [SUB...]: every file under A (m9's outputs) against the same path under B (m10's), with B's text's
# "runs/m10/" read as "runs/m9/" (A's) and "/m10/" folder names likewise; prints per top-level folder: files compared,
# equal, differing (names), only in A / only in B.  Timing files (*.time, timing.txt, *.err of /usr/bin/time) are listed
# apart.  Symlinks are compared by target text.
import os, sys
A, B = sys.argv[1], sys.argv[2]
subs = sys.argv[3:] or sorted(set(os.listdir(A)) & set(os.listdir(B)))
TIMING = ('timing.txt', '.time')
def read(p):
    if os.path.islink(p):
        return ('link:' + os.readlink(p)).encode()
    with open(p, 'rb') as f:
        return f.read()
def files(root):
    out = set()
    for d, dn, fn in os.walk(root, followlinks=False):
        for x in fn + [y for y in dn if os.path.islink(os.path.join(d, y))]:
            out.add(os.path.relpath(os.path.join(d, x), root))
    return out
for s in subs:
    a, b = os.path.join(A, s), os.path.join(B, s)
    if not os.path.exists(a) or not os.path.exists(b):
        print(f'{s}: missing in {"A" if not os.path.exists(a) else "B"}'); continue
    fa, fb = files(a), files(b)
    same, diff, tdiff = 0, [], []
    for f in sorted(fa & fb):
        x = read(os.path.join(a, f)); y = read(os.path.join(b, f)).replace(b'runs/m11/', b'runs/v341b/')
        if x == y: same += 1
        elif f.endswith(TIMING) or os.path.basename(f) in TIMING: tdiff.append(f)
        else: diff.append(f)
    print(f'{s}: {len(fa & fb)} common, {same} equal, {len(diff)} differ, {len(tdiff)} timing differ, only A {len(fa - fb)}, only B {len(fb - fa)}')
    for f in diff[:60]: print(f'   DIFFER {f}')
    for f in sorted(fa - fb)[:10]: print(f'   only A {f}')
    for f in sorted(fb - fa)[:10]: print(f'   only B {f}')
