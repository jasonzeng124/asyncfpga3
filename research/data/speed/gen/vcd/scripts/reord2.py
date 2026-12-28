#!/usr/bin/env python3
"""reord2.py REF.vcd GEN.vcd -- the steps whose lines of different variables come in another order: which kinds of
variable are out of place (w = ICBUF outputs, n = kernel / harness nets, m_ n_ mo_ c4_ = model registers) and when."""
import sys, collections
import os; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))   # vcd_cmp.py
import vcd_cmp
A, B = vcd_cmp.blocks(sys.argv[1]), vcd_cmp.blocks(sys.argv[2])
next(A); next(B); ha = next(A)[1]; next(B)
nm = vcd_cmp.names(ha)
def pre(n):
    import re
    m = re.match(r'(mo_|m_|n_|c4_|gs_)', n)
    return m.group(1) if m else re.sub(r'\d.*', '', n)
kinds = collections.Counter(); n = 0; ex = []; tk = {}
for x, y in zip(A, B):
    if x[0] != 'step' or x[2] == y[2]: continue
    n += 1
    # the lines out of place: longest common prefix/suffix stripped
    a, b = x[2], y[2]; i = 0
    while i < len(a) and a[i] == b[i]: i += 1
    j = 0
    while j < len(a) - i and a[-1 - j] == b[-1 - j]: j += 1
    seg = a[i:len(a) - j]
    k = tuple(sorted(set(pre(nm[vcd_cmp.ident(l)][0]) for l in seg)))
    kinds[k] += 1; tk.setdefault(k, []).append(x[1])
    if len(ex) < 4 and k not in [e[0] for e in ex]:
        ex.append((k, x[1], [nm[vcd_cmp.ident(l)][0] + '=' + l[0] for l in seg][:8], [nm[vcd_cmp.ident(l)][0] + '=' + l[0] for l in y[2][i:len(b) - j]][:8]))
print(n, 'reordered steps; kinds of the out-of-place lines:', kinds.most_common(8))
for e in ex: print(' ', e)
for k, v in tk.items(): print(k, "times", min(v), max(v), "n", len(v), "by 1us", collections.Counter(t // 1000000 for t in v).most_common(5))
