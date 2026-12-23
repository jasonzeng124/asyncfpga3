#!/usr/bin/env python3
"""score_hold_dyn.py CONTROL_TSV DIR... -- np_hold_dyn's scoring (its header): every route of the arm (DIR/<N>/ or DIR
itself, each with result.txt; hold.txt and hold_fix.txt when there) against CONTROL_TSV's row of the same
(kernel, seed, form) (research/data/static/dyn_cols_a21.tsv: collect_cols.py's columns).

Per route: a21's hold verdict / exact worst slack / checks < 0 and the arm's; sta_so_slow (setup sign-off) a21 -> arm
and the ratio; status (OK = gls38's gates passed: the netlist fasm2net decodes from the bits is EQUIVALENT to the routed
JSON); the GLS sample's verdicts at P and P/2; nextpnr's repair (hfix_*); the capture-pin kinds still failing (hold.txt's
"exact checks < 0 by capture pin") and nextpnr's reasons (hold_fix.txt warnings). Then the totals the header scores."""
import os
import re
import statistics
import sys


def kv(text):
    return dict(re.findall(r"(\w+)=(\S+)", text))


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


ctl = {}
rows = [l.rstrip("\n").split("\t") for l in open(sys.argv[1]) if l.strip()]
h = rows[0]
for r in rows[1:]:
    d = dict(zip(h, r))
    ctl[(d["kernel"], d["seed"], d["form"])] = d

dirs = []
for d in sys.argv[2:]:
    if os.path.exists(os.path.join(d, "result.txt")):
        dirs.append(d)
    else:
        dirs += sorted((os.path.join(d, x) for x in os.listdir(d) if os.path.isdir(os.path.join(d, x))),
                       key=lambda p: (not os.path.basename(p).isdigit(), int(os.path.basename(p))
                                      if os.path.basename(p).isdigit() else 0, p))

out = []
tot = {"routes": 0, "ok": 0, "notok": [], "nocontrol": 0}
trans = {}
ratios, left_kinds, reasons, gls = [], {}, {}, {"p_pass": 0, "p_fail": 0, "neg_fail": 0, "neg_pass": 0}
print("\t".join(["dir", "kernel", "seed", "form", "status", "a21_hold", "a21_exact", "a21_nfail", "hold", "exact",
                 "nfail", "so_slow_a21", "so_slow", "so_ratio", "gls_p", "gls_neg", "hfix_before", "hfix_after",
                 "hfix_detours", "hfix_pass2", "hfix_given_up", "hfix_s", "left_by_pin", "reasons"]))
for d in dirs:
    res = open(os.path.join(d, "result.txt")).read().strip().split("\n")[0]
    r = kv(res)
    st = res.split()[0].split("=", 1)[1] if res.startswith("status=") else "?"
    key = (r.get("kernel"), r.get("seed"), r.get("form"))
    tot["routes"] += 1
    c = ctl.get(key)
    if c is None:
        tot["nocontrol"] += 1
    if st != "OK":
        tot["notok"].append("%s %s s%s %s: %s" % (os.path.basename(d), key[0], key[1], key[2], res[:140]))
    else:
        tot["ok"] += 1
    left = "-"
    hp = os.path.join(d, "hold.txt")
    if os.path.exists(hp):
        m = re.search(r"exact\s+checks < 0 by capture pin: (.*)", open(hp).read())
        if m:
            left = m.group(1).strip()
    why = []
    fp = os.path.join(d, "hold_fix.txt")
    if os.path.exists(fp):
        for l in open(fp):
            m = re.search(r"Warning: hold_fix: (?:round \d+: )?\S+ \([-\d.]+ ps\): (?:net .*? -> \S+: )?(.*)", l)
            if m:
                w = re.sub(r"\+\d+ ps", "+N ps", re.sub(r"\(.*", "", m.group(1)).strip().rstrip(";"))
                why.append(w)
    if st == "OK" and c is not None:
        a, b = c.get("hold"), r.get("hold")
        trans[(a, b)] = trans.get((a, b), 0) + 1
        x0, x1 = num(c.get("sta_so_slow")), num(r.get("sta_so_slow"))
        if x0 and x1:
            ratios.append(x1 / x0)
        if b == "FAIL" and left != "-":
            for part in left.split(","):
                pk = part.strip().split()
                if len(pk) == 2:
                    left_kinds[pk[0]] = left_kinds.get(pk[0], 0) + int(pk[1])
            for w in set(why):
                reasons[w] = reasons.get(w, 0) + 1
        if r.get("gls_at_p") not in (None, "-", "NOT-RUN"):
            gls["p_pass" if r["gls_at_p"] == "PASS" else "p_fail"] += 1
            gls["neg_fail" if r.get("gls_at_neg") == "FAIL" else "neg_pass"] += 1
    x0 = c.get("sta_so_slow") if c else "-"
    ratio = "%.4f" % (num(r.get("sta_so_slow")) / num(x0)) if c and num(x0) and num(r.get("sta_so_slow")) else "-"
    print("\t".join(str(v) for v in [os.path.basename(d), key[0], key[1], key[2], st,
                                     c.get("hold") if c else "-", c.get("hold_exact_ps") if c else "-",
                                     c.get("hold_nfail_exact") if c else "-", r.get("hold", "-"),
                                     r.get("hold_exact_ps", "-"), r.get("hold_nfail_exact", "-"), x0,
                                     r.get("sta_so_slow", "-"), ratio, r.get("gls_at_p", "-"), r.get("gls_at_neg", "-"),
                                     r.get("hfix_before", "-"), r.get("hfix_after", "-"), r.get("hfix_detours", "-"),
                                     r.get("hfix_pass2", "-"), r.get("hfix_given_up", "-"), r.get("hfix_s", "-"), left,
                                     "; ".join(sorted(set(why))) or "-"]))
sys.stdout.flush()
e = sys.stderr
e.write("routes %d: status OK %d, not OK %d, no control row %d\n" % (tot["routes"], tot["ok"], len(tot["notok"]),
                                                                    tot["nocontrol"]))
for t in tot["notok"]:
    e.write("  not OK: %s\n" % t)
e.write("hold a21 -> arm (status OK, with a control row): %s\n" % ", ".join(
    "%s -> %s %d" % (k[0], k[1], v) for k, v in sorted(trans.items(), key=lambda kv_: (str(kv_[0][0]), str(kv_[0][1])))))
if ratios:
    e.write("sta_so_slow arm / a21: median %.4f, min %.4f, max %.4f; > 1.01 on %d routes\n" % (
        statistics.median(ratios), min(ratios), max(ratios), sum(1 for x in ratios if x > 1.01)))
e.write("GLS sample: at P PASS %d / FAIL %d; at P/2 FAIL %d / PASS %d\n" % (gls["p_pass"], gls["p_fail"],
                                                                            gls["neg_fail"], gls["neg_pass"]))
e.write("left failing (arm FAIL), checks < 0 by capture pin: %s\n" % (
    ", ".join("%s %d" % kv_ for kv_ in sorted(left_kinds.items())) or "none"))
e.write("nextpnr's reasons on those routes: %s\n" % ("; ".join("%s (%d routes)" % kv_ for kv_ in sorted(reasons.items()))
                                                    or "none"))
