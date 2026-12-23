#!/usr/bin/env python3
"""kernel_table.py -- THE re-based static, kernel-only table (research/PROGRAM.md 4.1 / 4.2, section 5 item 3), built
from whatever results exist when it runs (research/tools/static/mk_kernel_table.sh gathers them).  One row per kernel of
the 37 headline kernels (digitsum's routes join digitdiv's, table38.py's convention) and the 21 validation kernels, or
the stated reason it has none.  Nothing here is measured: it reads result files and says what is missing.

THE TWO SIDES (both static, both kernel-only, both from prjxray's delay data):
  ours        the GLS kernel window (core request rise -> done rise, summed over the call set) of the route AS SHIPPED,
              lines as the static sizing rule set them (research/data/kwin: kw_task.sh; table_kw.py rows, status OK =
              the generator's run checked against vvp, both verdicts PASS, both windows whole).
              HEADLINE column: every arc at SLOW_MAX (kwin_smax_ns).  Typical-silicon column: the measured band
              (kwin_meas_ns: one board's calibration).
  Dynamatic   cycles (the call set's, from the routed export's own est.txt: collect_dyn_routes.py) x its static period
              on the same nextpnr binary as our shipped flow (npnr_a21, dyn_cols_a21.tsv / collect_cols.py):
              HEADLINE column: sta_smax (dyn_sta.py with every arc at SLOW_MAX, ideal clock: no clock-path skew, no
              uncertainty -- the figure most favourable to Dynamatic at that corner); SIGN-OFF column: sta_so_crpr_u
              (setup at the slow corner, launch clock / data at SLOW_MAX, capture clock at SLOW_MIN, CRPR, clock
              uncertainty U = 3 % of the period -- audit T270 ST18's assumption, the PS7 FCLK jitter value not found);
              typical-silicon column: sta_meas (the measured band, with the DSP fill).
  ratio       ours / Dynamatic per kernel (each side's mean over its picked form's seeds), geomean over kernels; every
              ratio names both corners.  No 1.155 / 8.5 % guard on either side: ours carries what the sizing rule puts
              in its lines (nothing is added or removed here); Dynamatic carries nothing at sta_smax and its clock paths
              + U in the sign-off column.
FORMS (PROGRAM 4.2): each side takes, per KERNEL, its form with the smallest mean SLOW_MAX time over the kernel's full
seed set (forms_table.pick_full: a form competes only with an OK row on every seed on which any form of that kernel
has an OK row; a partial form is listed, never picked).  The typical-silicon column uses the same picks.  Dynamatic's
menu: every (form, front) routed on a21 (x2 fronts front / front_v20 / front_v22 / front_val, x4 front_u4 /
front_val_u4, p8, u8 / u8b); for a kernel whose INPUT v32 changed (research/data/v32/changed.tsv dyn_rebuild=yes:
ifconv) only the v32 input (front_v32), the same input as ours.  NOT on the menu: Dynamatic's rolled C (not routed on
a21; a sensitivity line estimates it from the 6e5d routes) and its timing-driven buffering (dynbuf: a sensitivity
column, the sample only, until dynbuf2's rows land).
CLEAN (ours): every seed of the picked form OK, no shipped route of that form failing (SHIP-FAILED), and EVERY seed of the
pick RE-JUDGED CLEAN by the static rule under the landed code (--rejudge: research/tools/static/rj_task.sh's verdicts,
collect_rejudge.py; --rejudge-code: research/tools/static/rule_code.sh of the checkout building the table).  A seed
re-judged NOT-CLEAN, RULE-FAILED, REBUILD-FAILED or NO-CHECK under that code makes the kernel NOT-CLEAN (PROGRAM 4.3: a
check that did not run is not a pass).  A seed with no re-judge row, or one made under another rule code, is NOT
re-judged: the kernel is then NOT-CLEAN if it is a memory kernel (a handshake mem_controller in its x2 fixture: before
0647ce6577 no memory kernel could be CLEAN, its I-capture rows had no measuring rule) and PROVISIONAL otherwise (its
shipped CLEAN predates the landed gates); never CLEAN by default.  (Until 12-23 the rule was "not a memory kernel".)
NOT-CLEAN rows are shown and left out of the geomean."""
import argparse
import collections
import csv
import math
import os
import re
import statistics as stt
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from forms_table import full_set, pick_full  # noqa: E402

ap = argparse.ArgumentParser()
ap.add_argument("--ours", action="append", default=[], help="LABEL=table_kw.py --out-tsv file (later files fill / replace)")
ap.add_argument("--planned", action="append", default=[], help="LABEL=routes file (routes_kw.tsv format) of a request whose "
                "results are not all in: its routes without an OK row are 'waiting LABEL'")
ap.add_argument("--ours-area", action="append", default=[], help="collect_ours_area.py table (area of our shipped routes)")
ap.add_argument("--dyn-cols", action="append", default=[], help="collect_cols.py table (dyn_cols_a21.tsv, dyn_cols_v32.tsv)")
ap.add_argument("--dyn-info", required=True, help="collect_dyn_routes.py table (cycles, area, status per route)")
ap.add_argument("--dyn-npnr", default="e5015ac1c00ecc25", help="the nextpnr Dynamatic must be routed with (our flow's)")
ap.add_argument("--dynbuf", action="append", default=[], help="a dynbuf directory (routes.tsv + arms.tsv)")
ap.add_argument("--rolled", action="append", default=[], help="6e5d rolled-C rows (headline38/dyn.tsv): sensitivity only")
ap.add_argument("--v32-changed", default="research/data/v32/changed.tsv")
ap.add_argument("--calls", action="append", default=["research/data/dynsil/k38_calls.tsv",
                                                      "research/data/validation/table/calls.tsv"])
ap.add_argument("--refusals", default="research/data/validation/table/refusals.txt")
ap.add_argument("--headline", default="research/data/kwin/routes_kw.tsv", help="the 37 = its set-h kernels")
ap.add_argument("--validation", default="research/data/validation/table/calls.tsv")
ap.add_argument("--same", default="digitsum:digitdiv")
ap.add_argument("--suite", default="research/tools/suite/kernels.txt", help="the compiler suite: its kernels outside the 37 / 21 get a row with the reason")
ap.add_argument("--extra-refusal", action="append", default=[], help="K=reason (a refusal not in refusals.txt)")
ap.add_argument("--rejudge", action="append", default=[], help="collect_rejudge.py table (the static re-judge of our "
                "shipped routes, rj_task.sh); later files replace earlier rows of the same route")
ap.add_argument("--rejudge-code", default=None, help="the rule code (rule_code.sh) a re-judge row must carry to count; "
                "unset: no row counts (every kernel is 'not re-judged')")
ap.add_argument("--md", required=True)
ap.add_argument("--tsv", required=True)
ap.add_argument("--title", default="")
a = ap.parse_args()
same = dict(x.split(":") for x in a.same.split(",") if x)


def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if l.strip() and not l.startswith("#")), delimiter="\t"))


def num(x):
    try:
        v = float(x)
        return v if math.isfinite(v) else None
    except (TypeError, ValueError):
        return None


def gmean(v):
    v = [x for x in v if x and x > 0]
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def jk(k):
    return same.get(k, k)


def skey(k, s):
    return s if jk(k) == k else "%s/%s" % (s, k)


# ---------------- kernels ----------------
H37 = []
for l in open(a.headline):
    f = l.rstrip("\n").split("\t")
    if not l.startswith("#") and len(f) > 3 and f[1] == "h" and jk(f[2]) not in H37:
        H37.append(jk(f[2]))
VAL = [l.split()[0] for l in open(a.validation) if l.strip() and not l.startswith("#")]
REF = {}
for l in open(a.refusals):
    f = l.rstrip("\n").split("\t")
    if len(f) >= 3:
        REF[f[0]] = f[2]
        if f[0] not in VAL:
            VAL.append(f[0])
for x in a.extra_refusal:
    k, why = x.split("=", 1)
    REF.setdefault(k, why)
calls = {}
for p in a.calls:
    if os.path.exists(p):
        for l in open(p):
            if l.strip() and not l.startswith("#"):
                calls[l.split()[0]] = int(l.split()[1])


def is_mem(k):
    for p in ("cloud/fixtures/frontend/%s/comp/handshake_transformed.mlir" % k,
              "research/data/validation/fixtures/frontend/%s/comp/handshake_transformed.mlir" % k):
        if os.path.exists(p):
            return "mem_controller" in open(p).read()
    return None


v32 = {}
if os.path.exists(a.v32_changed):
    for r in rows(a.v32_changed):
        v32.setdefault(r["kernel"], set()).add(r["by"] + (":dyn" if r.get("dyn_rebuild") == "yes" else ""))
DYN_V32 = {k for k, b in v32.items() if any(x.endswith(":dyn") for x in b)}

# ---------------- ours ----------------
ours = {}        # (kernel, seed, form) -> row (+ src)
for spec in a.ours:
    lab, p = spec.split("=", 1)
    if not os.path.exists(p):
        continue
    for r in rows(p):
        if r.get("set") not in ("h", "v"):
            continue
        key = (r["kernel"], r["seed"], r["form"])
        old = ours.get(key)
        if old is None or r["status"] == "OK" or (old["status"] != "OK" and r["status"] != "MISSING"):
            r["src"] = lab
            ours[key] = r
waiting = collections.defaultdict(list)   # (kernel, seed, form) -> labels
nottasked = {}   # (kernel, seed, form) -> why, from a routes file's '-' lines ("not-tasked:<why>"; a later file replaces)
for spec in a.planned:
    lab, p = spec.split("=", 1)
    for l in open(p):
        f = l.rstrip("\n").split("\t")
        if l.startswith("#") or len(f) < 5 or f[1] not in ("h", "v"):
            continue
        key = (f[2], f[3], f[4])
        if f[0] == "-":
            if len(f) > 8 and f[8].startswith("not-tasked:"):
                nottasked[key] = f[8][len("not-tasked:"):]
            continue
        if ours.get(key, {}).get("status") != "OK":
            waiting[key].append(lab)

# the static re-judge (rj_task.sh): (kernel, seed, form) -> row; only rows of the landed rule code count
rejudge = {}
for p in a.rejudge:
    if os.path.exists(p):
        for r in rows(p):
            rejudge[(r["kernel"], r["seed"], r["form"])] = r


def rj_state(k, s, f):
    """('clean' | 'bad' | 'none' | 'stale', text) for one shipped route under the landed rule code"""
    r = rejudge.get((k, s, f))
    if r is None:
        return "none", "s%s %s not re-judged" % (skey(k, s), f)
    if not a.rejudge_code or r.get("rule_code") != a.rejudge_code:
        return "stale", "s%s %s re-judged under rule code %s, not %s" % (skey(k, s), f, r.get("rule_code"), a.rejudge_code or "(none given)")
    if r["status"] == "CLEAN" and r.get("bits") in ("spec", "ref"):
        return "clean", "s%s %s CLEAN" % (skey(k, s), f)
    if r["status"] == "CLEAN":                 # judged, but on bits no md5 tied to the shipped ones
        return "bad", "s%s %s CLEAN on unchecked bits (bits=%s)" % (skey(k, s), f, r.get("bits"))
    why = r.get("rows") if r["status"] == "NOT-CLEAN" else r.get("reason")
    return "bad", "s%s %s %s(%s)" % (skey(k, s), f, r["status"], (why or "-")[:120])


oarea = {}       # (kernel, seed, form) -> area row (status OK only)
for p in a.ours_area:
    if os.path.exists(p):
        for r in rows(p):
            if r["status"] == "OK":
                oarea[(r["kernel"], r["seed"], r["form"])] = r

# ---------------- Dynamatic ----------------
info = {}
for r in rows(a.dyn_info):
    info[(r["kernel"], r["seed"], r["form"], r["front"])] = r
dcol = {}
for p in a.dyn_cols:
    for r in rows(p):
        dcol[(r["kernel"], r["seed"], r["form"], r["front"])] = r
dyn = {}         # (kernel, seed, menu item) -> dict
dyn_bad = collections.defaultdict(list)
for key, i in info.items():
    k, s, form, front = key
    item = "%s/%s" % (form, front)
    c = dcol.get(key)
    if k in DYN_V32 and front != "front_v32":
        continue                              # same input as ours: v32's ifconv input only
    if i["status"] != "OK" or c is None:
        dyn_bad[k].append("s%s %s %s%s" % (s, item, i["status"], ("(%s)" % i["reason"]) if i.get("reason", "-") not in ("-", "", None) else ""))
        dyn[(k, s, item)] = dict(ok=False, status=i["status"])
        continue
    if i["nextpnr"] != a.dyn_npnr or c.get("nextpnr") != a.dyn_npnr:
        dyn_bad[k].append("s%s %s nextpnr %s" % (s, item, i["nextpnr"]))
        continue
    cyc = num(i["cycles"])
    if cyc is None:
        dyn_bad[k].append("s%s %s no cycles (%s)" % (s, item, i["est_status"]))
        dyn[(k, s, item)] = dict(ok=False, status="NO-CYCLES")
        continue
    d = dict(ok=True, cyc=cyc, calls=num(i["calls"]), smax=num(c["sta_smax"]), meas=num(c["sta_meas"]),
             so=num(c["sta_so_crpr_u"]), so_slow=num(c["sta_so_slow"]), hold=c.get("hold", "-"),
             hold_ps=c.get("hold_exact_ps", "-"), area={x: num(i.get(x)) for x in
             ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices")})
    dyn[(k, s, item)] = d

# dynbuf (Dynamatic's timing-driven buffering at its best CP): the arm with held-out seeds that is not on-merges
dynbuf = {}
for dd in a.dynbuf:
    rp, ap_ = os.path.join(dd, "routes.tsv"), os.path.join(dd, "arms.tsv")
    if not (os.path.exists(rp) and os.path.exists(ap_)):
        continue
    acyc = {(r["kernel"], r["arm"]): num(r["cycles_sum"]) for r in rows(ap_) if r.get("status") == "ok"}
    by = collections.defaultdict(list)
    s1 = {}
    for r in rows(rp):
        if r["seed"] != "1":
            by[(r["kernel"], r["arm"])].append(r)
        else:
            s1[(r["kernel"], r["arm"])] = num(r.get("sta_meas_final") or r.get("sta_meas_ps"))
    cand = collections.defaultdict(list)
    for (k, arm), rs in by.items():
        if arm == "on-merges" or len(rs) < 2 or acyc.get((k, arm)) is None or s1.get((k, arm)) is None:
            continue
        sm = [num(r.get("sta_smax_final") or r.get("sta_smax_ps")) for r in rs]
        me = [num(r.get("sta_meas_final") or r.get("sta_meas_ps")) for r in rs]
        if None in sm or None in me:
            continue
        # dynbuf's pick rule: the best SEED-1 figure (cycles x P_meas); reported = the held-out seeds' mean
        cand[k].append((acyc[(k, arm)] * s1[(k, arm)], dict(arm=arm, n=len(rs), smax=acyc[(k, arm)] * stt.mean(sm) / 1000,
                                                            meas=acyc[(k, arm)] * stt.mean(me) / 1000,
                                                            npnr=rs[0].get("nextpnr_sha", "?"), src=os.path.basename(dd.rstrip("/")))))
    for k, c in cand.items():
        dynbuf[k] = min(c, key=lambda x: x[0])[1]

# rolled (6e5d, sensitivity): cycles x sta_ps (measured band), scaled to SLOW_MAX by the kernel's a21 median smax / meas
rolled = collections.defaultdict(list)
for p in a.rolled:
    for r in rows(p):
        if r.get("status") == "OK" and num(r.get("sta_ps")) and num(r.get("cycles")):
            rolled[jk(r["kernel"])].append(num(r["cycles"]) * num(r["sta_ps"]) / 1000)

# ---------------- per kernel ----------------


def ours_menu(K):
    m = collections.defaultdict(dict)
    mm = collections.defaultdict(dict)
    allr = []
    for (k, s, f), r in ours.items():
        if jk(k) != K:
            continue
        allr.append((k, s, f, r))
        if r["status"] == "OK" and num(r["kwin_smax_ns"]) and num(r["kwin_meas_ns"]):
            m[f][skey(k, s)] = num(r["kwin_smax_ns"])
            mm[f][skey(k, s)] = r
    return m, mm, allr


def dyn_menu(K):
    m = collections.defaultdict(dict)
    mm = collections.defaultdict(dict)
    for (k, s, item), d in dyn.items():
        if jk(k) != K or not d["ok"] or d["smax"] is None:
            continue
        m[item][skey(k, s)] = d["cyc"] * d["smax"] / 1000
        mm[item][skey(k, s)] = d
    return m, mm


def fmt(v, p="%.0f"):
    return "-" if v is None else p % v


out = []
for K in H37 + [k for k in VAL if k not in H37]:
    st_ = "h" if K in H37 else "v"
    row = dict(kernel=K, set=st_, notes=[])
    mem = is_mem(K)
    row["memory"] = mem
    om, omr, allr = ours_menu(K)
    dm, dmr = dyn_menu(K)
    if K in REF and not (om and dm):
        row.update(status="REFUSED", why=REF[K])
        po = pick_full(om)
        if po and po[0] is not None:
            row.update(ours_form=po[2], ours_n=-po[1], ours_smax=po[0])
        out.append(row)
        continue
    po, pd = pick_full(om), pick_full(dm)
    fo, fd = full_set(om), full_set(dm)
    # ours: why seeds are missing
    wt = sorted(set("%s s%s %s: %s" % (k, s, f, "+".join(sorted(set(waiting[(k, s, f)]))))
                    for (k, s, f) in list(waiting) if jk(k) == K))
    fails = sorted("s%s %s %s" % (skey(k, s), f, r["status"]) for k, s, f, r in allr if r["status"] not in ("OK", "MISSING", "NOT-TASKED")
                   and not waiting.get((k, s, f)))
    row["ours_menu"] = " ".join("%s %.0f(%s)" % (f, stt.mean(v.values()), len(v) if set(v) == fo else "partial %d/%d" % (len(v), len(fo)))
                                for f, v in sorted(om.items()))
    row["dyn_menu"] = " ".join("%s %.0f(%s)" % (f, stt.mean(v.values()), len(v) if set(v) == fd else "partial %d/%d" % (len(v), len(fd)))
                               for f, v in sorted(dm.items()))
    so_o = sorted(set(skey(k, s_) for k, s_, f_, r_ in allr) - fo)
    so_d = sorted(set(skey(k, s_) for (k, s_, it_) in dyn if jk(k) == K) - fd)
    if om and so_o:
        row["notes"].append("ours seeds out (no OK row in any form yet): " + ",".join(so_o))
    if dm and so_d:
        row["notes"].append("Dynamatic seeds out (no OK row in any form): " + ",".join(so_d))
    if po and po[3]:
        row["notes"].append("ours partial leads (pick provisional): " + "; ".join(po[3]))
    if pd and pd[3]:
        row["notes"].append("Dynamatic partial leads (pick provisional): " + "; ".join(pd[3]))
    if wt:
        row["notes"].append("ours waiting: " + "; ".join(wt))
    if fails:
        row["notes"].append("ours not OK: " + ", ".join(fails))
    if dyn_bad.get(K):
        row["notes"].append("Dynamatic routes not used: " + ", ".join(sorted(dyn_bad[K])))
    if K in v32:
        row["notes"].append("v32 changed this kernel (%s)" % ",".join(sorted(v32[K])))
    ok_o = po is not None and po[0] is not None
    ok_d = pd is not None and pd[0] is not None
    if ok_o:
        f = po[2].split("=")[0]
        rs = list(omr[f].values())
        row.update(ours_form=po[2], ours_n=-po[1], ours_smax=stt.mean(num(r["kwin_smax_ns"]) for r in rs),
                   ours_meas=stt.mean(num(r["kwin_meas_ns"]) for r in rs),
                   ours_npnr=",".join(sorted(set(r["nextpnr"] for r in rs))), ours_sim=",".join(sorted(set(r["sim"] for r in rs))),
                   ours_src=",".join(sorted(set(r["src"] for r in rs))))
        rz = [(num(r["rtz_smax_ns"]), num(r["rtz_meas_ns"])) for r in rs]
        if all(x[0] is not None and x[1] is not None for x in rz):
            row["ours_rtz_smax"], row["ours_rtz_meas"] = stt.mean(x[0] for x in rz), stt.mean(x[1] for x in rz)
        ka = [oarea.get((r["kernel"], r["seed"], f)) for r in rs]
        if rs and all(ka):
            row["ours_area"] = {x: stt.mean(num(z[x]) for z in ka) for x in ("lut", "k_lut", "k_ff", "k_carry4", "k_dsp",
                                                                            "k_ramb18", "k_slices", "k_dline_lut")
                                if all(num(z[x]) is not None for z in ka)}
        # a shipped route of the picked form that failed (SLOW_MAX or meas) is NOT CLEAN
        bad = [x for x in fails if (" %s " % f) in (" " + x.split(" ", 1)[1] + " ")]
        row["ours_failed"] = bad
    if ok_d:
        it = pd[2].split("=")[0]
        ds = list(dmr[it].values())
        row.update(dyn_form=pd[2], dyn_n=-pd[1], dyn_cyc=stt.mean(d["cyc"] for d in ds),
                   dyn_smax=stt.mean(d["cyc"] * d["smax"] / 1000 for d in ds),
                   dyn_meas=stt.mean(d["cyc"] * d["meas"] / 1000 for d in ds),
                   dyn_so=stt.mean(d["cyc"] * d["so"] / 1000 for d in ds) if all(d["so"] for d in ds) else None,
                   dyn_calls=ds[0]["calls"], dyn_hold="%d/%d FAIL" % (sum(1 for d in ds if d["hold"] == "FAIL"), len(ds)),
                   dyn_hold_worst=min((num(d["hold_ps"]) for d in ds if num(d["hold_ps"]) is not None), default=None))
        ar = {}
        for x in ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices"):
            v = [d["area"][x] for d in ds if d["area"][x] is not None]
            ar[x] = stt.mean(v) if len(v) == len(ds) else None
        row["dyn_area"] = ar
    if K in dynbuf:
        row["dynbuf"] = dynbuf[K]
    if rolled.get(K) and ok_d:
        sc = [d["smax"] / d["meas"] for d in dmr[pd[2].split("=")[0]].values() if d["meas"]]
        row["rolled_smax_est"] = stt.mean(rolled[K]) * stt.median(sc) if sc else None
    # the complements: per partial form, the seeds of the kernel's full set it lacks (what makes the form complete)
    def lacks(m, full, side):
        o = []
        for f_, v in sorted(m.items()):
            for sk in sorted(full - set(v)):
                s_, k_ = (sk.split("/") + [K])[:2]
                w = "+".join(sorted(set(waiting.get((k_, s_, f_.split("/")[0]), [])))) if side == "ours" else ""
                nt = nottasked.get((k_, s_, f_.split("/")[0])) if side == "ours" else None
                o.append("%s s%s %s%s" % (k_, s_, f_, (" (waiting %s)" % w) if w else
                                          (" (not tasked: %s)" % nt[:150]) if nt else " (no request)"))
        return o
    row["cmp_ours"] = lacks(om, fo, "ours") if not (po and po[0] is not None and not po[3]) else []
    row["cmp_dyn"] = lacks(dm, fd, "dyn") if not (pd and pd[0] is not None and not pd[3]) else []
    # status
    if not ok_o or not ok_d:
        why = []
        if not ok_o:
            if om:
                why.append("ours: no complete form (%s)" % row["ours_menu"])
            elif K in v32 and not wt:
                why.append("ours: v32 changed this kernel (%s): the v30 routes do not rebuild at HEAD (kwin_ship NO-CHECK, "
                           "REBUILD-FAILED: sdf differs) and v32's routes have no kwin re-time (v32 ran no edges, so no "
                           "reference; needs a build-only reference mode in kw_task / gs_task, designed, not implemented)" % ",".join(sorted(v32[K])))
            else:
                why.append("ours: no OK row")
        if not ok_d:
            why.append("Dynamatic: " + ("no complete form (%s)" % row["dyn_menu"] if dm else "no OK row on npnr_a21"))
        pending = bool(wt) or (ok_o and not dm and not ok_d)
        row.update(status="WAITING" if pending else "NO-REQUEST", why="; ".join(why))
    else:
        row["ratio_smax"] = row["ours_smax"] / row["dyn_smax"]
        row["ratio_so"] = row["ours_smax"] / row["dyn_so"] if row.get("dyn_so") else None
        row["ratio_meas"] = row["ours_meas"] / row["dyn_meas"]
        nc, pv = [], []
        if row.get("ours_failed"):
            nc.append("shipped route of the picked form failed: " + ", ".join(row["ours_failed"]))
        # the static re-judge: every seed of the pick CLEAN under the landed rule code, else not CLEAN (never by default)
        f = po[2].split("=")[0]
        st_ = [rj_state(r_["kernel"], r_["seed"], f) for r_ in omr[f].values()]
        row["rejudge"] = "%d/%d CLEAN at %s" % (sum(1 for x in st_ if x[0] == "clean"), len(st_), a.rejudge_code or "-")
        bad = [x[1] for x in st_ if x[0] == "bad"]
        nre = [x[1] for x in st_ if x[0] in ("none", "stale")]
        if bad:
            nc.append("re-judged NOT CLEAN under the landed rule (%s): %s" % (a.rejudge_code, ", ".join(bad)))
        if nre:
            if mem:
                nc.append("memory kernel not re-judged under the landed rule (%s)" % "; ".join(nre))
            else:
                pv.append("not re-judged under the landed rule (%s)" % "; ".join(nre))
        row["status"] = "NOT-CLEAN" if nc else ("PROVISIONAL" if (pv or wt or (po and po[3]) or (pd and pd[3])) else "CLEAN")
        row["why"] = "; ".join(nc + pv)
    out.append(row)

# the rest of the compiler suite: a row each, with the reason it has no figure
SUITE_REST = []
if os.path.exists(a.suite):
    have = set(r["kernel"] for r in out)
    for l in open(a.suite):
        k = l.split("#")[0].strip()
        if k and jk(k) not in have and k not in SUITE_REST:
            SUITE_REST.append(k)
for k in SUITE_REST:
    out.append(dict(kernel=k, set="s", notes=[], memory=is_mem(k), status="NO-ROUTE",
                    why="suite kernel outside the 37 and the validation 21: no route on the current flows on either side "
                        "(Dynamatic's routes in research/data/suite/dynamatic/routed/ are on the old front, before a21; ours "
                        "has no shipped route and no kwin re-time); research/data/static/TABLE_PLAN.md section 2"))

# ---------------- output ----------------
title = a.title or "THE RE-BASED STATIC, KERNEL-ONLY TABLE (DRAFT)"
L = ["# " + title, ""]
L += ["Ours: the GLS kernel window of the route as SHIPPED (lines as the static sizing rule set them), summed over the call "
      "set, ns. Dynamatic: cycles (the call set's) x its static period on npnr_a21 (%s), ns. Both from prjxray's delay data. "
      "**Headline: SLOW_MAX on both sides** (ours: every arc at SLOW_MAX; Dynamatic: dyn_sta at SLOW_MAX, ideal clock -- "
      "the conservative figure, and the one most favourable to Dynamatic at that corner). Sign-off: Dynamatic's setup "
      "sign-off at the slow corner (clock paths SLOW_MAX launch / SLOW_MIN capture, CRPR, U = 3 %% of P: audit T270 "
      "ST18's assumption, the PS7 FCLK jitter not found) against ours at SLOW_MAX. Typical silicon: the measured band "
      "(one board's calibration) on both sides. No 1.155 / 8.5 %% guard on either side: ours carries exactly what the "
      "sizing rule put in its lines, Dynamatic nothing at sta_smax and its clock paths + U in the sign-off column." % a.dyn_npnr, ""]
L += ["Forms: per KERNEL, each side's form with the smallest mean SLOW_MAX time over the kernel's FULL seed set (a form "
      "competes only with an OK row on every seed on which any form of that kernel has an OK row; research/tools/static/"
      "forms_table.py pick_full); 'partial n/N' forms are listed, never picked; the typical column uses the same picks. "
      "CLEAN (ours): all seeds of the pick OK, no shipped route of it failing, and every seed of the pick re-judged CLEAN "
      "by the static rule of the landed code (rj_task.sh; rule code %s). A seed re-judged not CLEAN (or whose re-judge did "
      "not run) makes the kernel NOT-CLEAN; a seed not re-judged under that code makes a memory kernel NOT-CLEAN and any "
      "other kernel PROVISIONAL. PROVISIONAL: both sides picked and nothing found NOT CLEAN, but a seed is not re-judged, a "
      "partial form leads on its seeds or routes are still waiting; it is in the geomean, flagged. THE MENUS ARE NOT THE WHOLE MENU: "
      "Dynamatic's = the forms routed on a21 (dyn_routes.tsv: the form of dyn_u8ms / dyn_vals, the same input as ours, and of "
      "dyn_u8mbest / dyn_valbest, its best form on the 6e5d routes) -- no rolled C, no form neither table used; ours' = the forms v30 / "
      "v32 shipped (chosen per seed at build time by the flow) plus the x8 and complement re-times." % (a.rejudge_code or "none given"), ""]
hdr = ("| kernel | set | status | ours form (seeds) | ours SLOW_MAX | Dyn form (seeds) | Dyn SLOW_MAX (cyc x P_smax) | "
       "**ratio SLOW_MAX / SLOW_MAX** | ratio vs Dyn sign-off (SLOW_MAX / slow sign-off) | ours meas | Dyn meas | "
       "ratio meas / meas (typical silicon) | Dyn best clock (dynbuf, SLOW_MAX) | Dyn hold (fast corner) | notes |")
L += [hdr, "|" + "---|" * 15]
for r in out:
    if r["status"] == "NO-ROUTE":
        continue
    if r["status"] in ("REFUSED",):
        L.append("| %s | %s | REFUSED | %s | %s | - | - | - | - | - | - | - | - | - | %s |" % (
            r["kernel"], r["set"], ("%s (%d)" % (r["ours_form"], r["ours_n"])) if r.get("ours_form") else "-",
            fmt(r.get("ours_smax")), r["why"]))
        continue
    db = r.get("dynbuf")
    dbs = ("%.0f (%s, n=%d, %s)" % (db["smax"], db["arm"], db["n"], db["npnr"][:8])) if db else "-"
    if "ratio_smax" not in r:
        L.append("| %s | %s | %s | %s | %s | %s | %s | - | - | %s | %s | - | %s | %s | %s |" % (
            r["kernel"], r["set"], r["status"], ("%s (%d)" % (r["ours_form"], r["ours_n"])) if r.get("ours_form") else "-",
            fmt(r.get("ours_smax")), ("%s (%d)" % (r["dyn_form"], r["dyn_n"])) if r.get("dyn_form") else "-", fmt(r.get("dyn_smax")),
            fmt(r.get("ours_meas")), fmt(r.get("dyn_meas")), dbs, r.get("dyn_hold", "-"),
            "; ".join([r["why"]] + r["notes"])))
        continue
    L.append("| %s | %s | %s | %s (%d) | %.0f | %s (%d) | %.0f | **%.3f** | %s | %.0f | %.0f | %.3f | %s | %s | %s |" % (
        r["kernel"], r["set"], r["status"], r["ours_form"], r["ours_n"], r["ours_smax"], r["dyn_form"], r["dyn_n"],
        r["dyn_smax"], r["ratio_smax"], fmt(r.get("ratio_so"), "%.3f"), r["ours_meas"], r["dyn_meas"], r["ratio_meas"],
        dbs, r.get("dyn_hold", "-"), "; ".join(([r["why"]] if r["why"] else []) + r["notes"])))
L.append("")


def geo(rs, key):
    v = [r[key] for r in rs if r.get(key)]
    return gmean(v), len(v)


both = [r for r in out if "ratio_smax" in r]
clean = [r for r in both if r["status"] in ("CLEAN", "PROVISIONAL")]
c37 = [r for r in clean if r["set"] == "h"]
L += ["## Geomeans (ours / Dynamatic; each side its best complete form per kernel)", ""]
for lab, rs in (("the 37 + the validation 21 (the %d other suite kernels have no route on either side), CLEAN + PROVISIONAL kernels" % len(SUITE_REST), clean), ("the 37 only, CLEAN + PROVISIONAL", c37),
                ("validation only, CLEAN + PROVISIONAL", [r for r in clean if r["set"] == "v"])):
    g1, n1 = geo(rs, "ratio_smax")
    g2, n2 = geo(rs, "ratio_so")
    g3, n3 = geo(rs, "ratio_meas")
    L.append("- **%s: SLOW_MAX / SLOW_MAX (Dynamatic ideal clock) %.3f over %d kernels**; ours SLOW_MAX / Dynamatic slow "
             "sign-off (CRPR, U 3 %%) %.3f (%d); typical silicon, measured band / measured band %.3f (%d)." % (lab, g1, n1, g2, n2, g3, n3))
co = [r for r in clean if r["status"] == "CLEAN"]
L.append("- CLEAN only (no provisional kernel): SLOW_MAX / SLOW_MAX %.3f over %d kernels (%s)." % (
    geo(co, "ratio_smax") + (", ".join(r["kernel"] for r in co),)))
g1, n1 = geo(both, "ratio_smax")
L.append("- Context, NOT a headline: every kernel with both sides, NOT-CLEAN included (memory kernels, failed ship routes): "
         "SLOW_MAX / SLOW_MAX %.3f over %d kernels." % (g1, n1))
L.append("- Kernels in the headline geomean: " + ", ".join("%s%s" % (r["kernel"], "*" if r["status"] == "PROVISIONAL" else "")
                                                           for r in clean) + " (* provisional).")
# sensitivities
sens = [r for r in clean if r.get("dynbuf")]
if sens:
    v = [r["ours_smax"] / r["dynbuf"]["smax"] for r in sens]
    L.append("- Sensitivity, Dynamatic's best clock (dynbuf sample, %s; held-out seeds; npnr %s): on %s the SLOW_MAX ratio "
             "becomes %s (on-merges: %s)." % (",".join(sorted(set(r["dynbuf"]["src"] for r in sens))),
                                              ",".join(sorted(set(r["dynbuf"]["npnr"][:16] for r in sens))),
                                              ", ".join(r["kernel"] for r in sens), ", ".join("%.3f" % x for x in v),
                                              ", ".join("%.3f" % r["ratio_smax"] for r in sens)))
nsb = [r for r in both if r.get("dynbuf")]
L.append("- dynbuf rows present for: %s (of them in the CLEAN geomean: %s)." % (
    ", ".join(r["kernel"] for r in nsb) or "none", ", ".join(r["kernel"] for r in sens) or "none"))
rs_ = [r for r in clean if r.get("rolled_smax_est")]
if rs_:
    adj = [r["ours_smax"] / min(r["dyn_smax"], r.get("rolled_smax_est") or r["dyn_smax"]) for r in clean if r.get("ratio_smax")]
    win = [r["kernel"] for r in rs_ if r["rolled_smax_est"] < r["dyn_smax"]]
    L.append("- Sensitivity, Dynamatic's rolled C (NOT routed on a21: headline38/dyn.tsv's 6e5d routes, cycles x sta_ps at the "
             "measured band x the kernel's a21 median sta_smax / sta_meas -- an estimate): rolled would be Dynamatic's best "
             "on %s; the CLEAN geomean would move %.3f -> %.3f." % (", ".join(win) or "no kernel", geo(clean, "ratio_smax")[0], gmean(adj)))
L.append("")
# coverage
cnt = collections.Counter(r["status"] for r in out)
L += ["## Coverage", "", "rows: %d (%d headline, %d validation, %d other suite kernels); %s." % (
    len(out), sum(1 for r in out if r["set"] == "h"), sum(1 for r in out if r["set"] == "v"), len(SUITE_REST),
    ", ".join("%s %d" % kv for kv in sorted(cnt.items())))]
L.append("- NO-ROUTE (%d, set s): %s -- %s" % (len(SUITE_REST), ", ".join(SUITE_REST), out[-1]["why"] if SUITE_REST else ""))
for stn in ("WAITING", "NO-REQUEST", "REFUSED", "NOT-CLEAN", "PROVISIONAL"):
    rs = [r for r in out if r["status"] == stn]
    if rs:
        L.append("- %s (%d): %s" % (stn, len(rs), "; ".join("%s (%s)" % (r["kernel"], (r["why"] or "; ".join(r["notes"]))[:260]) for r in rs)))
L.append("")
L += ["## Complements: the routes that would make a partial form complete (each side; '(no request)' = nobody has drafted it; '(not tasked: ...)' = a request's routes file says why it is not timed)", ""]
for r in out:
    for side, key in (("ours", "cmp_ours"), ("Dynamatic", "cmp_dyn")):
        if r.get(key):
            L.append("- %s, %s: %s" % (r["kernel"], side, ", ".join(r[key])))
L.append("")
L += ["## Model error (PROGRAM 4.2: each side's, beside the headline)", "",
      "- Per-kernel model-error columns: **a gap** -- no kernel but collatz has a silicon measurement of either side, and "
      "those are older routes (flow v16 / Dynamatic 6e5d), not the routes in this table.",
      "- Dynamatic, collatz (board item 64, 4 seeds, 6e5d routes): its clock on silicon reached 1.32-1.49 x (mean 1.39) "
      "the static frequency at the measured band; the routed GLS edge was 5-20 % pessimistic (research/data/dynsil/board/"
      "README.md). If that holds generally, the typical-silicon column overstates Dynamatic's time by up to ~1.4x and "
      "every ratio in it moves AGAINST ours by that much; the SLOW_MAX column is a sign-off bound, not a silicon estimate.",
      "- Ours, collatz (board item 65, flow v16): the measured-band GLS edge was right on s1 / s2 and one rung OPTIMISTIC "
      "on s3 / s4; per-call time 1-2 % pessimistic (research/data/corner/measband_v16). Ours / Dynamatic at both silicon "
      "knife edges for collatz: 1.83 per iteration (BOARD-QUEUE 1u).", ""]
L += ["## Gaps in this draft (stated, not filled)", "",
      "- Ours' area: kwin requests filed before kw_body.sh's area.py line (kwin_ship, kwin_ship_r30, kwin_ship_x8) "
      "published no routed JSON and no area.tsv, so their routes are 'not measured'; kw_body.sh now writes area.tsv (the "
      "ship rung's routed JSON), read by collect_ours_area.py, so routes re-timed from now on carry it.",
      "- Energy proxy: no tool produces whole-design toggle counts for either side (searched research/tools, cells/gls, "
      "bdc); the nearest is research/tools/dynsil/gen_ffmon.py (Dynamatic flop Q toggles during a call, FFMONQ lines: "
      "flops only, Dynamatic only, not run on these routes); column 'not measured'.",
      "- Dynamatic's best clock: dynbuf's 5-kernel sample only (npnr_a18 routes, not a21), shown as a sensitivity; "
      "helper dynbuf2's every-kernel rows go in the same --dynbuf column when they land.",
      "- Dynamatic throughput is cycles x P with no overlap between back-to-back calls counted (>=); ours charges each "
      "call's return-to-zero (rtz) after its window.",
      "- Dynamatic's hold at the fast corner: the 'Dyn hold' column counts its picked routes whose fast-corner hold "
      "check FAILs (hold_fast.py's exact CRPR slack, dyn_cols' hold field; it reads prjxray's per-element min/max as "
      "variation: AUDIT_ASK Q17). A route failing hold would not pass a hold sign-off; it stays in the ratio here (the "
      "comparison is setup / period), flagged per row.", ""]
# metrics table
L += ["## Metrics on every row with both sides (area, throughput, energy proxy)", "",
      "| kernel | Dyn area whole: LUT / FF / CARRY4 / DSP / RAMB18 / slices | Dyn area kernel-only | ours area kernel-only: LUT / FF / "
      "CARRY4 / DSP / RAMB18 / slices; delay-line LUTs separate | ours calls/s back to back, SLOW_MAX (rtz charged) | Dyn calls/s, SLOW_MAX (>=: no overlap counted) | "
      "ours calls/s, meas | Dyn calls/s, meas | energy proxy (toggles) |", "|---|---|---|---|---|---|---|---|---|"]
for r in both:
    ar = r.get("dyn_area") or {}
    aw = " / ".join(fmt(ar.get(x)) for x in ("lut", "ff", "carry4", "dsp", "ramb18", "slices"))
    ak = " / ".join(fmt(ar.get(x)) for x in ("k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices"))
    n = calls.get(r["kernel"]) or r.get("dyn_calls")
    to = (n / ((r["ours_smax"] + r["ours_rtz_smax"]) * 1e-9)) if n and r.get("ours_rtz_smax") is not None else None
    tm = (n / ((r["ours_meas"] + r["ours_rtz_meas"]) * 1e-9)) if n and r.get("ours_rtz_meas") is not None else None
    td = (n / (r["dyn_smax"] * 1e-9)) if n else None
    tdm = (n / (r["dyn_meas"] * 1e-9)) if n else None
    r.update(thr_ours_smax=to, thr_dyn_smax=td, thr_ours_meas=tm, thr_dyn_meas=tdm, calls_n=n)
    oa = r.get("ours_area")
    oas = ("%s; of the LUTs, delay lines %s (whole design %s LUTs, bench included)" % (
        " / ".join(fmt(oa.get(x)) for x in ("k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices")),
        fmt(oa.get("k_dline_lut")), fmt(oa.get("lut")))) if oa else "not measured"
    L.append("| %s | %s | %s | %s | %s | %s | %s | %s | not measured |" % (
        r["kernel"], aw, ak, oas, fmt(to, "%.3g"), fmt(td, "%.3g"), fmt(tm, "%.3g"), fmt(tdm, "%.3g")))
L.append("")
open(a.md, "w").write("\n".join(L) + "\n")
H = ["kernel", "set", "status", "memory", "rejudge", "ours_form", "ours_n", "ours_smax_ns", "ours_meas_ns", "ours_rtz_smax_ns",
     "ours_rtz_meas_ns", "ours_nextpnr", "ours_sim", "ours_src", "dyn_form", "dyn_n", "dyn_cycles", "dyn_smax_ns",
     "dyn_signoff_ns", "dyn_meas_ns", "dyn_hold", "dyn_hold_worst_ps", "ratio_smax", "ratio_signoff", "ratio_meas",
     "dynbuf_smax_ns", "rolled_smax_est_ns", "calls", "thr_ours_smax", "thr_dyn_smax", "thr_ours_meas", "thr_dyn_meas",
     "dyn_lut", "dyn_ff", "dyn_carry4", "dyn_dsp", "dyn_ramb18", "dyn_slices", "dyn_k_lut", "dyn_k_ff", "dyn_k_slices",
     "ours_menu", "dyn_menu", "cmp_ours", "cmp_dyn", "why", "notes"]


def g(r, k):
    m = {"ours_smax_ns": "ours_smax", "ours_meas_ns": "ours_meas", "ours_rtz_smax_ns": "ours_rtz_smax",
         "ours_rtz_meas_ns": "ours_rtz_meas", "dyn_cycles": "dyn_cyc", "dyn_smax_ns": "dyn_smax", "dyn_signoff_ns": "dyn_so",
         "dyn_meas_ns": "dyn_meas", "dyn_hold_worst_ps": "dyn_hold_worst", "ratio_signoff": "ratio_so", "calls": "calls_n",
         "rolled_smax_est_ns": "rolled_smax_est"}
    if k.startswith("dyn_") and k[4:] in ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "k_lut", "k_ff", "k_slices"):
        v = (r.get("dyn_area") or {}).get(k[4:])
    elif k == "dynbuf_smax_ns":
        v = r["dynbuf"]["smax"] if r.get("dynbuf") else None
    elif k in ("notes", "cmp_ours", "cmp_dyn"):
        v = " | ".join(r.get(k, [])) or None
    else:
        v = r.get(m.get(k, k))
    if v is None:
        return "NA"
    if isinstance(v, float):
        return "%.4f" % v if abs(v) < 100 else "%.1f" % v
    return str(v).replace("\t", " ")


with open(a.tsv, "w") as f:
    f.write("\t".join(H) + "\n")
    for r in out:
        f.write("\t".join(g(r, k) for k in H) + "\n")
print("%s: %d rows; %s" % (a.md, len(out), ", ".join("%s %d" % kv for kv in sorted(cnt.items()))))
