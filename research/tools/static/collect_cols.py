#!/usr/bin/env python3
"""collect_cols.py DIR... [--refused FILE] > cols.tsv -- dynsta_task.sh / dynsta_route.sh outputs (DIR/<N>/ or DIR
itself, each with result.txt + cols.tsv) -> one dynsta_cols.sh table, status=OK rows only (the route check passed, or
there was none: a new route).  Appends the route's form, front, nextpnr and arm from result.txt (dynsta_route.sh's
fields), so arms and toolchains stay apart, and the fast-corner hold fields (hold, hold_exact_ps, hold_same_ps,
hold_crpr_ps, hold_nfail_exact, hold_nfail_crpr; '-' for a route timed before the hold step existed).
The other routes (CONTROL-FAILED, CONTROL-REVERTED (a ctl_neg_div= row: the reverted P/4 step), NO-CHECK with its reason GLS-FAILED / REBUILD-FAILED, ROUTE-DIFFERS, an OK without
cols.tsv, another cols.tsv header, ...) are never used as figures.  They are listed on stderr and, with --refused FILE,
written there as rows (PROGRAM 4.2: "refusals stay as rows"): kernel seed form front nextpnr arm status reason rows dir.
pick.py reads that file and shows every refusal in its table.  A task directory without result.txt (not finished) is
neither: it is counted on stderr."""
import argparse
import os
import re
import sys

ap = argparse.ArgumentParser()
ap.add_argument("dirs", nargs="+")
ap.add_argument("--refused", help="write the routes not used (status, reason) to this TSV")
a = ap.parse_args()
hdr = None
out, bad, refused = [], [], []
dirs = []
for d in a.dirs:
    if os.path.exists(os.path.join(d, "result.txt")):
        dirs.append(d)
    else:
        dirs += sorted(os.path.join(d, x) for x in os.listdir(d) if os.path.isdir(os.path.join(d, x)))
EXTRA = ("form", "front", "nextpnr", "arm", "hold", "hold_exact_ps", "hold_same_ps", "hold_crpr_ps", "hold_nfail_exact",
         "hold_nfail_crpr")
RHDR = ("kernel", "seed", "form", "front", "nextpnr", "arm", "status", "reason", "rows", "dir")


def reason(kv, res):
    """why a route was refused: its own reason=, else every control / GLS field that is not a pass"""
    if kv.get("reason"):
        return kv["reason"]
    why = ["%s=%s" % (f, kv[f]) for f, good in (("ctl_neg", "ok"), ("ctl_flip", "ok"), ("gls_at_p", "PASS"),
                                                  ("gls_at_neg", "FAIL")) if kv.get(f, "-") not in (good, "-")]
    return " ".join(why) if why else res[:160].replace("\t", " ")


nores = 0
for d in dirs:
    rp, cp = os.path.join(d, "result.txt"), os.path.join(d, "cols.tsv")
    if not os.path.exists(rp):
        nores += 1
        continue
    res = open(rp).read().strip()
    kv = dict(re.findall(r"(\w+)=(\S+)", res))
    st = kv.get("status", "UNPARSED")
    # the P/4 control step (e6596cb031) was reverted (c29edb7bd8, audit T272 A3-4: PROGRAM:185's must-FAIL point is
    # 0.5x STA, fixed); a row it judged (ctl_neg_div=, any value) is never a figure, whatever its status (audit T273 B4-4)
    if "ctl_neg_div" in kv:
        bad.append("%s: ctl_neg_div=%s (the reverted P/4 control step): %s" % (d, kv["ctl_neg_div"], res[:120]))
        refused.append((kv, d, "CONTROL-REVERTED", "ctl_neg_div=%s: judged by the reverted P/4 control step (c29edb7bd8)" % kv["ctl_neg_div"]))
        continue
    if not res.startswith("status=OK") or not os.path.exists(cp):
        bad.append("%s: %s" % (d, res[:160]))
        if st != "OK":
            refused.append((kv, d, st, reason(kv, res)))
        else:
            refused.append((kv, d, "NO-COLS", "status=OK but no cols.tsv"))
        continue
    l = open(cp).read().strip().split("\n")
    if hdr is not None and l[0] != hdr:
        bad.append("%s: cols.tsv header differs from the first file's (another dynsta_cols.sh version)" % d)
        refused.append((kv, d, "COLS-HEADER-DIFFERS", "cols.tsv header differs from the first file's"))
        continue
    hdr = hdr or l[0]
    out.append(l[-1] + "\t" + "\t".join(kv.get(k, "-") for k in EXTRA))
print((hdr or "kernel\tseed\tsta_meas_old\tsta_meas\tsta_meas_dmax\tsta_rule\tsta_smax_old\tsta_smax\tuntimed")
      + "\t" + "\t".join(EXTRA))
for l in sorted(set(out)):
    print(l)
if a.refused:
    with open(a.refused, "w") as fo:
        fo.write("\t".join(RHDR) + "\n")
        for kv, d, st, why in sorted(refused, key=lambda x: (x[0].get("kernel", ""), x[0].get("front", ""), x[0].get("seed", ""), x[1])):
            fo.write("\t".join([kv.get("kernel", "-"), kv.get("seed", "-"), kv.get("form", "-"), kv.get("front", "-"),
                                kv.get("nextpnr", "-"), kv.get("arm", "-"), st, why.replace("\t", " ") or "-",
                                kv.get("rows", "-"), d]) + "\n")
sys.stderr.write("%d OK rows; %d not used%s; %d task dirs without result.txt\n" % (
    len(out), len(bad), (" (rows in %s)" % a.refused) if a.refused else " (pass --refused FILE to keep them as rows)", nores))
for b in bad:
    sys.stderr.write("  not used: %s\n" % b)
