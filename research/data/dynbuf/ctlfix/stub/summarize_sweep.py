import re, sys
for arm in ("head", "new"):
    rows = [l for l in open("sweep_all_%s.txt" % arm) if l.startswith(arm + " ")]
    stat = {}
    for l in rows:
        t = l.split(); judge = t[3]
        m = re.search(r"-> (ctl_neg=\S+) (ctl_flip=\S+) \| flip: (.*?) \| P run (VERDICT \S+)? ?\| arrays (\d+) calls (\d+)", l)
        neg, flip, choice, pv, na, nc = m.groups(); na, nc = int(na), int(nc)
        ok = neg == "ctl_neg=ok" and flip == "ctl_flip=ok"
        app = judge == "real" or (judge == "firstarray" and na >= 2) or (judge == "call0arrays" and nc >= 2) or judge in ("prefix2", "nocycles")
        k = (judge, "applicable" if app else "n/a (1 array / 1 call)"); stat.setdefault(k, [0, 0]); stat[k][0 if ok else 1] += 1
    print("ARM %s (%s)" % (arm, open("sweep_all_%s.txt" % arm).readline().strip()))
    for k in sorted(stat): print("  %-12s %-24s ok/ok %3d  BAD %3d" % (k[0], k[1], stat[k][0], stat[k][1]))
