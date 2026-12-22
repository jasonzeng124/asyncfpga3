#!/usr/bin/env python3
"""score_flow.py [REQ] -- REQa / REQb (default np_np_cwf_: flow v29 + nextpnr cw with cycle weights; np_np_ab_a20 = a20) against v29's composition rows
(research/data/tripfuse/comp_ab_rows.tsv on origin/claude/research: comp_lat = lat_call_sum_ns, comp_form).
Task T = OFF + array index (a: OFF 0, b: OFF 24); K = KS[(T - 1) % 12], S = (T - 1) / 12 + 1.
Kernel ratio as research's comp_ab.py: mean / mean over the seeds where both are PASS-clean; geomean over kernels
with 4 such seeds (and, marked partial, over all kernels with any)."""
import math, statistics as st, subprocess, sys
REQ = sys.argv[1] if len(sys.argv) > 1 else "np_np_cwf_"
KS = "collatz collatz64 countloop fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift".split()
show = lambda ref: subprocess.run(["git", "show", ref], capture_output=True, text=True).stdout


def parse(txt):
    d = {}
    for tok in txt.split():
        if "=" in tok:
            k, v = tok.split("=", 1)
            d.setdefault(k, v)
    if not d:
        return None
    d["clean"] = d.get("rule") == "clean" and d.get("bits") == "EQUIVALENT"
    return d


ctl = {}
for line in show("origin/claude/research:research/data/tripfuse/comp_ab_rows.tsv").splitlines()[1:]:
    c = line.split("\t")
    ctl[(c[1], int(c[2]))] = (c[4], float(c[5]) if c[5] not in ("", "None") else None, c[6])
ok = lambda d: d and d.get("status") == "PASS" and d["clean"] and d.get("lat_call_sum_ns")
per, rows, bad = {}, [], []
for part, off in (("a", 0), ("b", 24)):
    for i in range(1, 25):
        t = off + i
        k, s = KS[(t - 1) % 12], (t - 1) // 12 + 1
        d = parse(show("origin/claude/cluster:results/%s%s/%d/result.txt" % (REQ, part, i)))
        if not d:
            continue
        cs, cl, cf = ctl.get((k, s), (None, None, None))
        rows.append((t, k, s, d.get("status"), d.get("lat_call_sum_ns"), d.get("form"), cs, cl, cf))
        if not ok(d):
            bad.append("%s s%d %s%s" % (k, s, d.get("status"), "" if d["clean"] else " not-clean"))
        elif cs == "PASS" and cl:
            per.setdefault(k, []).append((float(d["lat_call_sum_ns"]), cl, d.get("form"), cf))
print("task kernel seed | new status lat form | v29 status lat form | a20/v29")
for t, k, s, a, al, af, cs, cl, cf in sorted(rows):
    r = "%.3f" % (float(al) / cl) if al and cl else "-"
    print("%3d %-18s %d | %-5s %6s %-3s | %-5s %6s %-3s | %s" % (t, k, s, a, al, af, cs, cl and int(cl), cf, r))
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
full, part_ = [], []
print("\nkernel             n  new/v29  forms same")
for k in KS:
    v = per.get(k)
    if not v:
        continue
    r = st.mean(x[0] for x in v) / st.mean(x[1] for x in v)
    (full if len(v) == 4 else part_).append(r)
    print("%-18s %d  %.3f    %d/%d" % (k, len(v), r, sum(x[2] == x[3] for x in v), len(v)))
print("\ntasks back %d of 48; not PASS-clean: %s" % (len(rows), bad or "none"))
print("geomean new/v29: %.3f over %d kernels with 4/4; %.3f over all %d kernels with any (partial)"
      % (gm(full), len(full), gm(full + part_), len(full + part_)))
