import sys, collections
# cov.py ROUTES TAB: per (part, kernel, form): routes, SAME, NO-CHECK, no-result, not-run
rt = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if not l.startswith('#') and l.strip()]
res = {}
for l in open(sys.argv[2]):
    f = l.rstrip('\n').split('\t')
    part = 'v' if f[0] == 'gendyn_v' else 'a'
    res[(part, f[1])] = f[2]
agg = collections.OrderedDict()
for r in sorted(rt, key=lambda r: (r[2], r[4], r[1])):
    k = (r[2], r[4])
    a = agg.setdefault(k, collections.Counter())
    st = res.get((r[1], r[0]), 'not-run')
    a[st] += 1; a['parts:' + r[1]] += 1
for (kern, form), c in agg.items():
    parts = ','.join(sorted(x[6:] for x in c if x.startswith('parts:')))
    s = ' '.join('%s=%d' % (x, n) for x, n in sorted(c.items()) if not x.startswith('parts:'))
    print('%-20s %-3s %-4s %s' % (kern, form, parts, s))
