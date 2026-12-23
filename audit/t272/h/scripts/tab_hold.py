#!/usr/bin/env python3
"""tab_hold.py RESULTS_DIR OUT_TSV -- one line per landed dynbuf row (f20*, f22*, alt*, om*, ompb):
wave/task, kernel, form, front, status, hold verdict, hold_exact, fail pins by class (from hold.txt's
'exact checks < 0 by capture pin'), worst-5 endpoints (slack_same|hold|pin), last hop of the shortest path."""
import glob
import os
import re
import sys

res, out = sys.argv[1], sys.argv[2]
waves = sorted(set(glob.glob(os.path.join(res, "dynbuf_f2[02]?")) + glob.glob(os.path.join(res, "dynbuf_alt?"))
                   + glob.glob(os.path.join(res, "dynbuf_om?")) + glob.glob(os.path.join(res, "dynbuf_ompb"))))
rows = []
for w in waves:
    for d in sorted(glob.glob(os.path.join(w, "*")), key=lambda p: (len(p), p)):
        rt = os.path.join(d, "result.txt")
        ht = os.path.join(d, "hold.txt")
        if not os.path.isfile(rt):
            continue
        kv = dict(re.findall(r"(\S+?)=(\S*)", open(rt).read()))
        cls, worst, hop = "-", [], "-"
        if os.path.isfile(ht):
            txt = open(ht).read()
            m = re.search(r"exact  checks < 0 by capture pin: (.*)", txt)
            cls = m.group(1).strip() if m else "none"
            for m in re.finditer(r"^\s+(-?\d+\.\d)\s+(-?\d+\.\d)\s+(-?\d+\.\d) \|(.*)$", txt, re.M):
                t = m.group(4).split()
                worst.append("%s|%s|%s" % (m.group(1), t[-2], t[-1]))
            m = re.search(r"shortest path to the worst endpoint \(launch first\):\n((?:    .*\n)+)", txt)
            if m:
                lines = [l.strip() for l in m.group(1).splitlines()]
                hop = " > ".join(lines[-2:])
        rows.append([os.path.basename(w) + "/" + os.path.basename(d), kv.get("kernel", "-"), kv.get("form", "-"),
                     kv.get("front", "-"), kv.get("status", "-"), kv.get("hold", "-"), kv.get("hold_exact_ps", "-"),
                     kv.get("hold_nfail_exact", "-"), cls, ";".join(worst), hop])
with open(out, "w") as f:
    f.write("row\tkernel\tform\tfront\tstatus\thold\thold_exact\tnfail\tfail_pins\tworst5\tlast_hop\n")
    for r in rows:
        f.write("\t".join(r) + "\n")
print(len(rows), "rows")
