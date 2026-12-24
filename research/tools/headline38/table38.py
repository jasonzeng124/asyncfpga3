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
--same A:B: kernel A is the same circuit as kernel B (default digitsum:digitdiv, on both sides after the urem
rewrite: identical hw.mlir up to the name, identical rows at equal seeds): A's routes join B's row, one per seed.
Diagnostic column (not the headline): ours less the bench's fixed offset, 3 host cycles (36 ns) per call: S_ISSUE's
cycle and the 2-flop synchronizer on o_req (cells/hw/gen_bench.py), which Dynamatic's cycle count does not carry. It is
read from the bench source, not measured; the quantization (latmin rounds up to 12 ns) is left in. Calls per kernel:
research/data/dynsil/k38_calls.tsv.
Since 2026-12-22 (owner 22:34 UTC, research/data/kwin/README.md): ours is the KERNEL WINDOW (kwin_edge / kwin (the ship run's), ps, from
edge_task.sh's result line) when every used row of OURS_TSV has both; the bench-inclusive figure (lat_*) is then a labelled
column ("with the bench's handshake") with its own ratio, for one table. Rows without it (every edge task before the
kernel-window bench): the table says "ours: bench-inclusive" at its head and is as before. --measure bench forces that.
"""
import argparse, csv, math, re, statistics as st, sys

ap = argparse.ArgumentParser()
ap.add_argument("ours"); ap.add_argument("dyn")
ap.add_argument("--same", default="digitsum:digitdiv")
ap.add_argument("--target", type=float, default=1.5)
ap.add_argument("--calls", default=__import__("os").path.join(__import__("os").path.dirname(__import__("os").path.abspath(__file__)),
                "../../data/dynsil/k38_calls.tsv"))
ap.add_argument("--offset-ns", type=float, default=36.0)
ap.add_argument("--measure", choices=("auto", "bench"), default="auto")
a = ap.parse_args()


def gmean(v):
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def rows(p):
    with open(p) as f:
        return list(csv.DictReader(f, delimiter="\t"))


calls = {l.split()[0]: int(l.split()[1]) for l in open(a.calls) if l.strip() and not l.startswith("#")}
same = dict(x.split(":") for x in a.same.split(",") if x)
ours, dyn = {}, {}
isnum = lambda x: bool(re.match(r"^\d+(\.\d+)?$", str(x or "")))
used = [r for r in rows(a.ours) if r.get("status") in ("EDGE", "EDGE-AT-FLOOR")]
KW = a.measure == "auto" and bool(used) and all(isnum(r.get("kwin_edge")) and isnum(r.get("kwin")) for r in used)
for r in used:
    # (edge, ship, seed, status, bench-inclusive edge): ours in ns, the kernel window when KW
    e, s_ = (float(r["kwin_edge"]) / 1000, float(r["kwin"]) / 1000) if KW else (float(r["lat_edge"]), float(r["lat_ship"]))
    ours.setdefault(same.get(r["kernel"], r["kernel"]), []).append((e, s_, r["seed"], r["status"], float(r["lat_edge"])))
for r in rows(a.dyn):
    if r.get("status") == "OK":
        cyc = float(r["cycles"])
        dyn.setdefault(same.get(r["kernel"], r["kernel"]), []).append((float(r["edge_ps"]) * cyc / 1000.0, float(r["nextpnr_ps"]) * cyc / 1000.0,
                                                r["seed"]))
def one_per_seed(v):
    seen, out = set(), []
    for x in v:
        if x[2] not in seen:
            seen.add(x[2]); out.append(x)
    return out
ours = {k: one_per_seed(v) for k, v in ours.items()}; dyn = {k: one_per_seed(v) for k, v in dyn.items()}
ks = sorted(set(ours) | set(dyn))
print("ours: %s\n" % ("the KERNEL WINDOW (core request rise -> done rise, GLS; research/data/kwin); the bench-inclusive figure "
                       "is the column \"with the bench's handshake\"" if KW else "bench-inclusive (latmin x 12 ns; these rows carry no kernel window)"))
print("| kernel | routes ours / dyn | ours at edge (ns, call set) | Dynamatic at edge | **ours / Dynamatic at edge** |"
      " range (extreme routes) | same, ours less 36 ns / call | ours with the bench's handshake / Dynamatic at edge | ours ship | Dynamatic at nextpnr | shipped ratio | ours ship / edge | Dynamatic nextpnr / edge |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
H, S, M, WB = [], [], [], []  # M: the diagnostic ratio; WB: ours with the bench's handshake / Dynamatic
for k in ks:
    o, d = ours.get(k, []), dyn.get(k, [])
    if not o or not d:
        print("| %s | %d / %d | %s | %s | - | | | | | | | | |" % (k, len(o), len(d), "-" if not o else "%.0f" % st.mean(x[0] for x in o),
                                                          "-" if not d else "%.0f" % st.mean(x[0] for x in d)))
        continue
    oe, os_ = st.mean(x[0] for x in o), st.mean(x[1] for x in o)
    de, dn = st.mean(x[0] for x in d), st.mean(x[1] for x in d)
    h, s = oe / de, os_ / dn
    m = (oe - a.offset_ns * calls[k]) / de if not KW else (st.mean(x[4] for x in o) - a.offset_ns * calls[k]) / de
    wb = st.mean(x[4] for x in o) / de
    H.append(h); S.append(s); M.append(m); WB.append(wb)
    lo, hi = min(x[0] for x in o) / max(x[0] for x in d), max(x[0] for x in o) / min(x[0] for x in d)
    floor = " (floor)" if any(x[3] == "EDGE-AT-FLOOR" for x in o) else ""
    flag = " **>%.1f**" % a.target if h > a.target else ""
    print("| %s | %d / %d | %.0f%s | %.0f | **%.3f**%s | %.3f-%.3f | %.3f | %.3f | %.0f | %.0f | %.3f | %.3f | %.3f |" % (
        k, len(o), len(d), oe, floor, de, h, flag, lo, hi, m, wb, os_, dn, s, os_ / oe, dn / de))
print()
print("geomean over %d kernels (one row for: %s): **ours / Dynamatic, both at the GLS edge: %.3f**; shipped column %.3f"
      % (len(H), ", ".join("%s as %s" % kv for kv in same.items()) or "none", gmean(H), gmean(S)))
print("diagnostic, ours%s less the bench's fixed %.0f ns per call: %.3f (not the headline)" % (
    " with the bench's handshake" if KW else "", a.offset_ns, gmean(M)))
print("ours with the bench's handshake / Dynamatic at edge (geomean; %s): %.3f" % (
    "the labelled column, for this table only" if KW else "= the headline here", gmean(WB)))
print("kernels above %.1fx at the edge: %d (%s)" % (a.target, sum(h > a.target for h in H),
      ", ".join(k for k, h in zip([k for k in ks if ours.get(k) and dyn.get(k)], H) if h > a.target) or "-"))
