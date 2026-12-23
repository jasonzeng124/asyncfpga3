#!/usr/bin/env python3
"""pick.py MODE PLACEMENTS COLS... -- dynbuf_all's selection and table (helper dynbuf2). COLS: collect_cols.py outputs
(research/tools/static/collect_cols.py results/dynbuf_all? ... > cols_p1.tsv; pass 2 adds cols_p2.tsv).
  figure(kernel, placement, seed) = cycles over the suite call set (placements.tsv, the estimator's sum, = the exported
  Verilog's by dyn_vsim) x P (ps) / 1000 = ns per call set. P = sta_so_slow (the re-based table's headline: setup
  sign-off at the slow corner, no CRPR, before U; U = 3 % divides every figure alike and cannot move a pick).
MODE pick: on placer seed 1 ONLY, per kernel, over every candidate of every front (form) it has -- on-merges and every
  routed MILP placement -- the smallest figure is the pick (a tie goes to on-merges). Writes picks.txt lines
  "kernel staged" (MILP picks only: pass 2 routes their seeds 2-5) to stdout, and the decision per kernel to stderr.
  A kernel with a seed-1 row missing for some candidate is picked among the rest and the missing ones are listed.
MODE table: per kernel, the pick (by MODE pick's rule) and its held-out figure = mean over seeds 2-5 (n given), the
  on-merges held-out mean over seeds 2-5 IN THE PICK'S FORM, factor = pick / on-merges; also on sta_meas (typical
  silicon) as a sensitivity, whether the pick changes when chosen on sta_meas, and "edge: may improve" for a pick at
  the sweep's last CP step (0.25 or 1000), taken at the cap."""
import collections, sys

MODE, PLC = sys.argv[1:3]
COLS = sys.argv[3:]
plc = {}   # (kernel, staged-front-col) -> dict
for l in open(PLC):
    if l.startswith("#") or not l.strip():
        continue
    k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = l.rstrip("\n").split("\t")
    col = front if rep == "om" else "front_milp/" + staged
    plc[(k, col)] = dict(kernel=k, front=front, form=form, col=col, staged=staged, alg=alg, cp=cp, cycles=int(cyc), rep=rep)
per = collections.defaultdict(dict)   # (kernel, col) -> seed -> row dict
for f in COLS:
    hdr = None
    for l in open(f):
        p = l.rstrip("\n").split("\t")
        if hdr is None:
            hdr = p
            continue
        d = dict(zip(hdr, p))
        per[(d["kernel"], d["front"])][int(d["seed"])] = d


def fig(key, seed, col="sta_so_slow"):
    d = per.get(key, {}).get(seed)
    try:
        return plc[key]["cycles"] * float(d[col]) / 1000.0
    except (TypeError, KeyError, ValueError):
        return None


kernels = sorted({k for k, _ in plc})
picks = {}
for k in kernels:
    cands = [key for key in plc if key[0] == k]
    have = [(fig(key, 1), plc[key]["rep"] != "om", key) for key in cands if fig(key, 1) is not None]
    miss = [key[1] for key in cands if fig(key, 1) is None and plc[key]["rep"] != "alt"]   # alts count only if routed (wave alt)
    if not have:
        picks[k] = None
        print("%s: NO seed-1 figure (missing: %s)" % (k, " ".join(miss)), file=sys.stderr)
        continue
    have.sort()
    picks[k] = have[0][2]
    om_best = min((x for x in have if not x[1]), default=None)
    print("%s: pick %s (%s %s, %s) seed-1 figure %.1f ns; best on-merges %s %.1f; %d candidates, missing %d%s" % (
        k, have[0][2][1], plc[have[0][2]]["alg"], plc[have[0][2]]["cp"], plc[have[0][2]]["form"], have[0][0],
        om_best[2][1] if om_best else "-", om_best[0] if om_best else float("nan"), len(have), len(miss),
        (" (" + " ".join(miss) + ")") if miss else ""), file=sys.stderr)
if MODE == "pick":
    for k in kernels:
        if picks[k] and plc[picks[k]]["rep"] != "om":
            print(k, plc[picks[k]]["staged"])
    sys.exit(0)
# table
print("\t".join(["kernel", "pick", "algo", "CP", "form", "pick_cycles", "om_cycles", "n_pick", "n_om", "pick_ns_heldout",
                 "om_ns_heldout", "factor_so_slow", "factor_meas", "pick_on_meas_same", "edge"]))
for k in kernels:
    pk = picks[k]
    if pk is None:
        print("\t".join([k] + ["-"] * 14))
        continue
    omk = (k, plc[pk]["front"])
    hp = [fig(pk, s) for s in (2, 3, 4, 5) if fig(pk, s) is not None]
    ho = [fig(omk, s) for s in (2, 3, 4, 5) if fig(omk, s) is not None]
    hpm = [fig(pk, s, "sta_meas") for s in (2, 3, 4, 5) if fig(pk, s, "sta_meas") is not None]
    hom = [fig(omk, s, "sta_meas") for s in (2, 3, 4, 5) if fig(omk, s, "sta_meas") is not None]
    mp, mo = (sum(hp) / len(hp) if hp else None), (sum(ho) / len(ho) if ho else None)
    fm = (sum(hpm) / len(hpm)) / (sum(hom) / len(hom)) if hpm and hom else None
    alt = min(((fig(key, 1, "sta_meas"), key) for key in plc if key[0] == k and fig(key, 1, "sta_meas") is not None), default=(None, None))[1]
    print("\t".join(map(str, [k, pk[1], plc[pk]["alg"], plc[pk]["cp"], plc[pk]["form"], plc[pk]["cycles"], plc[omk]["cycles"] if omk in plc else "-",
                              len(hp), len(ho), "%.1f" % mp if mp else "-", "%.1f" % mo if mo else "-",
                              "%.3f" % (mp / mo) if mp and mo else "-", "%.3f" % fm if fm else "-", "yes" if alt == pk else "no",
                              # the sweep's caps: 0.25 is the last low step and 1000 the last high one, taken whatever
                              # their result -- a pick there may improve one step further
                              "edge: may improve" if plc[pk]["cp"] in ("0.25", "1000") else "-"])))
