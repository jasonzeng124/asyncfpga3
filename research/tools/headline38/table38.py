#!/usr/bin/env python3
"""table38.py OURS_TSV DYN_TSV [--once digitsum] -- the headline of PROGRAM.md (owner, 2026-12-03 20:30 UTC): ours /
Dynamatic, per-call time with each design at its GLS edge, same model, same input, geomean over the kernels.

  OURS_TSV  research/tools/ouredge/collect38.sh over ouredge38_a/b/c: per route lat_ship / lat_edge (ns, summed over
            the kernel's call set: per call the bench's latmin x 12 ns; the bench's start -> done, so it includes the
            host's handshake and done-synchronizer, a few 12 ns cycles per call).
  DYN_TSV   research/tools/dyn38/collect38.sh over dynedge38_a/b/c: per route edge_ps, cycles (the call set's summed
            cycles: dynamatic_est.py, equal to the exported Verilog's on every call, dyn_vsim) and nextpnr_ps.
            Per-call time at the edge = edge_ps x cycles (the circuit alone: no host overhead).
Both sides run the same vector file per kernel (suite_one.sh's case block = front.sh's choice, checked 38/38).
Per kernel: the mean over its routes (OK / EDGE / EDGE-AT-FLOOR rows only) on each side, then ours / Dynamatic.
Columns: the headline (both at the GLS edge, measured band), and the shipped column (ours as the flow ships it /
Dynamatic at nextpnr's sign-off period; not the headline), and ship / edge on each side.
--once K: drop kernel K (digitsum: the same circuit as digitdiv on both sides after the urem rewrite).
"""
import argparse, csv, math, statistics as st, sys

ap = argparse.ArgumentParser()
ap.add_argument("ours"); ap.add_argument("dyn")
ap.add_argument("--once", default="digitsum")
ap.add_argument("--target", type=float, default=1.5)
a = ap.parse_args()


def gmean(v):
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def rows(p):
    with open(p) as f:
        return list(csv.DictReader(f, delimiter="\t"))


ours, dyn = {}, {}
for r in rows(a.ours):
    if r.get("status") in ("EDGE", "EDGE-AT-FLOOR"):
        ours.setdefault(r["kernel"], []).append((float(r["lat_edge"]), float(r["lat_ship"]), r["seed"], r["status"]))
for r in rows(a.dyn):
    if r.get("status") == "OK":
        cyc = float(r["cycles"])
        dyn.setdefault(r["kernel"], []).append((float(r["edge_ps"]) * cyc / 1000.0, float(r["nextpnr_ps"]) * cyc / 1000.0,
                                                r["seed"]))
ks = sorted(set(ours) | set(dyn))
print("| kernel | routes ours / dyn | ours at edge (ns, call set) | Dynamatic at edge | **ours / Dynamatic at edge** |"
      " range (extreme routes) | ours ship | Dynamatic at nextpnr | shipped ratio | ours ship / edge | Dynamatic nextpnr / edge |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
H, S, M = [], [], []
for k in ks:
    if k == a.once:
        continue
    o, d = ours.get(k, []), dyn.get(k, [])
    if not o or not d:
        print("| %s | %d / %d | %s | %s | - | | | | | | |" % (k, len(o), len(d), "-" if not o else "%.0f" % st.mean(x[0] for x in o),
                                                          "-" if not d else "%.0f" % st.mean(x[0] for x in d)))
        continue
    oe, os_ = st.mean(x[0] for x in o), st.mean(x[1] for x in o)
    de, dn = st.mean(x[0] for x in d), st.mean(x[1] for x in d)
    h, s = oe / de, os_ / dn
    H.append(h); S.append(s)
    lo, hi = min(x[0] for x in o) / max(x[0] for x in d), max(x[0] for x in o) / min(x[0] for x in d)
    floor = " (floor)" if any(x[3] == "EDGE-AT-FLOOR" for x in o) else ""
    flag = " **>%.1f**" % a.target if h > a.target else ""
    print("| %s | %d / %d | %.0f%s | %.0f | **%.3f**%s | %.3f-%.3f | %.0f | %.0f | %.3f | %.3f | %.3f |" % (
        k, len(o), len(d), oe, floor, de, h, flag, lo, hi, os_, dn, s, os_ / oe, dn / de))
print()
print("geomean over %d kernels (%s counted once): **ours / Dynamatic, both at the GLS edge: %.3f**; shipped column %.3f"
      % (len(H), "digitdiv/" + a.once, gmean(H), gmean(S)))
print("kernels above %.1fx at the edge: %d (%s)" % (a.target, sum(h > a.target for h in H),
      ", ".join(k for k, h in zip([k for k in ks if k != a.once and ours.get(k) and dyn.get(k)], H) if h > a.target) or "-"))
