#!/usr/bin/env python3
"""census_gain.py -- the predicted throughput gain of pipelining across calls, per kernel (helper pipe, 2026-12-23).

Joins census.tsv (structure), kwsum*.tsv (ours: per-vector GLS kernel windows of the shipped routes, meas corner, mean
over seeds; kwin_ship / kwin_ship_r30 farm results, npnr_a18 8eb763d9512916cd) and Dynamatic's cycle model outputs
(research/tools/suite/dynamatic_est.py, kept by trace38 / valslow / valslow2: fit cycles = a + cpi x iterations, II).

THE MODEL (stated, not fitted to any pipelined run; there is none yet).
Today one call costs, kernel-only and back to back:  T_seq = w + rtz   (w = the GLS kernel window, rtz = the kernel's
own return to zero once acked, the tail PROGRAM 4.2 charges).
Pipelined, with an admission rule that lets ONE call into a loop at a time (needed: see OVL / DYNB2B, overlapped calls
deadlock today on both sides), a call costs the time its loop is occupied; what overlaps with its neighbours is the
part of the call outside the loop: the input-to-loop and loop-to-output paths, and the input-side return to zero.
  o_hi = min(the call set's shortest window, 27 ns) (a call that runs ~0 trips: its whole window is outside a loop;
         27 ns = the largest 0-trip window measured) + 20 ns (M11,
         trace37/38: the entry token's return to zero starts at the bench's request fall, 20-28 ns per looping call);
         for a call set whose windows are all alike (min/max > 0.9: fixed trip count) w_min is not a 0-trip call, so
         o_hi = min(20 ns (a typical 0-trip window, 9.4-27 ns over 27 kernels) + 20 ns, half the call).
  o_lo = 0 (nothing but the rtz overlaps).
  T_pipe(v) = max(w_v - o, EPS), EPS = 6 ns (one output-stage four-phase cycle, README's 5.4-5.9 ns fast-source
         interval of a one-stage routed pipe).
  gain = sum(w + rtz) / sum(T_pipe), range [o_lo, o_hi].
Straight-line kernels: measured pre-route (overlap_sim.py) today = 1.00 (they hold one call); the pipelined form needs
stages (README: a stage's four-phase cycle floor ~5.5 ns routed): gain = (D + h + rtz) / (D/k + h), h = 5.5 ns.
"""
import collections, os, re, statistics as st, sys

P = "/tmp/bot/tmp/pipe"
R = "/tmp/bot/repo"
cen = {}
lines = [l.rstrip("\n").split("\t") for l in open(os.path.join(P, "census.tsv")) if not l.startswith("#")]
hdr = lines[0]
for r in lines[1:]:
    d = dict(zip(hdr, r))
    cen[d["kernel"]] = d
kw = {}
for f in ("kwsum.tsv", "kwsum30.tsv"):
    for l in open(os.path.join(P, f)):
        p = l.rstrip("\n").split("\t")
        if p[0] in ("set",) or len(p) < 11:
            continue
        kw.setdefault(p[1], p)   # kwin_ship first, r30 only for what it lacks
# per-vector windows again (for the per-vector model)
def vectors(k):
    import glob
    out = []
    rows = [l.rstrip("\n").split("\t") for l in open("/tmp/bot/tmp/wt_pipe/research/data/kwin/routes_kw.tsv") if not l.startswith("#")]
    for r in rows:
        if r[2] == k and r[0] != "-":
            f = os.path.join(P, "kw", r[0] + ".meas.tsv")
            if os.path.exists(f):
                v = [l.split("\t") for l in open(f) if not l.startswith("#") and l.strip()]
                if v:
                    out.append(([int(x[3]) / 1000 for x in v], [int(x[5]) / 1000 if x[5].isdigit() else 0 for x in v]))
    if not out:
        for f in glob.glob(os.path.join(P, "kw30", k + "_s*.tsv")):
            v = [l.split("\t") for l in open(f) if not l.startswith("#") and l.strip()]
            if v:
                out.append(([int(x[3]) / 1000 for x in v], [int(x[5]) / 1000 if x[5].isdigit() else 0 for x in v]))
    if not out:
        return None
    nc = min(len(x[0]) for x in out)
    w = [st.mean(x[0][i] for x in out) for i in range(nc)]
    z = [st.mean(x[1][i] for x in out) for i in range(nc)]
    return w, z

EPS, M11, C0, C0MAX = 6.0, 20.0, 20.0, 27.0
def gain(w, z):
    wmin, wmax = min(w), max(w)
    fixed = wmin / wmax > 0.9
    # the shortest call stands for a 0-trip call only up to the largest 0-trip window measured (27 ns); a fixed-trip
    # set has no 0-trip call: there the loop is taken to hold at least half of every call
    o_hi = min(wmin, C0MAX) + M11
    seq = sum(a + b for a, b in zip(w, z))
    lo = seq / sum(max(a, EPS) for a in w)
    if fixed:
        hi = seq / sum(max(a - min(C0 + M11, a / 2), EPS) for a in w)
        mid = seq / sum(max(a - min(C0 + M11, a / 2) / 2, EPS) for a in w)
    else:
        hi = seq / sum(max(a - o_hi, EPS) for a in w)
        mid = seq / sum(max(a - o_hi / 2, EPS) for a in w)
    return lo, mid, hi, fixed

# Dynamatic: its cycle model's fit (a = per-call cycles outside the loops, cpi, II lower bound, back-edge interval)
def dyn_est(k):
    cands = [os.path.join(R, "research/data/trace38/out/dynall", k + ".est.txt")] + \
            [os.path.join(R, "research/data/validation/trace", d, "out", f) for d in ("valslow", "valslow2")
             for f in (k + ".est.txt", k + "_x2.est.txt", k + "_u4.est.txt", k + "_p8.est.txt")]
    for f in cands:
        if os.path.exists(f):
            t = open(f).read()
            a = re.search(r"fit over \d+ calls: cycles = ([\d.]+)", t)
            cpi = re.search(r"cycles per iteration: ([\d.]+)", t)
            iib = re.search(r"ANY buffer placement \(loop recurrences\): ([^\n]*)", t)
            calls = [int(x) for x in re.findall(r"\bcycles\s+(\d+)\s+result", t)]
            return dict(a=float(a.group(1)) if a else None, cpi=float(cpi.group(1)) if cpi else None,
                        iib=iib.group(1).strip() if iib else "-", calls=calls, src=os.path.relpath(f, R))
    return None

def dyn_gain(d):
    """Dynamatic pipelined with one call per loop: the a-cycles outside the loops overlap (upper), nothing (lower)."""
    if not d or not d["calls"]:
        return None
    seq = sum(d["calls"])
    a = d["a"] if d["a"] is not None else 4.0
    hi = seq / sum(max(c - a, 1) for c in d["calls"])
    return 1.0, hi

out = []
cols = ["set", "kernel", "form", "class", "mem", "ncalls", "call_mean_ns", "call_min_ns", "rtz_ns", "ours_gain_lo",
        "ours_gain_mid", "ours_gain_hi", "fixed_trip", "dyn_a_cyc", "dyn_cpi", "dyn_ii_bound", "dyn_gain_hi",
        "ff_heavy", "rec_heavy", "multi_iter", "ring_min", "amerge", "hdr_amerge"]
for k, c in cen.items():
    row = dict(set=c["set"], kernel=k, form=c["form"], cls=c["class"], mem=c["mem"])
    v = vectors(k)
    if v:
        w, z = v
        lo, mid, hi, fixed = gain(w, z)
        row.update(ncalls=len(w), call_mean_ns="%.1f" % st.mean(w), call_min_ns="%.1f" % min(w),
                   rtz_ns="%.2f" % st.mean(z), ours_gain_lo="%.3f" % lo, ours_gain_mid="%.3f" % mid,
                   ours_gain_hi="%.3f" % hi, fixed_trip="yes" if fixed else "no")
    else:
        row.update(ncalls="-", call_mean_ns="-", call_min_ns="-", rtz_ns="-", ours_gain_lo="-", ours_gain_mid="-",
                   ours_gain_hi="-", fixed_trip="-")
    d = dyn_est(k)
    dg = dyn_gain(d)
    row.update(dyn_a_cyc=("%.1f" % d["a"]) if d and d["a"] is not None else "-",
               dyn_cpi=("%.2f" % d["cpi"]) if d and d["cpi"] else "-", dyn_ii_bound=d["iib"] if d else "-",
               dyn_gain_hi=("%.3f" % dg[1]) if dg else "-")
    ff, rec = c.get("ff_heavy", "-"), c.get("rec_heavy", "-")
    ffc = int(c["ff_compute"]) if c.get("ff_compute", "-").isdigit() else 0
    recc = int(c["rec_compute"]) if c.get("rec_compute", "-").isdigit() else 0
    if c["class"].startswith("straight") or c.get("nscc") == "0":
        mi = "n/a (no loop)"
    elif ff != "-" and ("load" in ff or "muli" in ff or "div" in ff or "store" in ff):
        mi = "YES: %s off the recurrences" % ff
    elif ffc > 0 and ffc >= recc / 4:
        mi = "partly: %d of %d ops off the recurrences" % (ffc, ffc + recc)
    else:
        mi = "no: %d of %d ops on the recurrences" % (recc, ffc + recc)
    row.update(ff_heavy=ff, rec_heavy=rec, multi_iter=mi, ring_min=c.get("ring_min", "-"), amerge=c.get("amerge", "-"),
               hdr_amerge=c.get("hdr_amerge", "-"))
    row["class"] = row.pop("cls")
    out.append(row)
with open(os.path.join(P, "census_gain.tsv"), "w") as f:
    f.write("# census_gain.py (helper pipe, %s): model in the script's docstring; ours = GLS kernel windows of the shipped routes\n" % "2026-12-23")
    f.write("\t".join(cols) + "\n")
    for r in out:
        f.write("\t".join(str(r.get(c, "-")) for c in cols) + "\n")
for r in out:
    print("%-2s %-20s %-5s %-12s %-3s n=%-3s mean=%-8s min=%-7s rtz=%-5s ours %s/%s/%s fixed=%s | dyn a=%s cpi=%s IIb=%s g<=%s | %s" % (
        r["set"], r["kernel"], r["form"], r["class"], r["mem"], r["ncalls"], r["call_mean_ns"], r["call_min_ns"], r["rtz_ns"],
        r["ours_gain_lo"], r["ours_gain_mid"], r["ours_gain_hi"], r["fixed_trip"], r["dyn_a_cyc"], r["dyn_cpi"],
        r["dyn_ii_bound"][:20], r["dyn_gain_hi"], r["multi_iter"]))
