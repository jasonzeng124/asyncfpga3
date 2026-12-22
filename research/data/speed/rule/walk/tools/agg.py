# agg.py RUNDIR: summarize the instrumented _walkc stats (st.<pid>) of one rule run: parent (lowest pid) vs forks.
import sys, glob, os, collections
d = sys.argv[1]
fs = sorted(glob.glob(os.path.join(d, 'st.*')), key=lambda f: int(f.rsplit('.', 1)[1]))
par = fs[0] if fs else None
T = collections.defaultdict(lambda: [0] * 9); W = collections.defaultdict(lambda: [0] * 12)
tl = []
for f in fs:
    who = 'parent' if f == par else 'forks'
    for ln in open(f):
        x = ln.split()
        if x[0] == 'T':
            lo, cf, reach, nexp, exp, rel, imp, ps, mx, multi, ns = map(int, x[1:12])
            a = T[(who, 'longest' if lo else 'shortest', 'conf' if cf else 'free')]
            for i, v in enumerate((1, reach, nexp, exp, rel, imp, ns, multi, 0)):
                a[i] += v
            a[8] = max(a[8], mx)
            tl.append((ns, lo, cf, reach, exp, nexp, who))
        elif x[0] == 'W':
            lo, rs, lv, reach, nexp, exp, rel, imp, ps, mx, multi, t_l, t_d, t_s, t_t = map(int, x[1:16]); slot = x[17]
            a = W[(who, 'longest' if lo else 'shortest', 'slot' + slot)]
            for i, v in enumerate((1, lv, reach, nexp, exp, rel, t_l, t_d, t_s, t_t, multi, 0)):
                a[i] += v
            a[11] = max(a[11], mx)
print(f'{d}: {len(fs)} processes')
print('twalk: who kind conf | calls reached expansions exp/pin relax  max_exp_pin pins_reexp | CPU s (thread)')
for k in sorted(T):
    c, reach, nexp, exp, rel, imp, ns, multi, mx = T[k]
    print(f'  {k[0]:6s} {k[1]:8s} {k[2]:4s} | {c:7d} {reach:10d} {exp:10d} {exp / max(nexp, 1):5.2f} {rel:11d} {mx:5d} {multi:9d} | {ns / 1e9:8.3f}')
tl.sort(reverse=True)
if tl:
    top = tl[:288]
    print(f'  top 288 twalk calls: {sum(t[0] for t in top) / 1e9:.3f} s, mean reach {sum(t[3] for t in top) / len(top):.0f}, '
          f'exp/pin {sum(t[4] for t in top) / max(1, sum(t[5] for t in top)):.2f}, longest {sum(t[1] for t in top)}, confined {sum(t[2] for t in top)}')
print('skew.walk: who kind slot | calls levels reached expansions exp/pin relax max_exp_pin pins_reexp | loop dict seeds total CPU s')
for k in sorted(W):
    c, lv, reach, nexp, exp, rel, t_l, t_d, t_s, t_t, multi, mx = W[k]
    print(f'  {k[0]:6s} {k[1]:8s} {k[2]} | {c:6d} {lv:6d} {reach:10d} {exp:10d} {exp / max(nexp, 1):5.2f} {rel:11d} {mx:5d} {multi:9d} | '
          f'{t_l / 1e9:7.2f} {t_d / 1e9:7.2f} {t_s / 1e9:6.2f} {t_t / 1e9:7.2f}')
