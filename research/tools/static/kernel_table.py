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
              HEADLINE column (PROGRAM 4.1: "sign-off, the industry way, is the headline on both sides"; TABLE_PLAN
              section 0): sta_so_crpr_u (setup sign-off at the slow corner, launch clock / data at SLOW_MAX, capture
              clock at SLOW_MIN, CRPR, clock uncertainty U = 3 % of the period -- audit T270 ST18's assumption, the PS7
              FCLK jitter value not found); its form is picked on that figure.  CONSERVATIVE column (4.1: "keep the
              SLOW_MAX column as the conservative figure"): sta_smax (every arc at SLOW_MAX, ideal clock: no clock-path
              skew, no uncertainty -- the figure most favourable to Dynamatic at that corner); typical-silicon column:
              sta_meas (the measured band, with the DSP fill).  A route without a sign-off figure is not on the menu.
              HOLD (audit T272 A4-5, adopted 12-23 15:39Z): a picked route whose fast-corner hold check FAILs keeps its
              row and its setup figure, flagged "hold FAIL: needs repair" with the failing capture-pin classes; hold
              stays out of the pick; the repaired-period sensitivity column reads --dyn-repaired (a hold-repaired
              re-route of the same recipe, collect_cols.py format) and says "not measured" until it exists.
  ratio       ours / Dynamatic per kernel (each side's mean over its picked form's reported seeds), geomean over
              kernels; every ratio names both corners; each value carries its seed range [min..max] (CLAUDE.md: mean and
              range).  No 1.155 / 8.5 % guard on either side: ours carries what the sizing rule puts in its lines
              (nothing is added or removed here); Dynamatic carries its clock paths + U in the headline (sign-off)
              column and nothing at sta_smax.
  geomean     over kernels that are CLEAN or PROVISIONAL AND have at least 4 reported seeds on both sides (CLAUDE.md /
              PROGRAM 4.4: 4 seeds per (kernel, form) for tables); a kernel with fewer is shown, flagged "n<4", and left
              out.
  v34 MODE    (--v34: collect_v34.py --routes, flow v34's refresh): ours comes ONLY from those rows -- never together
              with --ours kwin rows (research/data/signoff/v34/README.md: kwin rows from before and after the landing
              are never mixed; the tool refuses, exit 2); a route counts as signed off when its row is CLEAN under
              --rejudge-code; the pick is the refresh's own protocol (dynfair item 6, JOURNAL 12-23 16:32Z; collect_v34.py):
              one form -> it, every seed reported; several forms -> the form whose SEED-1 route is CLEAN with the
              smallest kwin_smax, seeds other than 1 reported (held out); no CLEAN seed-1 form -> NOT-CLEAN.  The
              refresh measures no kernel window at the band (kwin_meas_ps, if a later collector adds it, is read) and
              no area; those columns then say so.  Dynamatic keeps the in-sample pick of its a21 routes (stated).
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
check that did not run is not a pass).  A seed with no re-judge row, or one made under another rule code, is NOT signed
off under the landed rule: the kernel is NOT-CLEAN, memory kernel or not (PROGRAM 4.3 "CLEAN must mean every check ran";
4.1 "what ships is what is signed off").  Until v34 (rule code 8775aff33888) such a non-memory kernel was PROVISIONAL and
entered the geomean; at a rule-code move that promoted every kernel re-judged NOT-CLEAN under the old code to PROVISIONAL.
The older verdict is quoted in the reason.  PROVISIONAL now means: every reported seed signed off CLEAN under the landed
code, but a partial form leads on its seeds or planned routes are still waiting.  NOT-CLEAN rows are shown and left out
of the geomean."""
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
ap.add_argument("--v34", default=None, help="collect_v34.py --routes table (flow v34's refresh): ours from it ONLY; refused "
                "together with --ours (kwin rows from before and after the v34 landing are never mixed)")
ap.add_argument("--dyn-repaired", action="append", default=[], help="collect_cols.py table of hold-repaired Dynamatic "
                "re-routes (same kernel / seed / form / front): the repaired-period sensitivity column (A4-5)")
ap.add_argument("--min-seeds", type=int, default=4, help="reported seeds needed on each side for the geomean")
ap.add_argument("--md", required=True)
ap.add_argument("--tsv", required=True)
ap.add_argument("--title", default="")
a = ap.parse_args()
if a.v34 and a.ours:
    print("kernel_table.py: --v34 with --ours would mix kwin rows from before and after the v34 landing "
          "(research/data/signoff/v34/README.md): refused", file=sys.stderr)
    sys.exit(2)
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
V34FORMS = collections.defaultdict(set)   # kernel (joined) -> every form the refresh tasked, timed or not
if a.v34:
    for r in rows(a.v34):
        k, s, f = r["kernel"], str(r["seed"]), r["form"]
        V34FORMS[jk(k)].add(f)
        kw, km = num(r.get("kwin_smax_ps")), num(r.get("kwin_meas_ps"))
        rz = num(r.get("rtz_smax_ps"))
        timed = kw is not None and r.get("kwin_smax_status", "ok") == "ok" and r.get("clean") in ("CLEAN", "NOT-CLEAN")
        ours[(k, s, f)] = dict(kernel=k, seed=s, form=f, set=r.get("set", "-"),
                               status="OK" if timed else ("WAITING" if r.get("clean") == "WAITING" else "NO-WINDOW"),
                               kwin_smax_ns="%.3f" % (kw / 1000) if kw is not None else "NA",
                               kwin_meas_ns="%.3f" % (km / 1000) if km is not None else "NA",
                               rtz_smax_ns="%.3f" % (rz / 1000) if rz is not None else "NA", rtz_meas_ns="NA",
                               nextpnr=r.get("nextpnr", "e5015ac1c00ecc25" if r.get("clean") == "CLEAN" else "-"),
                               sim=r.get("sim_smax", "-"), src="v34:%s" % r.get("src", "-"), v34_clean=r.get("clean", "-"),
                               v34_why=r.get("why", "-"), rule_code=r.get("rule_code", "-"))
        if r.get("clean") == "WAITING":
            waiting[(k, s, f)].append("v34")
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
    """('clean' | 'bad' | 'none' | 'stale' | 'wait', text) for one shipped route under the landed rule code"""
    if a.v34:     # flow v34's refresh: the route's own sign-off (collect_v34.py's verdict), under the landed code
        r = ours.get((k, s, f))
        if r is None:
            return "none", "s%s %s has no v34 route" % (skey(k, s), f)
        if r["v34_clean"] == "WAITING":
            return "wait", "s%s %s waiting (v34)" % (skey(k, s), f)
        if not a.rejudge_code or r["rule_code"] != a.rejudge_code:
            return "stale", "s%s %s signed off under rule code %s (%s), not %s" % (skey(k, s), f, r["rule_code"], r["v34_clean"],
                                                                               a.rejudge_code or "(none given)")
        if r["v34_clean"] == "CLEAN" and r["status"] == "OK":
            return "clean", "s%s %s CLEAN" % (skey(k, s), f)
        return "bad", "s%s %s %s(%s)" % (skey(k, s), f, r["v34_clean"] if r["status"] == "OK" else r["status"], (r["v34_why"] or "-")[:120])
    r = rejudge.get((k, s, f))
    if r is None:
        return "none", "s%s %s not re-judged" % (skey(k, s), f)
    if not a.rejudge_code or r.get("rule_code") != a.rejudge_code:
        old = r["status"] + ("(%s)" % r.get("rows") if r["status"] == "NOT-CLEAN" else "")
        return "stale", "s%s %s re-judged under rule code %s (%s), not %s" % (skey(k, s), f, r.get("rule_code"), old,
                                                                              a.rejudge_code or "(none given)")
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
drep = {}        # (kernel, seed, form, front) -> hold-repaired re-route's row (A4-5 sensitivity)
for p in a.dyn_repaired:
    for r in rows(p):
        drep[(r["kernel"], r["seed"], r["form"], r["front"])] = r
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
             hold_ps=c.get("hold_exact_ps", "-"), hold_pins=i.get("hold_pins") or "not collected",
             rep=drep.get(key), area={x: num(i.get(x)) for x in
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
    """the headline needs the SLOW_MAX window only; the band window (typical column) is used where every reported seed has it"""
    m = collections.defaultdict(dict)
    mm = collections.defaultdict(dict)
    allr = []
    for (k, s, f), r in ours.items():
        if jk(k) != K:
            continue
        allr.append((k, s, f, r))
        if r["status"] == "OK" and num(r["kwin_smax_ns"]):
            m[f][skey(k, s)] = num(r["kwin_smax_ns"])
            mm[f][skey(k, s)] = r
    return m, mm, allr


def dyn_menu(K):
    """Dynamatic's menu on its HEADLINE figure, the slow-corner setup sign-off (cycles x sta_so_crpr_u)"""
    m = collections.defaultdict(dict)
    mm = collections.defaultdict(dict)
    noso = []
    for (k, s, item), d in dyn.items():
        if jk(k) != K or not d["ok"]:
            continue
        if d["so"] is None:
            noso.append("s%s %s" % (skey(k, s), item))
            continue
        m[item][skey(k, s)] = d["cyc"] * d["so"] / 1000
        mm[item][skey(k, s)] = d
    return m, mm, noso


def pick_seed1(K, m):
    """flow v34's pick (collect_v34.py; dynfair item 6): one tasked form -> it, every seed reported; several -> the form
    whose seed-1 route is signed off CLEAN with the smallest SLOW_MAX window, the other seeds reported.  Returns the
    pick_full-shaped tuple (mean over the reported timed seeds or None, -n, form or why, []) and the reported seed keys."""
    forms = sorted(V34FORMS.get(K, set()) | set(m))
    if not forms:
        return None, set()
    allkeys = collections.defaultdict(set)
    for (k, s, f) in ours:
        if jk(k) == K:
            allkeys[f].add(skey(k, s))
    if len(forms) == 1:
        f = forms[0]
        rep = allkeys[f]
    else:
        ok, wait = [], []
        for f in forms:
            st = rj_state(K, "1", f)[0] if (K, "1", f) in ours else "none"
            if st == "clean" and "1" in m.get(f, {}):
                ok.append((m[f]["1"], f))
            elif st in ("wait", "none"):
                wait.append(f)
        if not ok:
            return (None, None, "seed 1 waiting: " + ",".join(wait) if wait else "no CLEAN seed-1 form", []), set()
        f = min(ok)[1]
        rep = allkeys[f] - {"1"}
        if wait:     # a competing form's seed 1 has no verdict yet: the pick can still change
            return_leads = ["seed 1 still waiting on %s (the pick can change)" % ",".join(wait)]
        else:
            return_leads = []
    v = [m.get(f, {}).get(sk) for sk in rep]
    v = [x for x in v if x is not None]
    return ((sum(v) / len(v)) if v else None, -len(v), f, return_leads if len(forms) > 1 else []), rep


def fmt(v, p="%.0f"):
    return "-" if v is None else p % v


out = []
for K in H37 + [k for k in VAL if k not in H37]:
    st_ = "h" if K in H37 else "v"
    row = dict(kernel=K, set=st_, notes=[])
    mem = is_mem(K)
    row["memory"] = mem
    om, omr, allr = ours_menu(K)
    dm, dmr, noso = dyn_menu(K)
    if K in REF and not (om and dm):
        row.update(status="REFUSED", why=REF[K])
        po = pick_full(om)
        if po and po[0] is not None:
            row.update(ours_form=po[2], ours_n=-po[1], ours_smax=po[0])
        out.append(row)
        continue
    fo, fd = full_set(om), full_set(dm)
    if a.v34:
        po, rep_o = pick_seed1(K, om)
        row["pick_rule"] = "seed 1 (v34)"
    else:
        po = pick_full(om)
        rep_o = fo
        row["pick_rule"] = "in-sample, full seed set"
    pd = pick_full(dm)
    # ours: why seeds are missing
    wt = sorted(set("%s s%s %s: %s" % (k, s, f, "+".join(sorted(set(waiting[(k, s, f)]))))
                    for (k, s, f) in list(waiting) if jk(k) == K))
    failt = sorted((skey(k, s), f, r["status"]) for k, s, f, r in allr if r["status"] not in ("OK", "MISSING", "NOT-TASKED", "WAITING")
                   and not waiting.get((k, s, f)))
    fails = ["s%s %s %s" % x for x in failt]
    row["ours_menu"] = " ".join("%s %.0f(%s)" % (f, stt.mean(v.values()), len(v) if set(v) == fo else "partial %d/%d" % (len(v), len(fo)))
                                for f, v in sorted(om.items()))
    row["dyn_menu"] = " ".join("%s %.0f(%s)" % (f, stt.mean(v.values()), len(v) if set(v) == fd else "partial %d/%d" % (len(v), len(fd)))
                               for f, v in sorted(dm.items()))
    so_o = sorted(set(skey(k, s_) for k, s_, f_, r_ in allr) - fo)
    so_d = sorted(set(skey(k, s_) for (k, s_, it_) in dyn if jk(k) == K) - fd)
    if om and so_o and not a.v34:
        row["notes"].append("ours seeds out (no OK row in any form yet): " + ",".join(so_o))
    if dm and so_d:
        row["notes"].append("Dynamatic seeds out (no OK row with a sign-off figure in any form): " + ",".join(so_d))
    if noso:
        row["notes"].append("Dynamatic routes without a slow sign-off figure (not on the menu): " + ", ".join(sorted(noso)))
    if po and po[3] and not a.v34:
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
        rs = [omr[f][sk] for sk in sorted(rep_o) if sk in omr[f]]
        sm = [num(r["kwin_smax_ns"]) for r in rs]
        me = [num(r["kwin_meas_ns"]) for r in rs]
        row.update(ours_form=po[2], ours_n=len(rs), ours_smax=stt.mean(sm), ours_smax_min=min(sm), ours_smax_max=max(sm),
                   ours_meas=stt.mean(me) if None not in me else None, ours_seeds=",".join(sorted(rep_o)),
                   ours_npnr=",".join(sorted(set(r["nextpnr"] for r in rs))), ours_sim=",".join(sorted(set(r["sim"] for r in rs))),
                   ours_src=",".join(sorted(set(r["src"] for r in rs))))
        rzs, rzm = [num(r["rtz_smax_ns"]) for r in rs], [num(r["rtz_meas_ns"]) for r in rs]
        if None not in rzs:
            row["ours_rtz_smax"] = stt.mean(rzs)
        if None not in rzm:
            row["ours_rtz_meas"] = stt.mean(rzm)
        ka = [oarea.get((r["kernel"], r["seed"], f)) for r in rs]
        if rs and all(ka):
            row["ours_area"] = {x: stt.mean(num(z[x]) for z in ka) for x in ("lut", "k_lut", "k_ff", "k_carry4", "k_dsp",
                                                                            "k_ramb18", "k_slices", "k_dline_lut")
                                if all(num(z[x]) is not None for z in ka)}
        # a shipped route of the picked form that failed (SLOW_MAX or meas) on a REPORTED seed is NOT CLEAN
        row["ours_failed"] = ["s%s %s %s" % x for x in failt if x[1] == f and x[0] in rep_o]
    if ok_d:
        it = pd[2].split("=")[0]
        ds = list(dmr[it].values())
        so = [d["cyc"] * d["so"] / 1000 for d in ds]
        nf = sum(1 for d in ds if d["hold"] == "FAIL")
        pins = collections.Counter()
        for d in ds:
            if d["hold"] == "FAIL":
                for x in str(d["hold_pins"]).split(","):
                    if ":" in x:
                        pins[x.split(":")[0]] += int(x.split(":")[1])
                    else:
                        pins[x] += 0
        row.update(dyn_form=pd[2], dyn_n=len(ds), dyn_cyc=stt.mean(d["cyc"] for d in ds),
                   dyn_so=stt.mean(so), dyn_so_min=min(so), dyn_so_max=max(so),
                   dyn_smax=stt.mean(d["cyc"] * d["smax"] / 1000 for d in ds) if all(d["smax"] for d in ds) else None,
                   dyn_meas=stt.mean(d["cyc"] * d["meas"] / 1000 for d in ds) if all(d["meas"] for d in ds) else None,
                   dyn_calls=ds[0]["calls"], dyn_hold="%d/%d FAIL" % (nf, len(ds)),
                   dyn_hold_pins=",".join("%s:%d" % kv if kv[1] else kv[0] for kv in sorted(pins.items())) or "-",
                   dyn_hold_worst=min((num(d["hold_ps"]) for d in ds if num(d["hold_ps"]) is not None), default=None))
        if nf:
            row["dyn_hold"] += ": needs repair (capture pins %s)" % row["dyn_hold_pins"]
            row["notes"].append("Dynamatic hold FAIL on %d/%d picked routes (A4-5): row and setup figure kept, flagged; hold "
                                "is not in the pick; the datasheet value per pin class (BRAM write mode) is to be checked "
                                "before the FAIL is called real, and ours charged the same values" % (nf, len(ds)))
            rp = [num((d["rep"] or {}).get("sta_so_crpr_u")) for d in ds]
            if None not in rp:
                row["dyn_rep"] = stt.mean(d["cyc"] * p / 1000 for d, p in zip(ds, rp))
                row["dyn_rep_hold"] = "%d/%d FAIL" % (sum(1 for d in ds if (d["rep"] or {}).get("hold") == "FAIL"), len(ds))
            else:
                row["dyn_rep_txt"] = "not measured (%d of %d picked routes have a hold-repaired re-route)" % (
                    sum(1 for p in rp if p is not None), len(ds))
        else:
            row["dyn_rep_txt"] = "not needed (hold PASS)"
        ar = {}
        for x in ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices"):
            v = [d["area"][x] for d in ds if d["area"][x] is not None]
            ar[x] = stt.mean(v) if len(v) == len(ds) else None
        row["dyn_area"] = ar
    if K in dynbuf:
        row["dynbuf"] = dynbuf[K]
    if rolled.get(K) and ok_d:
        sc = [d["so"] / d["meas"] for d in dmr[pd[2].split("=")[0]].values() if d["meas"]]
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
    row["cmp_ours"] = lacks(om, fo, "ours") if not (po and po[0] is not None and not po[3]) and not a.v34 else []
    row["cmp_dyn"] = lacks(dm, fd, "dyn") if not (pd and pd[0] is not None and not pd[3]) else []
    # status
    if not ok_o or not ok_d:
        why = []
        v34no = bool(a.v34 and po and po[0] is None and po[2] == "no CLEAN seed-1 form")
        if not ok_o:
            if a.v34 and po:
                why.append("ours (v34): %s" % (po[2] if po[1] is None else
                                                "%s picked, no reported seed timed yet (%s)" % (po[2], row["ours_menu"] or "-")))
            elif om:
                why.append("ours: no complete form (%s)" % row["ours_menu"])
            elif K in v32 and not wt:
                why.append("ours: v32 changed this kernel (%s): the v30 routes do not rebuild at HEAD (kwin_ship NO-CHECK, "
                           "REBUILD-FAILED: sdf differs) and v32's routes have no kwin re-time (v32 ran no edges, so no "
                           "reference; needs a build-only reference mode in kw_task / gs_task, designed, not implemented)" % ",".join(sorted(v32[K])))
            else:
                why.append("ours: no OK row")
        if not ok_d:
            why.append("Dynamatic: " + ("no complete form (%s)" % row["dyn_menu"] if dm else "no OK row with a slow sign-off figure on npnr_a21"))
        pending = bool(wt) or (ok_o and not dm and not ok_d)
        row.update(status="NOT-CLEAN" if v34no and not wt else ("WAITING" if pending else "NO-REQUEST"), why="; ".join(why))
    else:
        row["ratio_so"] = row["ours_smax"] / row["dyn_so"]          # THE HEADLINE (sign-off on both sides)
        row["ratio_smax"] = row["ours_smax"] / row["dyn_smax"] if row.get("dyn_smax") else None
        row["ratio_meas"] = row["ours_meas"] / row["dyn_meas"] if row.get("ours_meas") and row.get("dyn_meas") else None
        if row.get("dyn_rep"):
            row["ratio_rep"] = row["ours_smax"] / row["dyn_rep"]
        nc, pv = [], []
        if row.get("ours_failed"):
            nc.append("shipped route of the picked form failed: " + ", ".join(row["ours_failed"]))
        # the sign-off: every REPORTED seed of the pick signed off CLEAN under the landed rule code, else NOT CLEAN
        f = po[2].split("=")[0]
        st_ = []
        for sk in sorted(rep_o):
            s_, k_ = (sk.split("/") + [K])[:2]
            st_.append(rj_state(k_, s_, f))
        row["rejudge"] = "%d/%d CLEAN at %s" % (sum(1 for x in st_ if x[0] == "clean"), len(st_), a.rejudge_code or "-")
        bad = [x[1] for x in st_ if x[0] == "bad"]
        nre = [x[1] for x in st_ if x[0] in ("none", "stale")]
        wtv = [x[1] for x in st_ if x[0] == "wait"]
        if bad:
            nc.append("NOT CLEAN under the landed rule (%s): %s" % (a.rejudge_code, ", ".join(bad)))
        if nre:
            nc.append("not signed off under the landed rule code %s (PROGRAM 4.3: a check that did not run is not a pass): %s"
                      % (a.rejudge_code or "(none given)", "; ".join(nre)))
        if a.v34 and po and po[3]:
            wtv += po[3]
        if nc:
            row["status"] = "NOT-CLEAN"
        elif wtv:
            row["status"] = "WAITING"
            pv.append("reported seeds waiting: " + "; ".join(wtv))
        else:
            row["status"] = "PROVISIONAL" if (wt or (po and po[3] and not a.v34) or (pd and pd[3])) else "CLEAN"
        row["why"] = "; ".join(nc + pv)
    row["in_geomean"] = bool(row.get("status") in ("CLEAN", "PROVISIONAL") and row.get("ratio_so")
                             and row.get("ours_n", 0) >= a.min_seeds and row.get("dyn_n", 0) >= a.min_seeds)
    if row.get("status") in ("CLEAN", "PROVISIONAL") and not row["in_geomean"]:
        row["notes"].insert(0, "n<%d (ours %s, Dynamatic %s reported seeds): shown, left out of the geomean (CLAUDE.md: at "
                            "least 4 seeds)" % (a.min_seeds, row.get("ours_n", 0), row.get("dyn_n", 0)))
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
      "**Headline: the slow-corner SIGN-OFF on both sides** (PROGRAM 4.1): ours = the SLOW_MAX window of a route signed off "
      "at the landed rule code (only CLEAN / PROVISIONAL kernels are signed off); Dynamatic = its setup sign-off at the slow "
      "corner (clock paths SLOW_MAX launch / SLOW_MIN capture, CRPR, U = 3 %% of P: audit T270 ST18's assumption, the PS7 "
      "FCLK jitter not found), and Dynamatic's form is picked on it. Conservative column: Dynamatic at SLOW_MAX with an ideal "
      "clock (the figure most favourable to Dynamatic at that corner). Typical silicon: the measured band (one board's "
      "calibration) on both sides. No 1.155 / 8.5 %% guard on either side: ours carries exactly what the sizing rule put in "
      "its lines, Dynamatic its clock paths + U in the headline column and nothing at sta_smax. Each value is the mean over "
      "the pick's reported seeds, [min..max] beside it." % a.dyn_npnr, ""]
L += ["Forms: per KERNEL. %s Dynamatic: its form with the smallest mean slow sign-off over the kernel's FULL seed set "
      "(research/tools/static/forms_table.py pick_full: in-sample; 'partial n/N' forms are listed, never picked). The "
      "typical column uses the same picks. CLEAN (ours): every reported seed of the pick timed, no shipped route of it "
      "failing, and every reported seed signed off CLEAN under the landed rule code %s. A seed NOT CLEAN under that code, "
      "or with no verdict under it (not judged, or judged under an older code: quoted), makes the kernel NOT-CLEAN "
      "(PROGRAM 4.3). PROVISIONAL: every reported seed CLEAN under the landed code, but a partial form leads on its seeds or "
      "planned routes are still waiting; it is in the geomean, flagged. The geomean takes CLEAN + PROVISIONAL kernels with "
      "at least %d reported seeds on both sides. THE MENUS ARE NOT THE WHOLE MENU: Dynamatic's = the forms routed on a21 "
      "(dyn_routes.tsv) -- no rolled C, no MILP buffering (dynbuf: a sensitivity column), no port B; ours' = %s." % (
          "Ours (flow v34's protocol, collect_v34.py): one form -> it, every seed reported; several -> the form whose seed-1 "
          "route is CLEAN with the smallest SLOW_MAX window, the other seeds reported (held out)." if a.v34 else
          "Ours: its form with the smallest mean SLOW_MAX time over the kernel's FULL seed set (in-sample, pick_full).",
          a.rejudge_code or "none given", a.min_seeds,
          "the forms flow v34's refresh tasked (research/data/v34/kernels.txt)" if a.v34 else
          "the forms v30 / v32 shipped (chosen per seed at build time by the flow) plus the x8 and complement re-times"), ""]


def rng(r, v, lo, hi):
    return "-" if r.get(v) is None else ("%.0f [%.0f..%.0f]" % (r[v], r[lo], r[hi]) if r.get(lo) is not None else "%.0f" % r[v])


def rep(r):
    if r.get("dyn_rep"):
        return "%.0f (ratio %.3f; repaired hold %s)" % (r["dyn_rep"], r["ratio_rep"], r.get("dyn_rep_hold", "?"))
    return r.get("dyn_rep_txt", "-")


hdr = ("| kernel | set | status | ours form (reported seeds) | ours SLOW_MAX [range] | Dyn form (seeds) | Dyn slow sign-off "
       "(cyc x P_so) [range] | **ratio ours SLOW_MAX / Dyn slow sign-off (HEADLINE)** | Dyn SLOW_MAX, ideal clock | ratio "
       "SLOW_MAX / SLOW_MAX (conservative) | ours meas | Dyn meas | ratio meas / meas (typical silicon) | Dyn best clock "
       "(dynbuf, SLOW_MAX) | Dyn hold (fast corner; A4-5) | Dyn repaired period (sensitivity) | notes |")
L += [hdr, "|" + "---|" * 17]
for r in out:
    if r["status"] == "NO-ROUTE":
        continue
    if r["status"] in ("REFUSED",):
        L.append("| %s | %s | REFUSED | %s | %s | - | - | - | - | - | - | - | - | - | - | - | %s |" % (
            r["kernel"], r["set"], ("%s (%d)" % (r["ours_form"], r["ours_n"])) if r.get("ours_form") else "-",
            fmt(r.get("ours_smax")), r["why"]))
        continue
    db = r.get("dynbuf")
    dbs = ("%.0f (%s, n=%d, %s)" % (db["smax"], db["arm"], db["n"], db["npnr"][:8])) if db else "-"
    L.append("| %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
        r["kernel"], r["set"], r["status"], ("%s (%d)" % (r["ours_form"], r["ours_n"])) if r.get("ours_form") else "-",
        rng(r, "ours_smax", "ours_smax_min", "ours_smax_max"), ("%s (%d)" % (r["dyn_form"], r["dyn_n"])) if r.get("dyn_form") else "-",
        rng(r, "dyn_so", "dyn_so_min", "dyn_so_max"), ("**%.3f**" % r["ratio_so"]) if r.get("ratio_so") else "-",
        fmt(r.get("dyn_smax")), fmt(r.get("ratio_smax"), "%.3f"), fmt(r.get("ours_meas")), fmt(r.get("dyn_meas")),
        fmt(r.get("ratio_meas"), "%.3f"), dbs, r.get("dyn_hold", "-"), rep(r) if r.get("dyn_form") else "-",
        "; ".join(([r["why"]] if r.get("why") else []) + r["notes"])))
L.append("")


def geo(rs, key):
    v = [r[key] for r in rs if r.get(key)]
    return gmean(v), len(v)


def gs(t):
    """a geomean and its count as text: 'none' when no kernel qualifies (never a bare nan)"""
    return ("%.3f over %d kernels" % t) if t[1] else "none (0 kernels)"


both = [r for r in out if "ratio_so" in r]
clean = [r for r in both if r["in_geomean"]]
c37 = [r for r in clean if r["set"] == "h"]
L += ["## Geomeans (ours / Dynamatic; each side its picked form per kernel; CLEAN + PROVISIONAL, >= %d reported seeds per side)" % a.min_seeds, ""]
for lab, rs in (("the 37 + the validation 21 (the %d other suite kernels have no route on either side)" % len(SUITE_REST), clean),
                ("the 37 only", c37), ("validation only", [r for r in clean if r["set"] == "v"])):
    g1, n1 = geo(rs, "ratio_so")
    g2, n2 = geo(rs, "ratio_smax")
    g3, n3 = geo(rs, "ratio_meas")
    L.append("- **%s: ours SLOW_MAX / Dynamatic slow sign-off (CRPR, U 3 %%) %s** (HEADLINE); conservative, "
             "SLOW_MAX / SLOW_MAX (Dynamatic ideal clock) %s; typical silicon, measured band / measured band %s."
             % (lab, gs((g1, n1)), gs((g2, n2)), gs((g3, n3))))
co = [r for r in clean if r["status"] == "CLEAN"]
L.append("- CLEAN only (no provisional kernel): sign-off %s (%s)." % (gs(geo(co, "ratio_so")), ", ".join(r["kernel"] for r in co)))
nsd = [r for r in both if r["status"] in ("CLEAN", "PROVISIONAL") and not r["in_geomean"]]
L.append("- Left out for fewer than %d reported seeds (shown, flagged): %s." % (a.min_seeds, ", ".join(
    "%s (ours %s, Dyn %s)" % (r["kernel"], r.get("ours_n"), r.get("dyn_n")) for r in nsd) or "none"))
g1, n1 = geo(both, "ratio_so")
L.append("- Context, NOT a headline: every kernel with both sides, NOT-CLEAN included (not signed off, failed ship routes): "
         "sign-off ratio %s." % gs((g1, n1)))
L.append("- Kernels in the headline geomean: " + (", ".join("%s%s" % (r["kernel"], "*" if r["status"] == "PROVISIONAL" else "")
                                                            for r in clean) or "none") + " (* provisional).")
hf = [r for r in clean if r.get("dyn_hold", "").split("/")[0] not in ("0", "")]
L.append("- Dynamatic hold (A4-5): %d of the %d geomean kernels have a picked Dynamatic route that FAILs fast-corner hold "
         "(flagged 'needs repair', setup figure kept); repaired-period sensitivity measured on %d of them." % (
             len(hf), len(clean), sum(1 for r in hf if r.get("dyn_rep"))))
# sensitivities
sens = [r for r in clean if r.get("dynbuf")]
if sens:
    v = [r["ours_smax"] / r["dynbuf"]["smax"] for r in sens]
    L.append("- Sensitivity, Dynamatic's best clock (dynbuf sample, %s; held-out seeds; npnr %s): on %s the SLOW_MAX ratio "
             "becomes %s (on-merges: %s)." % (",".join(sorted(set(r["dynbuf"]["src"] for r in sens))),
                                              ",".join(sorted(set(r["dynbuf"]["npnr"][:16] for r in sens))),
                                              ", ".join(r["kernel"] for r in sens), ", ".join("%.3f" % x for x in v),
                                              ", ".join(fmt(r.get("ratio_smax"), "%.3f") for r in sens)))
nsb = [r for r in both if r.get("dynbuf")]
L.append("- dynbuf rows present for: %s (of them in the CLEAN geomean: %s)." % (
    ", ".join(r["kernel"] for r in nsb) or "none", ", ".join(r["kernel"] for r in sens) or "none"))
rs_ = [r for r in clean if r.get("rolled_smax_est")]
if rs_:
    adj = [r["ours_smax"] / min(r["dyn_so"], r.get("rolled_smax_est") or r["dyn_so"]) for r in clean if r.get("ratio_so")]
    win = [r["kernel"] for r in rs_ if r["rolled_smax_est"] < r["dyn_so"]]
    L.append("- Sensitivity, Dynamatic's rolled C (NOT routed on a21: headline38/dyn.tsv's 6e5d routes, cycles x sta_ps at the "
             "measured band x the kernel's a21 median sign-off / sta_meas -- an estimate): rolled would be Dynamatic's best "
             "on %s; the headline geomean would move %.3f -> %.3f." % (", ".join(win) or "no kernel", geo(clean, "ratio_so")[0], gmean(adj)))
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
      "- Dynamatic's hold at the fast corner (audit T272 A4-5, adopted 12-23): the 'Dyn hold' column counts the picked "
      "routes whose fast-corner hold check FAILs (hold_fast.py's exact CRPR slack; prjxray's per-element min/max read as "
      "variation: AUDIT_ASK Q17) and names the failing capture-pin classes (collect_dyn_routes.py, from each route's "
      "hold.txt: D = flop D, DIADI = RAMB18 data-in under the wrapper's WRITE_FIRST). Such a route keeps its row and its setup "
      "figure, flagged 'needs repair'; hold is not in the pick. The datasheet value per pin class (DS187; BRAM write mode) "
      "is to be checked before a FAIL is called real, and ours charged the same values. The repaired-period column needs "
      "a hold-repaired re-route of each failing picked route (--dyn-repaired; planned: npnr's v34b hold3 build, "
      "JOURNAL 12-23 17:26Z): 'not measured' until then.",
      "- Selection protocol: %s" % ("ours uses flow v34's seed-1 pick (seeds other than 1 reported); Dynamatic's a21 menu "
                                    "is still picked in-sample over its seeds 1-4 (dynfair item 6 measured the in-sample / "
                                    "leave-one-out difference at 0.000 on its 19 multi-front kernels). Dynamatic's 4.2 figure "
                                    "(pick.py table mode: seed-1 pick over on-merges + MILP + port B, held-out seeds 2-5) "
                                    "is not read here." if a.v34 else "both sides in-sample (pick_full) on today's rows; flow "
                                    "v34's refresh brings the seed-1 protocol for ours (--v34)."),
      "- Ours under --v34: the refresh measures the kernel window at SLOW_MAX only and writes no area.tsv; the typical "
      "column, our area and our throughput (rtz) read 'not measured' / '-' unless collect_v34.py's rows carry "
      "kwin_meas_ps / rtz_smax_ps (asked of helper v34flow 12-23).", ""]
# metrics table
L += ["## Metrics on every row with both sides (area, throughput, energy proxy)", "",
      "| kernel | Dyn area whole: LUT / FF / CARRY4 / DSP / RAMB18 / slices | Dyn area kernel-only | ours area kernel-only: LUT / FF / "
      "CARRY4 / DSP / RAMB18 / slices; delay-line LUTs separate | ours calls/s back to back, SLOW_MAX (rtz charged) | Dyn calls/s, slow sign-off (>=: no overlap counted) | "
      "ours calls/s, meas | Dyn calls/s, meas | energy proxy (toggles) |", "|---|---|---|---|---|---|---|---|---|"]
for r in both:
    ar = r.get("dyn_area") or {}
    aw = " / ".join(fmt(ar.get(x)) for x in ("lut", "ff", "carry4", "dsp", "ramb18", "slices"))
    ak = " / ".join(fmt(ar.get(x)) for x in ("k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices"))
    n = calls.get(r["kernel"]) or r.get("dyn_calls")
    to = (n / ((r["ours_smax"] + r["ours_rtz_smax"]) * 1e-9)) if n and r.get("ours_rtz_smax") is not None else None
    tm = (n / ((r["ours_meas"] + r["ours_rtz_meas"]) * 1e-9)) if n and r.get("ours_meas") and r.get("ours_rtz_meas") is not None else None
    td = (n / (r["dyn_so"] * 1e-9)) if n else None
    tdm = (n / (r["dyn_meas"] * 1e-9)) if n and r.get("dyn_meas") else None
    r.update(thr_ours_smax=to, thr_dyn_signoff=td, thr_dyn_smax=(n / (r["dyn_smax"] * 1e-9)) if n and r.get("dyn_smax") else None,
             thr_ours_meas=tm, thr_dyn_meas=tdm, calls_n=n)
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
     "ours_menu", "dyn_menu", "cmp_ours", "cmp_dyn", "why", "notes",
     "in_geomean", "pick_rule", "ours_seeds", "ours_smax_min_ns", "ours_smax_max_ns", "dyn_signoff_min_ns",
     "dyn_signoff_max_ns", "dyn_hold_pins", "dyn_repaired_signoff_ns", "ratio_repaired", "dyn_repaired_note", "thr_dyn_signoff"]


def g(r, k):
    m = {"ours_smax_ns": "ours_smax", "ours_meas_ns": "ours_meas", "ours_rtz_smax_ns": "ours_rtz_smax",
         "ours_rtz_meas_ns": "ours_rtz_meas", "dyn_cycles": "dyn_cyc", "dyn_smax_ns": "dyn_smax", "dyn_signoff_ns": "dyn_so",
         "dyn_meas_ns": "dyn_meas", "dyn_hold_worst_ps": "dyn_hold_worst", "ratio_signoff": "ratio_so", "calls": "calls_n",
         "rolled_smax_est_ns": "rolled_smax_est", "ours_smax_min_ns": "ours_smax_min", "ours_smax_max_ns": "ours_smax_max",
         "dyn_signoff_min_ns": "dyn_so_min", "dyn_signoff_max_ns": "dyn_so_max", "dyn_repaired_signoff_ns": "dyn_rep",
         "ratio_repaired": "ratio_rep", "dyn_repaired_note": "dyn_rep_txt"}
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
