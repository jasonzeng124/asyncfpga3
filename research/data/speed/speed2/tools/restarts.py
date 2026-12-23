# restarts.py PROFDIR -- core-h of task attempts killed (log line "== <time> exit 143") and started again, from the
# last 150 lines of each in-window task's log.txt (logs_batch.txt = git cat-file --batch of them; tasks.tsv from coreh.py).
# A lower bound: older attempts scrolled out of the 150 lines are not seen.
import re, sys, collections, datetime
P = sys.argv[1]
data = open(f'{P}/logs_batch.txt', 'rb').read().decode('utf-8', 'replace')
paths = []
for l in open(f'{P}/tasks.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0] != 'req': paths.append((f[0], f[1], int(f[2])))
pos = 0; lost = collections.defaultdict(float); nre = collections.Counter(); att = collections.defaultdict(list)
def ts(s): return datetime.datetime.strptime(s, '%Y-%m-%dT%H:%M:%SZ').timestamp()
for (r, t, c) in paths:
    he = data.index('\n', pos); h = data[pos:he].split()
    if h[1] == 'missing': pos = he + 1; continue
    n = int(h[2]); body = data[he+1:he+1+n]; pos = he + 1 + n + 1
    ev = [(m.group(2), ts(m.group(1)), m.group(3)) for m in re.finditer(r'^== (\S+) (job|exit)(.*)$', body, re.M)]
    cur = None
    for kind, tt, rest in ev:
        if kind == 'job': cur = tt
        elif cur is not None:
            code = rest.split()[0] if rest.split() else ''
            if code == '143':
                lost[r] += (tt - cur) * c; nre[r] += 1; att[r].append((tt - cur))
            cur = None
for r in sorted(lost, key=lambda r: -lost[r]):
    print(f'{r:20s} killed-attempts {nre[r]:3d} lost {lost[r]/3600:6.1f} core-h  median attempt {sorted(att[r])[len(att[r])//2]:.0f} s')
print('TOTAL lost', round(sum(lost.values())/3600, 1), 'core-h; killed attempts', sum(nre.values()))
