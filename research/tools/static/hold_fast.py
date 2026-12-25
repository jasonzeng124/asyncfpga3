#!/usr/bin/env python3
"""hold_fast.py XRAY_SDF [--arcs ARCS_TSV] [--uncertainty PS] [--json OUT] [--worst N] -- the HOLD check of a
synchronous (Dynamatic) route at the FAST corner (owner 2026-12-22 22:47: Dynamatic is signed off with setup at the
slow corner and hold at the fast corner; dyn_sta.py --signoff slow is the setup half, this is the hold half).

Input: cells/gls/fid/xray_delay.py's SDF of the route (triples FAST_MIN : SLOW_MIN : SLOW_MAX per arc; gls38.sh's
gls/xray.sdf) and, for the capture clock's FAST_MAX, the same run's --arcs TSV (all four prjxray columns per arc; the
SDF drops FAST_MAX).  Without --arcs only the optimistic bound below is computed.

Per capture pin n (every SETUPHOLD against a clock pin c):
  data(n) = min over flop-to-flop paths of  clk arrival at the launching clock pin (FAST_MIN)
                                          + clk->Q (FAST_MIN) + every arc on the path (FAST_MIN)
            (shortest path, Dijkstra from every launch; combinational loops do not matter for a minimum)
  hold(n) = the largest number in the SETUPHOLD's hold field (nextpnr's single value for slice flops -- 262 ps on
            D, above prjxray's FF_INIT HOLD DIN window 0.181..0.225 ns; prjxray's window top for RAMB18E1 and a
            registered DSP48E1 as xray_delay.py writes them);
  slack(n) = data(n) - (capture clock arrival at c + hold(n) + U), U = --uncertainty (the same U as setup's).
Three capture-clock arrivals, so three bounds:
  same   : FAST_MIN on the capture side too: launch and capture clocks at the same fast-corner delay (no on-chip
           variation).  OPTIMISTIC: a failure here is a real hold failure of the route at the fast corner.
  crpr   : FAST_MIN on the common part (PS7 FCLKCLK -> BUFGCTRL -> its output) and FAST_MAX on the BUFG -> pin leg.
           The common-path pessimism of the PS7 -> BUFG part is removed; the BUFG -> pin legs share the clock spine,
           which prjxray's per-sink arcs cannot separate, so this is still PESSIMISTIC.
  nocrpr : FAST_MAX on the whole capture clock path (most pessimistic).
A route signs off on hold if crpr's worst slack >= 0; it fails if same's worst slack < 0; between the two it is
undecided with this data (prjxray gives one number per source-to-sink route, not per clock-tree segment).
  exact  : with --crpr (research/tools/static/clock_crpr.py: the clock net's prjxray RC tree per clock pin), the
           capture clock at FAST_MAX minus, per (launch, capture) pair, the FAST_MAX - FAST_MIN of the tree elements
           the two clock pins share (common-path pessimism removal, as Vivado's hold report does). Per capture pin,
           every launch whose earliest arrival is within the pin's own leg spread of the earliest launch is checked
           (a launch later than that cannot be worse), so the figure is exact for this delay data. With --crpr the
           verdict is exact's: PASS if its worst slack >= 0, else FAIL.
Cells with connected pins but no arc (old SDFs: registered DSP48E1 without xray_delay.py's DSP patch) are not
checked; their count is printed.
COVERAGE (helper racehole 12-23; npnr v34 review finding 9: these were counts only). What this check cannot time makes
the verdict UNCHECKED (never PASS; a FAIL stays FAIL):
  - a SLICE_LUTX with a write-side pin (CLK / WE / DI* / WA*: a LUT-RAM or SRL) driven by a non-constant net: nextpnr
    writes no SETUPHOLD for those pins and no clock-to-out for the stored data, so neither its write nor its read is
    timed (each such pin, and every endpoint its O5 / O6 reaches, is unchecked; the flows synthesise with -nosrl
    -nolutram, so none is expected);
  - an endpoint with no capture-clock arrival (a clock not from the PS7 FCLKCLK -> BUFGCTRL tree) whose data is not
    constant;
  - an endpoint no launch reaches whose data comes from anything but constants and the PS7 (a source this SDF does not
    time: a cell output with no arc in, a launch without a clock arrival).
  Stated, not gating: endpoints whose only non-constant sources are PS7 outputs (prjxray has no PS7 output timing; the
  harness boundary, as for the GLS); PS7_GATES = True makes them UNCHECKED too.  Endpoints fed by constants only cannot
  change and need no check.  SR pins: the SDF's SETUPHOLD on SR is nextpnr's default (100 ps setup and hold; our
  ff-timing patch looks up D and CE only); prjxray-db's CLB timings (FF_INIT_Q[HL] / REG_INIT_FF_Q[HL]) have RECOVERY
  0.279..0.404 / REMOVAL -0.305..-0.232 ns for SR, so the hold checked here is the more pessimistic one.
"""
import argparse
import collections
import heapq
import json
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "suite"))
from dyn_sta import CLOCK_PINS, RE_TRI, split_pin, tokenize  # noqa: E402


def unescape(name):
    """an SDF name's backslash escapes undone (\\x -> x), as research/data/static/patches/dynsta/dyn_sta.patch's: the
    landed research/tools/suite/dyn_sta.py defines none (the import of it failed at 69707e22fee: npnr 12-24 20:38)."""
    return re.sub(r"\\(.)", r"\1", name)


def fields(lst):
    """['a:b:c'] or ['a'] -> (a, b, c) floats, or None for '()'."""
    if not lst:
        return None
    m = RE_TRI.match(("(" + " ".join(lst) + ")").replace(" ", ""))
    if not m:
        raise ValueError("bad triple %r" % lst)
    a = float(m.group(1))
    return (a, float(m.group(2)), float(m.group(3))) if m.group(2) is not None else (a, a, a)


def fmin(cols):
    """an arc's rise/fall columns -> its FAST_MIN (the smaller of the columns: a minimum-delay check)."""
    v = [fields(x)[0] for x in cols if fields(x) is not None]
    return min(v) if v else 0.0


def key(node):
    return unescape(node[0]) + "/" + node[1]


PS7_GATES = False     # True: endpoints fed only by PS7 outputs (and constants) are UNCHECKED too (an A/B arm)


def is_const(node, ctypes):
    nm = unescape(node[0])
    return ctypes.get(node[0]) in ("PSEUDO_GND", "PSEUDO_VCC") or "$PACKER_" in nm or "PACKER_GND" in nm \
        or "PACKER_VCC" in nm


def coverage(arcs, launch, lpin, hold, cpin, carr, dist, ctypes):
    """the endpoints this check cannot time (see COVERAGE above): a dict of counts, examples, and 'unchecked' (the
    number that makes the verdict UNCHECKED)."""
    succ, indeg = collections.defaultdict(list), collections.Counter()
    for s_, d_, w in arcs:
        succ[s_].append(d_)
        indeg[d_] += 1
    # LUT-RAM / SRL: a SLICE_LUTX with a non-constant net into a pin other than A1..A6
    wpins = [(s_, d_) for s_, d_, w in arcs if ctypes.get(d_[0]) == "SLICE_LUTX" and not re.match(r"^[AO]\d$", d_[1])
             and not is_const(s_, ctypes)]
    lram = set(d_[0] for _, d_ in wpins)
    srcs = set(s_ for s_, d_, w in arcs) | set(launch)
    fed = set(d_[0] for s_, d_, w in arcs)        # instances with a net into any pin
    unk = set()                                   # data sources this SDF does not time
    for n in srcs:
        if indeg[n] or is_const(n, ctypes) or ctypes.get(n[0]) == "PS7_PS7":
            continue
        if n in launch and carr.get(lpin[n]) is not None:
            continue
        if n not in launch and n[0] not in fed:   # a cell with no input at all (a LUT with no inputs) is a constant
            continue
        unk.add(n)
    unk |= set((i, o) for i in lram for o in ("O5", "O6"))

    def reach(starts):
        seen, st = set(starts), list(starts)
        while st:
            u = st.pop()
            for v in succ[u]:
                if v not in seen:
                    seen.add(v)
                    st.append(v)
        return seen
    ru = reach(unk)
    rp = reach([n for n in srcs if ctypes.get(n[0]) == "PS7_PS7"])
    rl = reach([n for n in launch if carr.get(lpin[n]) is not None])
    c = collections.Counter()
    ex = {}
    for n in hold:
        if carr.get(cpin[n]) is None:
            k = "nocap" if (n in ru or n in rp or n in rl) else "nocap_const"
        elif dist.get(n) is None:
            k = "unreached_other" if n in ru else "unreached_ps7" if n in rp else "unreached_const"
        else:
            k = "timed_partial" if n in ru else "timed"
        c[k] += 1
        ex.setdefault(k, key(n))
    c["lutram_srl_cells"] = len(lram)
    c["lutram_srl_write_pins"] = len(wpins)
    if wpins:
        ex["lutram_srl_write_pins"] = key(wpins[0][1])
    unchecked = c["nocap"] + c["unreached_other"] + c["timed_partial"] + c["lutram_srl_write_pins"] + (
        c["unreached_ps7"] if PS7_GATES else 0)
    return {"counts": dict(c), "examples": ex, "unchecked": unchecked}


def parse(path):
    tree = tokenize(open(path).read())
    df = tree[0]
    assert df[0] == "DELAYFILE", "not an SDF"
    arcs, clk_arcs = [], []          # (src, dst, FAST_MIN)
    launch, lpin = {}, {}            # Q node -> clk->Q FAST_MIN, its clock pin node
    hold, cpin = {}, {}              # D node -> hold ps, its clock pin node
    ctypes, has_arc = {}, set()
    for item in df[1:]:
        if not isinstance(item, list) or not item or item[0] != "CELL":
            continue
        ctype = inst = None
        for sub in item[1:]:
            if sub[0] == "CELLTYPE":
                ctype = sub[1].strip('"')
            elif sub[0] == "INSTANCE":
                inst = sub[1] if len(sub) > 1 else ""
        if inst:
            ctypes[inst] = ctype
        for sub in item[1:]:
            if sub[0] == "DELAY":
                for ab in sub[1:]:
                    if ab[0] != "ABSOLUTE":
                        continue
                    for a in ab[1:]:
                        if a[0] == "INTERCONNECT":
                            s_, d_ = split_pin(a[1]), split_pin(a[2])
                            arcs.append((s_, d_, fmin(a[3:5])))
                            clk_arcs.append((s_, d_, fmin(a[3:5])))
                        elif a[0] == "IOPATH":
                            has_arc.add(inst)
                            pin_in = a[1][-1] if isinstance(a[1], list) else a[1]
                            d = fmin(a[3:5])
                            if ctype == "BUFGCTRL":
                                clk_arcs.append(((inst, pin_in), (inst, a[2]), d))
                            if CLOCK_PINS.match(pin_in):
                                node = (inst, a[2])
                                launch[node] = min(launch.get(node, 1e18), d)
                                lpin[node] = (inst, pin_in)
                            else:
                                arcs.append(((inst, pin_in), (inst, a[2]), d))
            elif sub[0] == "TIMINGCHECK":
                for t in sub[1:]:
                    if t[0] != "SETUPHOLD":
                        continue
                    has_arc.add(inst)
                    dpin = t[1][-1] if isinstance(t[1], list) else t[1]
                    cp = t[2][-1] if isinstance(t[2], list) else t[2]
                    if not CLOCK_PINS.match(cp):
                        continue
                    h = fields(t[4]) if len(t) > 4 else None
                    if h is None:
                        continue
                    node = (inst, dpin)
                    hold[node] = max(hold.get(node, -1e18), max(h))
                    cpin[node] = (inst, cp)
    return arcs, clk_arcs, launch, lpin, hold, cpin, ctypes, has_arc


def clock_tree(clk_arcs, ctypes, fmax):
    """{clock pin: (FAST_MIN arrival, crpr arrival, FAST_MAX arrival)} through PS7 FCLKCLK* -> ... -> BUFGCTRL -> pins.
    fmax: {(src key, dst key): FAST_MAX} from --arcs, or None."""
    succ = collections.defaultdict(list)
    for s_, d_, w in clk_arcs:
        succ[s_].append((d_, w))
    roots = [n for n in succ if ctypes.get(n[0]) == "PS7_PS7" and n[1].startswith("FCLKCLK")]
    arr, missing = {}, 0
    # state: (node, FAST_MIN sum, common FAST_MIN sum, leg FAST_MAX sum, FAST_MAX sum, past a BUFG)
    stack = [(r, 0.0, 0.0, 0.0, 0.0, False) for r in roots]
    while stack:
        n, a_min, c_min, leg_max, a_max, past = stack.pop()
        for d_, w in succ[n]:
            wmax = None
            if fmax is not None:
                wmax = fmax.get((key(n), key(d_)))
                if wmax is None:
                    missing += 1
                    wmax = float("inf")
            nm = a_min + w
            if ctypes.get(d_[0]) == "BUFGCTRL" or (n[0] == d_[0] and ctypes.get(n[0]) == "BUFGCTRL"):
                # into or through the BUFG: common to every pin
                nc, nleg = c_min + w, 0.0
            elif past:
                nc, nleg = c_min, leg_max + (wmax if wmax is not None else 0.0)
            else:
                nc, nleg = c_min + w, 0.0
            nmax = a_max + (wmax if wmax is not None else 0.0)
            ctype_d = ctypes.get(d_[0])
            if ctype_d == "BUFGCTRL" and d_[1].startswith("O"):
                stack.append((d_, nm, nc, 0.0, nmax, True))
            elif ctype_d == "BUFGCTRL":
                stack.append((d_, nm, nc, 0.0, nmax, False))
            else:
                old = arr.get(d_)
                crpr = nc + nleg
                new = (nm, crpr, nmax)
                if old is not None:
                    new = (min(old[0], nm), max(old[1], crpr), max(old[2], nmax))
                arr[d_] = new
    return arr, roots, missing


def earliest(arcs, launch, lpin, carr):
    succ = collections.defaultdict(list)
    for s_, d_, w in arcs:
        succ[s_].append((d_, w))
    dist, pred, h, cnt = {}, {}, [], 0
    nolclk = 0
    for n, cq in launch.items():
        c = carr.get(lpin[n])
        if c is None:
            nolclk += 1
            continue
        t = c[0] + cq
        if t < dist.get(n, 1e18):
            dist[n] = t
            heapq.heappush(h, (t, cnt, n))
            cnt += 1
    while h:
        t, _, u = heapq.heappop(h)
        if t > dist.get(u, 1e18):
            continue
        for v, w in succ[u]:
            nt = t + max(w, 0.0)
            if nt < dist.get(v, 1e18):
                dist[v] = nt
                pred[v] = (u, w)
                heapq.heappush(h, (nt, cnt, v))
                cnt += 1
    return dist, pred, nolclk


def crpr_exact(path, arcs, launch, lpin, hold, cpin, carr, dist, U):
    """-> (worst slack, its capture node, its launch node, n < 0, n checked, n pairs missing a pin, n mismatches)."""
    d = json.load(open(path))
    spread = [e[1] - e[0] for e in d["elements"]]
    paths = {k: v["path"] for k, v in d["sinks"].items()}
    legsp = {k: sum(spread[i] for i in p) for k, p in paths.items()}

    def credit(lk, ck):
        p1, p2 = paths.get(lk), paths.get(ck)
        if p1 is None or p2 is None:
            return None
        s = 0
        for x, y in zip(p1, p2):
            if x != y:
                break
            s += spread[x]
        return s
    rsucc = collections.defaultdict(list)
    for s_, d_, w in arcs:
        rsucc[d_].append((s_, max(w, 0.0)))
    A = {}
    for n, cq in launch.items():
        c = carr.get(lpin[n])
        if c is not None:
            A[n] = c[0] + cq
    amin = min(A.values())
    worst = (1e18, None, None)
    nf = nchk = nmiss = nlate = 0
    failpins = collections.Counter()
    for n, hv in hold.items():
        c = carr.get(cpin[n])
        dn = dist.get(n)
        if c is None or dn is None:
            continue
        ck = key(cpin[n])
        bound = dn + legsp.get(ck, 0.0)
        best, bl, found_min = 1e18, None, 1e18
        seen = {n: 0.0}
        h = [(0.0, 0, n)]
        cnt = 1
        while h:
            t, _, u = heapq.heappop(h)
            if t > seen.get(u, 1e18):
                continue
            if u in A and A[u] + t <= bound + 1e-6:
                arr = A[u] + t
                found_min = min(found_min, arr)
                cr = credit(key(lpin[u]), ck)
                if cr is None:
                    cr = 0.0
                    nmiss += 1
                sl = arr - (c[1] - cr + hv + U)
                if sl < best:
                    best, bl = sl, u
            for v, w in rsucc[u]:
                nt = t + w
                if nt + amin <= bound + 1e-6 and nt < seen.get(v, 1e18):
                    seen[v] = nt
                    heapq.heappush(h, (nt, cnt, v))
                    cnt += 1
        if abs(found_min - dn) > 0.01:
            nlate += 1
        if bl is None:
            continue
        nchk += 1
        if best < 0:
            nf += 1
            failpins[re.sub(r"\d+$", "", n[1])] += 1
        if best < worst[0]:
            worst = (best, n, bl)
    crpr_exact.failpins = dict(failpins)
    return worst[0], worst[1], worst[2], nf, nchk, nmiss, nlate


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sdf")
    ap.add_argument("--arcs", default=None, help="xray_delay.py --arcs TSV of the same run (FAST_MAX of the clock)")
    ap.add_argument("--uncertainty", type=float, default=0.0, help="clock uncertainty U, ps, added to every hold")
    ap.add_argument("--json", default=None)
    ap.add_argument("--worst", type=int, default=5, help="list the N worst endpoints (same bound)")
    ap.add_argument("--crpr", default=None, help="clock_crpr.py JSON of the same route (exact common-path removal)")
    a = ap.parse_args()
    arcs, clk_arcs, launch, lpin, hold, cpin, ctypes, has_arc = parse(a.sdf)
    fmax = None
    if a.arcs:
        fmax = {}
        with open(a.arcs) as f:
            h = f.readline().rstrip("\n").split("\t")
            ix = {k: i for i, k in enumerate(h)}
            for line in f:
                r = line.rstrip("\n").split("\t")
                if r[ix["kind"]] not in ("IC", "IO"):
                    continue
                k = (r[ix["src"]], r[ix["dst"]])
                v = float(r[ix["fast_max_ps"]])
                fmax[k] = max(fmax.get(k, -1e18), v)
    carr, roots, missing = clock_tree(clk_arcs, ctypes, fmax)
    if not roots:
        sys.exit("hold_fast: no PS7 FCLKCLK clock root in %s" % a.sdf)
    dist, pred, nolclk = earliest(arcs, launch, lpin, carr)
    res = []
    nocap_clk = unreached = 0
    for n, hv in hold.items():
        c = carr.get(cpin[n])
        if c is None:
            nocap_clk += 1
            continue
        d = dist.get(n)
        if d is None:
            unreached += 1
            continue
        req = [x + hv + a.uncertainty for x in c]
        res.append((d - req[0], d - req[1], d - req[2], n, d, c, hv))
    if not res:
        sys.exit("hold_fast: no hold endpoint reached")
    # cells with connected pins and no arc at all (not checked)
    conn = set()
    for s_, d_, w in arcs:
        conn.add(s_[0])
        conn.add(d_[0])
    untimed = collections.Counter(ctypes.get(i, "?") for i in conn if i not in has_arc and i in ctypes and
                                  ctypes.get(i) not in ("PS7_PS7", "BUFGCTRL") and "$PACKER_GND_NET$LUT" not in i
                                  and "$PACKER_VCC_NET$LUT" not in i)
    names = ("same", "crpr", "nocrpr") if fmax is not None else ("same",)
    exact = None
    if a.crpr:
        if fmax is None:
            sys.exit("hold_fast: --crpr needs --arcs (the capture clock's FAST_MAX)")
        exact = crpr_exact(a.crpr, arcs, launch, lpin, hold, cpin, carr, dist, a.uncertainty)
    print("hold_fast: %s" % a.sdf)
    print("  clock: %d root(s), %d clock pins reached; FAST_MAX %s%s; U = %.1f ps" % (
        len(roots), len(carr), "from %s" % a.arcs if fmax is not None else "NOT given (only the 'same' bound)",
        (", %d clock arc(s) missing from --arcs (charged as infinite)" % missing) if missing else "", a.uncertainty))
    print("  endpoints: %d hold checks timed, %d without a reached clock pin, %d not reached by any launch; %d launch "
          "pins without a clock arrival" % (len(res), nocap_clk, unreached, nolclk))
    print("  untimed cells (connected, no arc; their pins are not checked): %s" % (
        ", ".join("%s %d" % kv for kv in sorted(untimed.items())) or "none"))
    cov = coverage(arcs, launch, lpin, hold, cpin, carr, dist, ctypes)
    cc = cov["counts"]
    print("  coverage: %d UNCHECKED (no capture clock, data not constant %d; unreached from a source this SDF does not "
          "time %d; timed but also fed by one %d; LUT-RAM / SRL write pins %d on %d cell(s)); stated, not gating: PS7 -> "
          "fabric endpoints %d%s; constant-fed endpoints %d" % (
              cov["unchecked"], cc.get("nocap", 0), cc.get("unreached_other", 0), cc.get("timed_partial", 0),
              cc.get("lutram_srl_write_pins", 0), cc.get("lutram_srl_cells", 0), cc.get("unreached_ps7", 0),
              " (PS7_GATES: gating)" if PS7_GATES else "", cc.get("unreached_const", 0) + cc.get("nocap_const", 0)))
    for k, v in sorted(cov["examples"].items()):
        if k not in ("timed",):
            print("    e.g. %s: %s" % (k, v))
    out = {"sdf": a.sdf, "uncertainty_ps": a.uncertainty, "n_checks": len(res), "untimed": dict(untimed),
           "coverage": cov}
    for i, nm in enumerate(names):
        w = min(res, key=lambda r: r[i])
        nf = sum(1 for r in res if r[i] < 0)
        print("  %-6s worst slack %8.1f ps, %5d of %d checks < 0   (worst at %s)" % (nm, w[i], nf, len(res), key(w[3])))
        out[nm] = {"worst_slack_ps": w[i], "n_fail": nf, "worst_at": key(w[3])}
    if exact is not None:
        ws, wn, wl, nf, nchk, nmiss, nlate = exact
        print("  exact  worst slack %8.1f ps, %5d of %d checks < 0   (worst at %s, launched by %s; clock tree from %s; "
              "%d pairs with a pin missing from it, credited the BUFG part only; %d checks whose earliest launch the "
              "reverse search did not reproduce)" % (ws, nf, nchk, key(wn), key(wl) if wl else "-", a.crpr, nmiss, nlate))
        out["exact"] = {"worst_slack_ps": ws, "n_fail": nf, "worst_at": key(wn), "launch": key(wl) if wl else "",
                        "n_pin_missing": nmiss, "n_search_mismatch": nlate, "fail_pins": crpr_exact.failpins}
        print("  exact  checks < 0 by capture pin: %s" % (", ".join("%s %d" % kv for kv in
                                                                    sorted(crpr_exact.failpins.items())) or "none"))
        verdict = "PASS" if ws >= 0 else "FAIL"
        if verdict == "PASS" and cov["unchecked"]:
            verdict = "UNCHECKED"
        print("  hold_verdict %s  (exact common-path removal: PASS if exact >= 0 and nothing UNCHECKED)" % verdict)
    else:
        verdict = ("PASS" if fmax is not None and out["crpr"]["worst_slack_ps"] >= 0 else
                   "FAIL" if out["same"]["worst_slack_ps"] < 0 else "UNDECIDED")
        if verdict == "PASS" and cov["unchecked"]:
            verdict = "UNCHECKED"
        print("  hold_verdict %s  (PASS: crpr >= 0 and nothing UNCHECKED; FAIL: same < 0; else UNDECIDED)" % verdict)
    out["verdict"] = verdict
    print("  worst %d endpoints by the 'same' bound: slack_same slack_crpr slack_nocrpr | data clk(min/crpr/max) hold"
          % a.worst)
    for r in sorted(res, key=lambda r: r[0])[:a.worst]:
        print("    %8.1f %8.1f %8.1f | %7.1f %7.1f/%7.1f/%7.1f %6.1f  %s" % (
            r[0], r[1] if fmax is not None else float("nan"), r[2] if fmax is not None else float("nan"),
            r[4], r[5][0], r[5][1], r[5][2], r[6], key(r[3])))
    w = min(res, key=lambda r: r[0])
    path, n = [], w[3]
    while n in pred:
        u, wt = pred[n]
        path.append("%s (+%.1f)" % (key(n), wt))
        n = u
    path.append("%s (launch: clk %.1f + clk->Q %.1f)" % (key(n), carr[lpin[n]][0], launch.get(n, 0.0)))
    print("  shortest path to the worst endpoint (launch first):")
    for p in reversed(path):
        print("    " + p)
    if a.json:
        json.dump(out, open(a.json, "w"), indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main())
