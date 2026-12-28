#!/usr/bin/env python3
"""headline.py BF_TSV [KERNEL_TABLE_TSV] -- helper benchfall: the headline geomean (ours SLOW_MAX / Dynamatic 4.2 best
clock, kernels with in_best) with each measured kernel's ours SLOW_MAX replaced by its bench-fall-out figure (mean over the
seeds measured of kwin_bf / mean of kwin, applied to the table's ours_smax_ns; the table's seeds are the same routes when
every reported seed was measured -- said per kernel).  Unmeasured kernels unchanged.  Also the most the rule could ever
subtract on each measured kernel: every call minus its clear path (the (b1) figure)."""
import collections, csv, math, re, sys
bf = [r for r in csv.DictReader(open(sys.argv[1]), delimiter="\t") if r["corner"] == "smax" and r["bf_status"] == "ok"]
kt = sys.argv[2] if len(sys.argv) > 2 else "/tmp/bot/repo/research/data/v34/table_v341b/kernel_table.tsv"
T = {r["kernel"]: r for r in csv.DictReader(open(kt), delimiter="\t")}
RR = "/tmp/bot/repo/"
NVEC = {}
for k_, v_ in (("quadrec", "kernels/quadrec/vec.hex"), ("varshift", "kernels/varshift/vec.hex"), ("while_loop_3", "research/data/suite/vec/while_loop_3.hex"),
               ("test_memory_10", "research/data/suite/vec/test_memory_10.hex"), ("test_memory_12", "research/data/suite/vec/test_memory_12.hex")):
    L_ = open(RR + v_).read().splitlines()
    NVEC[k_] = sum(1 for l in L_ if l.startswith("// call")) if L_ and L_[0].startswith("// benchvec") else sum(1 for l in L_ if l.strip() and not l.startswith("//"))
by = collections.defaultdict(list)
for r in bf:
    by[r["kernel"]].append(r)
R = {}
print("| kernel | set | table form / seeds | seeds measured | ours SLOW_MAX ns (table) | measured mean kwin ns (full vector set) | bench fall out ns | ratio | (b1) bound: every call minus its clear path | ratio_best table -> bench fall out |")
print("|---|---|---|---|---|---|---|---|---|---|")
for k, rs in sorted(by.items()):
    t = T.get(k, {})
    kb = sum(int(r["kwin_ps"]) for r in rs) / len(rs)
    kc = sum(int(r["kwin_bf_ps"]) for r in rs) / len(rs)
    # against the table's figure (the full vector set): quadrec was measured on its 7 vectors with n <= 5 only (vvp does not
    # get through the n = 33 / 64 / 256 calls), so its ratio is 1 + mean delta / the table's window (the long calls
    # counted 0), and its bound adds one clear path for each unmeasured vector
    full = float(t["ours_smax_ns"]) * 1000 if t.get("ours_smax_ns") not in (None, "", "NA") else kb
    R[k] = 1 + (kc - kb) / full
    nfull = NVEC.get(k, 0)
    bnd = sum(max(nfull, int(r["bf_changed"].split("/")[1])) * int(r["bf_clrpath_ps"].split("..")[1]) for r in rs) / len(rs)
    kb, kc = (full, full + (kc - kb)) if abs(full - kb) > 0.01 * full else (kb, kc)
    rb = float(t["ratio_best"]) if t.get("ratio_best") not in (None, "", "NA") else None
    print("| %s | %s | %s / %s | %s | %s | %.1f | %.1f | %.5f | %.5f | %s |" % (
        k, t.get("set", "?"), t.get("ours_form", "?"), t.get("ours_seeds", "?"), ",".join(sorted(r["seed"] for r in rs)),
        t.get("ours_smax_ns", "?"), kb / 1000, kc / 1000, R[k], 1 - bnd / full, "%.4f -> %.4f" % (rb, rb * R[k]) if rb else "-"))


def geo(ks, adj):
    v = [float(T[k]["ratio_best"]) * (R.get(k, 1.0) if adj else 1.0) for k in ks]
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


ib = [k for k, r in T.items() if r.get("in_best") == "True"]
print("")
for lab, ks in (("the 37 + the validation 21", ib), ("the 37 only", [k for k in ib if T[k]["set"] == "h"]),
                ("validation only", [k for k in ib if T[k]["set"] == "v"])):
    a, b = geo(ks, False), geo(ks, True)
    print("- %s (%d kernels; measured here: %s): %.4f -> %.4f (x %.5f)" % (
        lab, len(ks), ",".join(sorted(k for k in ks if k in R)) or "none", a, b, b / a))
