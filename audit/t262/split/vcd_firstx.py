#!/usr/bin/env python3
"""T262: first transitions TO x/z of a signal that had been 0/1 before (a VCD).  vcd_firstx.py VCD [N]"""
import sys
ids, scope, val, t, out = {}, [], {}, 0, []
N = int(sys.argv[2]) if len(sys.argv) > 2 else 25
with open(sys.argv[1]) as f:
    for ln in f:
        if ln.startswith('$scope'): scope.append(ln.split()[2]); continue
        if ln.startswith('$upscope'): scope.pop(); continue
        if ln.startswith('$var'):
            p = ln.split(); ids.setdefault(p[3], []).append('.'.join(scope[1:] + [p[4]])); continue
        if ln.startswith('#'): t = int(ln[1:]); continue
        if not ln.strip() or ln[0] == '$': continue
        if ln[0] in 'bBrR':
            v, i = ln[1:].split()
        else:
            v, i = ln[0], ln[1:].strip()
        old = val.get(i)
        val[i] = v
        if old is not None and not any(c in old for c in 'xXzZ') and any(c in v for c in 'xXzZ'):
            out.append((t, ids.get(i, [i])[0], old, v))
            if len(out) >= N: break
for o in out: print(*o)
