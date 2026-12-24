import re, collections, sys
rows = collections.defaultdict(lambda: collections.defaultdict(float))
tasks = collections.defaultdict(set)
for l in open('phases_rows.txt'):
    path, rest = l.split(':', 1)
    req, task = path.split('/')[:2]
    f = rest.split()
    if f[0] in ('bitstream','nextpnr','checks','total'):
        rows[req][f[0]] += float(f[3]); tasks[req].add(task)
tot = collections.defaultdict(float)
for r in rows:
    for k,v in rows[r].items(): tot[k]+=v
print({k: round(v/3600,1) for k,v in tot.items()}, 'core-h; requests', len(rows), 'tasks', sum(len(t) for t in tasks.values()))
kk = collections.defaultdict(lambda: collections.defaultdict(float)); kt = collections.defaultdict(int)
for r in rows:
    k = re.match(r'[a-z]+', r).group(0)
    for p,v in rows[r].items(): kk[k][p]+=v
    kt[k]+=len(tasks[r])
for k in sorted(kk, key=lambda k: -kk[k]['bitstream'])[:int(sys.argv[1]) if len(sys.argv)>1 else 25]:
    d=kk[k]; print(f"{k:14s} tasks {kt[k]:5d} bit {d['bitstream']/3600:7.1f} h npnr {d['nextpnr']/3600:7.1f} h checks {d['checks']/3600:5.1f} h total {d['total']/3600:8.1f} h  bit/task {d['bitstream']/kt[k]:6.0f} s  bit% {100*d['bitstream']/max(d['total'],1):4.1f}")
