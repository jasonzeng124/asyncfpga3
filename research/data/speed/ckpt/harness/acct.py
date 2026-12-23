#!/usr/bin/env python3
# acct.py KILLFILE REROUTE_S -- lost core-seconds of one SIGKILL from a kill.sh record:
#   rows: rows finished in the live sweep but not in the saved state (sum of their wall, column 13);
#   in flight: each run's elapsed, less what its checkpoint in the SAVED state holds (kill epoch - the checkpoint's mtime,
#     if that checkpoint was written during this run; matched on the period, any META_SEED: kill.sh's own "lost" lines
#     looked only for META_SEED 0);
#   re-route: the NEXT start's build + gls_build (given).
import sys, re
t = open(sys.argv[1]).read().split('\n'); rr = int(sys.argv[2])
kill = int(re.search(r'epoch (\d+)', t[0]).group(1))
def block(tag):
    for i, l in enumerate(t):
        m = re.match(r'%s: *(\d+)' % tag, l)
        if m:
            n = int(m.group(1)); return [tuple(x.split()) for x in t[i + 1:i + 1 + n]]
    return []
live, saved = block('live rows'), block('saved rows')
sk = {(r[0], r[1]) for r in saved}
lost_rows = [r for r in live if (r[0], r[1]) not in sk]
rows_s = sum(int(r[3]) for r in lost_rows)
ck = {}
if 'saved ckpt files:' in t:
    for l in t[t.index('saved ckpt files:') + 1:]:
        m = re.match(r'\s+\d+ (\d+) .*/mem_p(\d+)_m\d+\.ckpt$', l)
        if not m: break
        ck[m.group(2)] = int(m.group(1))
inf = []
i = t.index('in flight (pid etimes cputime period):')
for l in t[i + 1:]:
    if not re.match(r'\d+ \d+', l): break
    et = int(l.split()[1]); p = l.split()[3].split('=')[1]
    ms = ck.get(p)
    inf.append(kill - ms if ms is not None and ms >= kill - et else et)
tot = rows_s + sum(inf) + rr
print(f"{sys.argv[1].split('/')[-2]}/{sys.argv[1].split('/')[-1]}: live {len(live)} saved {len(saved)} rows_lost {len(lost_rows)} ({rows_s} core-s) "
      f"in_flight {len(inf)} ({'+'.join(map(str, inf)) or '0'} = {sum(inf)} core-s) reroute {rr} total {tot} core-s")
