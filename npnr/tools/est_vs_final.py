# per line: emit's estimate (sizes_est.vh) vs the shipped size (sizes_final.vh, trims applied) over flow v16's loops
import subprocess, re, collections, sys
REF = 'origin/claude/cluster'
G = ['git']  # run from the repo
names = subprocess.run(G + ['ls-tree', '-r', '--name-only', REF], capture_output=True, text=True).stdout.split()
want = [n for n in names if re.match(r'results/suite13t_s5a_v16_[^/]+/\d+/auto/(sizes_est\.vh|sizes_final\.vh|trim_\w+\.txt|result\.txt)$', n)]
p = subprocess.Popen(G + ['cat-file', '--batch'], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
out = {}
for n in want:
    p.stdin.write(f'{REF}:{n}\n'.encode()); p.stdin.flush()
    hdr = p.stdout.readline().split()
    sz = int(hdr[2]); out[n] = p.stdout.read(sz).decode(); p.stdout.read(1)
def vh(t):
    return {m.group(1): int(m.group(2)) for m in re.finditer(r'^`define\s+(\S+)\s+(\d+)', t, re.M)}
loops = collections.defaultdict(dict)
for n, t in out.items():
    d = n.rsplit('/auto/', 1)[0]; loops[d][n.rsplit('/', 1)[1]] = t
rows = []
for d, f in loops.items():
    if 'sizes_est.vh' not in f or 'sizes_final.vh' not in f: continue
    est, fin = vh(f['sizes_est.vh']), vh(f['sizes_final.vh'])
    res = f.get('result.txt', '').strip()
    # which trim file is the shipped one: take the one named in result.txt's it, else none
    m = re.search(r'it=(\S+)', res); it = m.group(1) if m else None
    tr = {}
    if it and f'trim_{it}.txt' in f:
        for l in f[f'trim_{it}.txt'].split():
            if '=' in l: k, v = l.split('='); tr[k] = int(v)
    for k, e in est.items():
        if 'BRIDGE_I_UDUT_' not in k or k not in fin: continue
        v = tr.get(k, fin[k])
        rows.append((d, k, e, fin[k], v))
print(len(loops), 'loops', len(rows), 'lines')
nz = [r for r in rows if r[2] > 0]
print('lines with est>0:', len(nz), ' est==0:', len(rows) - len(nz), ' of which final>0:', sum(1 for r in rows if r[2] == 0 and r[4] > 0))
over = [r for r in nz if r[4] > r[2]]
print('final(trimmed) > est:', len(over), f'({100*len(over)/len(nz):.1f} %)')
rat = sorted(r[4] / r[2] for r in nz)
q = lambda a, x: a[min(len(a) - 1, int(x * len(a)))]
print('final/est quantiles 10/50/90/99/max:', [round(q(rat, x), 2) for x in (.1, .5, .9, .99)], round(rat[-1], 2))
print('sum est', sum(r[2] for r in nz), 'sum final', sum(r[4] for r in nz), 'sum shipped-untrimmed', sum(r[3] for r in nz))
for r in sorted(over, key=lambda r: r[4] - r[2], reverse=True)[:12]:
    print('  over', r[0].split('results/')[1], r[1].replace('BD_SZ_BRIDGE_I_UDUT_', ''), 'est', r[2], 'final', r[3], 'trim', r[4])
# per kind
kind = lambda k: 'UACK' if k.endswith('_UACK') else 'SDELAY' if k.endswith('_SDELAY') else 'MEM' if re.search(r'_UMEM\d+_', k) else 'LINK' if '_ULINK_' in k else 'MUX/MERGE' if re.search(r'_UMUX\d|_UCONTROL_MERGE', k) else 'OP'
kk = collections.defaultdict(list)
for r in nz: kk[kind(r[1])].append(r)
for k, v in sorted(kk.items()):
    rr = sorted(x[4] / x[2] for x in v)
    print(f'  {k:10s} n={len(v):5d} est {sum(x[2] for x in v):6d} final {sum(x[4] for x in v):6d} over {sum(1 for x in v if x[4] > x[2]):4d}  ratio50 {q(rr, .5):.2f} ratio90 {q(rr, .9):.2f}')
