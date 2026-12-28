import re, sys
a = open(sys.argv[1]).read().split('\n'); b = open(sys.argv[2]).read().split('\n')
assert len(a) == len(b), (len(a), len(b))
sa = sb = 0.0; n = 0
for x, y in zip(a, b):
    if x == y: continue
    va = re.findall(r'\((-?[\d.]+):', x); vb = re.findall(r'\((-?[\d.]+):', y)
    if not va: continue
    n += 1; sa += float(va[0]); sb += float(vb[0])
print('%d differing delay lines; sum(first rise) %.0f -> %.0f ps, ratio %.3f' % (n, sa, sb, sb / sa if sa else 0))
