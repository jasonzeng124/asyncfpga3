#!/usr/bin/env python3
"""collect_cols.py DIR... > cols.tsv -- dynsta_task.sh / dynsta_route.sh outputs (DIR/<N>/ or DIR itself, each with
result.txt + cols.tsv) -> one dynsta_cols.sh table, status=OK rows only (the route check passed, or there was none: a
new route); the rest are listed on stderr with their status, never used.  Appends the route's form, front, nextpnr and
arm from result.txt (dynsta_route.sh's fields), so arms and toolchains stay apart, and the fast-corner hold fields
(hold, hold_exact_ps, hold_same_ps, hold_crpr_ps, hold_nfail_exact, hold_nfail_crpr; '-' for a route timed before the hold step existed)."""
import os
import re
import sys

hdr = None
out, bad = [], []
dirs = []
for d in sys.argv[1:]:
    if os.path.exists(os.path.join(d, "result.txt")):
        dirs.append(d)
    else:
        dirs += sorted(os.path.join(d, x) for x in os.listdir(d) if os.path.isdir(os.path.join(d, x)))
EXTRA = ("form", "front", "nextpnr", "arm", "hold", "hold_exact_ps", "hold_same_ps", "hold_crpr_ps", "hold_nfail_exact",
         "hold_nfail_crpr")
for d in dirs:
    rp, cp = os.path.join(d, "result.txt"), os.path.join(d, "cols.tsv")
    if not os.path.exists(rp):
        continue
    res = open(rp).read().strip()
    if not res.startswith("status=OK") or not os.path.exists(cp):
        bad.append("%s: %s" % (d, res[:160]))
        continue
    l = open(cp).read().strip().split("\n")
    if hdr is not None and l[0] != hdr:
        bad.append("%s: cols.tsv header differs from the first file's (another dynsta_cols.sh version)" % d)
        continue
    hdr = hdr or l[0]
    kv = dict(re.findall(r"(\w+)=(\S+)", res))
    out.append(l[-1] + "\t" + "\t".join(kv.get(k, "-") for k in EXTRA))
print((hdr or "kernel\tseed\tsta_meas_old\tsta_meas\tsta_meas_dmax\tsta_rule\tsta_smax_old\tsta_smax\tuntimed")
      + "\t" + "\t".join(EXTRA))
for l in sorted(set(out)):
    print(l)
sys.stderr.write("%d OK rows; %d not used\n" % (len(out), len(bad)))
for b in bad:
    sys.stderr.write("  not used: %s\n" % b)
