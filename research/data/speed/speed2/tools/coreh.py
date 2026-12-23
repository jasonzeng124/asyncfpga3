import re, sys, os, collections
P = sys.argv[1]
# finish time per task (first add of results/REQ/TASK/log.txt since 12-22 12:00Z)
fin = {}
cur = None
for l in open(f'{P}/added.txt'):
    l = l.strip()
    if l.startswith('C '): cur = l[2:]; continue
    if not l: continue
    p = l.split('/')
    if len(p) != 4: continue
    fin[(p[1], p[2])] = cur  # git log newest first; last seen = earliest
out = open(f'{P}/tasks.tsv', 'w')
out.write('req\ttask\tcores\tmem\ttime_lim\tstate\tseconds\texit\tadded\n')
per = collections.defaultdict(lambda: [0, 0.0, 0])
for r in sorted({k[0] for k in fin}):
    st = open(f'{P}/status/{r}.txt').read()
    m = re.search(r'^tasks\s+.*\((\d+)\), (\d+) cores, (\w+), (\d+) min each', st, re.M)
    cores, mem, tl = int(m.group(2)), m.group(3), int(m.group(4))
    rows = {}
    for l in st.splitlines():
        f = l.split()
        if len(f) == 5 and f[0].isdigit():
            rows[f[0]] = f
    for (rq, t), ts in fin.items():
        if rq != r: continue
        f = rows.get(t)
        if not f: state, sec, ex = 'NOSTATUS', 0, ''
        else: state, sec, ex = f[1], (int(f[4]) if f[4].isdigit() else 0), f[3]
        out.write(f'{r}\t{t}\t{cores}\t{mem}\t{tl}\t{state}\t{sec}\t{ex}\t{ts}\n')
        per[r][0] += 1; per[r][1] += cores * sec / 3600.0
        if state != 'COMPLETED': per[r][2] += 1
tot = sum(v[1] for v in per.values())
print(f'total core-h {tot:.0f} tasks {sum(v[0] for v in per.values())}')
for r, v in sorted(per.items(), key=lambda kv: -kv[1][1]):
    print(f'{r:22s} {v[0]:4d} {v[1]:8.1f} noncompleted {v[2]}')
