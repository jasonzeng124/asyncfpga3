#!/usr/bin/env python3
"""pick.py MODE PLACEMENTS COLS... --refused REFUSED [--refused ...] -- dynbuf_all's selection and table (helper
dynbuf2). COLS: collect_cols.py outputs (research/tools/static/collect_cols.py results/dynbuf_all? ... --refused
refused_p1.tsv > cols_p1.tsv; pass 2 adds cols_p2.tsv / refused_p2.tsv). REFUSED (required): collect_cols.py's
--refused rows, the routes it did not use (CONTROL-FAILED, NO-CHECK: GLS-FAILED / REBUILD-FAILED, ...): PROGRAM 4.2
"refusals stay as rows". A refused route is never a figure and never the pick; it is counted per kernel (the decision
line, the table's 'refused' column) and is a row of the table (row=refused: its placement, seed, status, reason). A
refusal whose route also has an OK row (a rerun) is shown as row=refused-superseded and not counted.
  figure(kernel, placement, seed) = cycles over the suite call set (placements.tsv, the estimator's sum, = the exported
  Verilog's by dyn_vsim) x P (ps) / 1000 = ns per call set. P = --col, default sta_so_crpr_u: the re-based table's
  headline Dynamatic sign-off (kernel_table.py: setup at the slow corner, CRPR, U = 3 % of P). Until 2026-12-24 it was
  sta_so_slow (no CRPR, before U); CRPR is not uniform across routes, so the column can move a pick (weekly review
  2026-12-24 16:20, item 1a: crpr_u / slow median 1.022 on the held-out routes). --col sta_so_slow gives the old picks.
MODE pick: on placer seed 1 ONLY, per kernel, over every candidate of every front (form) it has -- on-merges and every
  routed MILP placement, reps and alts alike (placements.tsv 'rep'; the alt wave's rows are pass-2 rows like f20 / f22
  rows: PROGRAM 4.2, config C, research/tools/dynbuf/pass2.py) -- the smallest figure is the pick (a tie goes to
  on-merges). Writes picks.txt lines
  "kernel staged" (MILP picks only: pass 2 routes their seeds 2-5) to stdout, and the decision per kernel to stderr.
  A kernel with a seed-1 row missing for some candidate is picked among the rest and the missing ones are listed.
MODE table: per kernel, the pick (by MODE pick's rule) and its held-out figure = mean over seeds 2-5 (n given), the
  on-merges held-out mean over seeds 2-5 IN THE PICK'S FORM, factor = pick / on-merges; also on sta_meas (typical
  silicon) as a sensitivity, whether the pick changes when chosen on sta_meas, and the edge column.
EDGE (audit T272 A4-6c; --arms = stage2.py's arms_all.tsv, required): the grid is the CPs actually TRIED for the pick's
  kernel/front and algorithm (every arm of arms_all.tsv: ok, infeasible or failed), read from the data, never a list
  here. The picked placement spans the CPs of its arms (placements.tsv 'arms': the same hw.mlir). No tried CP below
  that span -> "edge: may improve: CP <0.75 x its lowest>" (2 -> 1.5); none above -> "edge: may improve: CP <1.5 x
  its highest>" (100 -> 150); a neighbour tried CP more than 1.5x away (the grid's doubling steps, 8 -> 100) ->
  "refine: CP <midpoint>" (8|16 -> 12, 64|100 -> 82). An edge is closed once its next step was tried, whatever its
  result (an infeasible CP 1.5 closes the low edge). --next FILE (any mode) writes those CPs per pick as
  "kernel front algo cps why" rows: mk_milp_tasks.py --cps FILE turns them into milp_tasks rows for a dynbuf_milp-style
  request (same body), after which stage2 / mkreq / pick run again on the larger grid.
PORT B (audit T272 A4-3; PROGRAM 4.2 "port B for Dynamatic where ours has them": ours always has bd_mem2p): on every
  store kernel, the port-B wrapper (WRAP38_PORTB=1) of a placement is a candidate of its own, '<col>+portb', next to the
  wrapper its wave routed, and is picked by the same rule (seed-1 figure; a tie goes to on-merges, then to the wave's
  wrapper). --portb-cols / --portb-refused: collect_cols.py on the port-B-only waves (dynbuf_ompb for on-merges,
  dynbuf_pb* for MILP placements); a placement whose RTL scan forced port B is routed so by its own wave and needs none.
  The factor's on-merges baseline (table: om_used) is the pick's form's on-merges candidate picked by the same rule
  over both wrappers. --portb-next FILE (needs --scan rtl_scan.tsv) writes the port-B rows still to route, "kernel col
  seeds why": seed 1 of every store placement of the wave's default wrapper (scan 'default', env without
  WRAP38_PORTB=1) whose seed-1 figure is within PORTB_WITHIN of its kernel's best seed-1 figure (a placement further
  away cannot win by port B unless port B gains more than any of the 82 on-merges pairs did), and the on-merges port-B
  seeds 1-5 that have no row; mkreq.py WAVE pb routes them. Pick-mode lines of a MILP port-B pick end in ' portb'
  (mkreq.py WAVE pick routes its seeds 2-5 with WRAP38_PORTB=1)."""
import argparse, collections, sys

ap = argparse.ArgumentParser()
ap.add_argument("mode", choices=("pick", "table"))
ap.add_argument("placements")
ap.add_argument("cols", nargs="+")
ap.add_argument("--refused", action="append", required=True,
                help="collect_cols.py --refused file (the routes not used, with status and reason)")
ap.add_argument("--col", default="sta_so_crpr_u", help="the period column of the figure (default sta_so_crpr_u, the "
                "re-based table's headline sign-off; sta_so_slow = the figure before 2026-12-24)")
ap.add_argument("--arms", required=True, help="stage2.py's arms_all.tsv: every arm tried (the CP grid of the edge rule)")
ap.add_argument("--next", help="write the next CP steps of each flagged pick here (kernel front algo cps why)")
ap.add_argument("--portb-cols", action="append", default=[], help="collect_cols.py table of port-B-only routes")
ap.add_argument("--portb-refused", action="append", default=[], help="collect_cols.py --refused file of those waves")
ap.add_argument("--scan", help="rtl_scan.tsv (which MILP placements have a store memory, and the scan's wrapper)")
ap.add_argument("--portb-next", help="write the port-B rows still to route here (kernel col seeds why)")
A = ap.parse_args()
if A.portb_next and not A.scan:
    ap.error("--portb-next needs --scan")
# the largest per-seed port-B gain over the 82 on-merges (default, port B) pairs of dynbuf_ompb was 13.7 % (edn_fir
# front_val_u4 seed 3: cols_om.tsv vs cols_ompb.tsv, sta_so_slow); 20 % leaves a margin above it
PORTB_WITHIN = 0.20
MODE, PLC, COLS = A.mode, A.placements, A.cols
plc = {}   # (kernel, staged-front-col) -> dict
for l in open(PLC):
    if l.startswith("#") or not l.strip():
        continue
    k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = l.rstrip("\n").split("\t")
    col = front if rep == "om" else "front_milp/" + staged
    plc[(k, col)] = dict(kernel=k, front=front, form=form, col=col, staged=staged, alg=alg, cp=cp, cycles=int(cyc), rep=rep,
                         arms=arms, env=env, wrap="wave")
tried = collections.defaultdict(set)   # (kernel, front, algo) -> every CP tried (any status)
for l in open(A.arms):
    if l.startswith("#") or not l.strip():
        continue
    p = l.rstrip("\n").split("\t")
    if p[4] in ("fpga20", "fpl22") and p[5] != "-":
        tried[(p[0], p[1], p[4])].add(float(p[5]))


def edge(key):
    """the edge rule (see the docstring): (text, [next CPs])"""
    pl = plc[key]
    if pl["rep"] == "om":
        return "-", []
    span = [float(a.rsplit("_", 1)[1]) for a in pl["arms"].split(",") if a.startswith(pl["alg"] + "_")] or [float(pl["cp"])]
    lo, hi = min(span), max(span)
    t = tried.get((pl["kernel"], pl["front"], pl["alg"]), set()) | set(span)
    below, above = [c for c in t if c < lo], [c for c in t if c > hi]
    ed, rf = [], []
    if not below:
        ed.append(lo * 0.75)
    elif lo / max(below) > 1.5:
        rf.append((lo + max(below)) / 2)
    if not above:
        ed.append(hi * 1.5)
    elif min(above) / hi > 1.5:
        rf.append((hi + min(above)) / 2)
    g = lambda v: "%g" % round(v, 2)
    txt = "; ".join((["edge: may improve: CP " + " ".join(map(g, ed))] if ed else []) +
                    (["refine: CP " + " ".join(map(g, rf))] if rf else []))
    return txt or "-", [g(v) for v in sorted(ed + rf)]


def tsv(f):
    hdr = None
    for l in open(f):
        p = l.rstrip("\n").split("\t")
        if hdr is None:
            hdr = p
            continue
        yield dict(zip(hdr, p))


def portb_key(k, front):
    """the port-B candidate of placement (k, front): a copy of its placements row (same cycles: the wrapper is not the
    circuit; judge38 checks the cycles against the estimator)"""
    key = (k, front + "+portb")
    if key not in plc and (k, front) in plc:
        plc[key] = dict(plc[(k, front)], col=key[1], wrap="portb")
    return key


per = collections.defaultdict(dict)   # (kernel, col) -> seed -> row dict
for f in COLS:
    for d in tsv(f):
        per[(d["kernel"], d["front"])][int(d["seed"])] = d
for f in A.portb_cols:
    for d in tsv(f):
        per[portb_key(d["kernel"], d["front"])][int(d["seed"])] = d
ref = collections.defaultdict(list)   # (kernel, col) -> refused routes (dicts with seed, status, reason, superseded)
for f, pb in [(f, False) for f in A.refused] + [(f, True) for f in A.portb_refused]:
    for d in tsv(f):
        if pb:
            d["front"] = portb_key(d["kernel"], d["front"])[1]
        try:
            seed = int(d["seed"])
        except ValueError:
            seed = None
        d["superseded"] = seed is not None and seed in per.get((d["kernel"], d["front"]), {})
        ref[(d["kernel"], d["front"])].append(d)


def refused_seed(key, seed):
    return [r for r in ref.get(key, []) if r["seed"] == str(seed) and not r["superseded"]]


def refused_counts(k):
    c = collections.Counter(r["status"] for key, rs in ref.items() if key[0] == k for r in rs if not r["superseded"])
    return ",".join("%s:%d" % x for x in sorted(c.items())) or "0"


def fig(key, seed, col=None):
    col = col or A.col
    d = per.get(key, {}).get(seed)
    try:
        return plc[key]["cycles"] * float(d[col]) / 1000.0
    except (TypeError, KeyError, ValueError):
        return None


kernels = sorted({k for k, _ in plc} | {k for k, _ in ref})
picks = {}
for k in kernels:
    cands = [key for key in plc if key[0] == k]
    have = [(fig(key, 1), plc[key]["rep"] != "om", plc[key]["wrap"] == "portb", key) for key in cands if fig(key, 1) is not None]
    rf1 = ["%s[%s]" % (key[1], refused_seed(key, 1)[0]["status"]) for key in cands
           if fig(key, 1) is None and refused_seed(key, 1)]
    # every placement is a candidate, alts too (PROGRAM 4.2 "each side takes its best per kernel by its own static
    # time"; config C, 2026-12-24): an alt without a seed-1 row is missing like a rep, never silently out of the pick
    miss = [key[1] for key in cands if fig(key, 1) is None and not refused_seed(key, 1)]
    rtxt = "; refused routes %s%s" % (refused_counts(k), (", seed 1 of: " + " ".join(rf1)) if rf1 else "")
    if not have:
        picks[k] = None
        print("%s: NO seed-1 figure (missing: %s)%s" % (k, " ".join(miss), rtxt), file=sys.stderr)
        continue
    have.sort()
    have = [(x[0], x[1], x[3]) for x in have]
    picks[k] = have[0][2]
    om_best = min((x for x in have if not x[1]), default=None)
    print("%s: pick %s (%s %s, %s) seed-1 figure %.1f ns; best on-merges %s %.1f; %d candidates, missing %d%s%s" % (
        k, have[0][2][1], plc[have[0][2]]["alg"], plc[have[0][2]]["cp"], plc[have[0][2]]["form"], have[0][0],
        om_best[2][1] if om_best else "-", om_best[0] if om_best else float("nan"), len(have), len(miss),
        (" (" + " ".join(miss) + ")") if miss else "", rtxt), file=sys.stderr)
if A.next:
    with open(A.next, "w") as fo:
        fo.write("# kernel\tfront\talgo\tcps\twhy (pick.py --next: the next CP steps of each seed-1 pick the edge rule flags)\n")
        for k in kernels:
            if picks[k]:
                txt, cps = edge(picks[k])
                if cps:
                    fo.write("\t".join([k, plc[picks[k]]["front"], plc[picks[k]]["alg"], ",".join(cps),
                                         "pick %s (CP span of its arms %s): %s" % (picks[k][1], plc[picks[k]]["arms"], txt)]) + "\n")
if A.portb_next:
    scan = {}
    for l in open(A.scan):
        if l.strip() and not l.startswith("#"):
            x = l.rstrip("\n").split("\t")
            scan[(x[0], x[2])] = x[8]
    with open(A.portb_next, "w") as fo:
        fo.write("# kernel\tcol\tseeds\twhy (pick.py --portb-next: port-B rows still to route; PORTB_WITHIN %.2f)\n" % PORTB_WITHIN)
        for k in kernels:
            best = min((x for x in (fig(key, 1) for key in plc if key[0] == k) if x is not None), default=None)
            for key in sorted(x for x in plc if x[0] == k and plc[x]["wrap"] == "wave"):
                pl, pbk = plc[key], (k, key[1] + "+portb")
                done = set(per.get(pbk, {})) | {int(r["seed"]) for r in ref.get(pbk, []) if r["seed"].isdigit()}
                if pl["rep"] == "om":
                    if pbk in plc and {1, 2, 3, 4, 5} - done:   # an on-merges store front of dynbuf_ompb
                        fo.write("%s\t%s\t%s\ton-merges port B: seeds without a row\n" % (
                            k, key[1], ",".join(map(str, sorted({1, 2, 3, 4, 5} - done)))))
                    continue
                f1 = fig(key, 1)
                if scan.get(key) != "default" or "WRAP38_PORTB=1" in pl["env"] or 1 in done or f1 is None or best is None:
                    continue
                if f1 <= best * (1 + PORTB_WITHIN):
                    fo.write("%s\t%s\t1\tseed-1 figure %.1f ns within %.0f %% of the kernel's best %.1f\n" % (
                        k, key[1], f1, 100 * PORTB_WITHIN, best))
if MODE == "pick":
    for k in kernels:
        if picks[k] and plc[picks[k]]["rep"] != "om":
            print(k, plc[picks[k]]["staged"] + (" portb" if plc[picks[k]]["wrap"] == "portb" else ""))
    sys.exit(0)
# table
# columns 1-15: the pick row; 16-20: row = pick | refused | refused-superseded, refused = the kernel's refused routes
# by status (superseded ones not counted), status, seeds (pick row: the reported figure's refused held-out seeds;
# refused row: its seed), reason
print("\t".join(["kernel", "pick", "algo", "CP", "form", "pick_cycles", "om_cycles", "n_pick", "n_om", "pick_ns_heldout",
                 "om_ns_heldout", "factor_signoff", "factor_meas", "pick_on_meas_same", "edge",
                 "row", "refused", "status", "seeds", "reason", "om_used"]))


def refused_rows(k):
    for key in sorted(x for x in ref if x[0] == k):
        pl = plc.get(key, {})
        for r in sorted(ref[key], key=lambda r: (r["seed"], r["status"])):
            print("\t".join(map(str, [k, key[1], pl.get("alg", "-"), pl.get("cp", "-"), pl.get("form", r.get("form", "-")),
                                       pl.get("cycles", "-")] + ["-"] * 9 +
                                 ["refused-superseded" if r["superseded"] else "refused", "-", r["status"], r["seed"],
                                  r["reason"] + ("" if key in plc else " (not a candidate in PLACEMENTS)"), "-"])))


for k in kernels:
    pk = picks[k]
    if pk is None:
        print("\t".join([k] + ["-"] * 14 + ["pick", refused_counts(k), "NO-PICK", "-", "no candidate has a seed-1 figure", "-"]))
        refused_rows(k)
        continue
    # the on-merges baseline: the pick's form's on-merges candidate, over both wrappers, by the pick's own rule
    oms = [(k, plc[pk]["front"]), (k, plc[pk]["front"] + "+portb")]
    omk = min((x for x in oms if x in plc and fig(x, 1) is not None), key=lambda x: (fig(x, 1), plc[x]["wrap"] == "portb"),
              default=oms[0])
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
                              edge(pk)[0],
                              "pick", refused_counts(k), "OK",
                              " ".join("%s:s%d" % (w, s) for w, key in (("pick", pk), ("om", omk)) for s in (2, 3, 4, 5)
                                       if refused_seed(key, s)) or "-", "-", omk[1]])))
    refused_rows(k)
