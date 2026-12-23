#!/usr/bin/env python3
"""signoff_audit.py ROUTE_DIR --out DIR [--corners slow,fast] [--xray SDF] [--today DIR:BAND ...] -- the corner
sign-off of one route: every constraint corner_audit.py measures, at each prjxray corner, with each leg taken at the
side of the corner it is on (research/data/signoff/SIGNOFF.md; PROGRAM 2026-12-22 22:47 point 1, 23:16 item 4).

THE ASSIGNMENT (decided 2026-12-22 23:45Z): at each corner (SLOW, FAST) the path that must be LATER is taken at the
corner's MIN, the path that must be EARLIER at its MAX -- by SIDE, not by cell class. The audits already say which leg
is which: every must-be-later leg is a SHORTEST walk (a lower bound on the request, the close, the disturbance) and
every must-be-earlier leg a LONGEST walk (an upper bound on the data, the select). So this mode changes no rule: it
gives the shortest walks the MIN arcs and the longest walks the MAX arcs, in every walk implementation the audits use
(tighten.walk / shortest_to and the Timing tables, skew.walk and its compiled loop, corner_audit.walk_floor), with the
storage crossings' arcs (skew's binc) the same way. A delay line on the must-be-earlier side of a constraint (rule F's
flush, an E row's fork-out line on the select side) is therefore at MAX there and at MIN wherever it is a request.
The residual guards are 0 (GUARD_LO = GUARD_HI = 1, req_guard 0): the MIN / MAX spread of the corner is the derate.

Three numbers per constraint and corner (coordinator 2026-12-23, audit Q17; audit decides which is the rule):
  (a) no CRPR: the worst-case direction on every arc, shared ones included;
  (b) CRPR: a segment both legs share takes ONE value -- since formal A113 Q-S2 only a shared arc that every path from
      the launch to BOTH pins crosses (a bridge of both cones, inside one event; install_twin's bridge_credit), and
      the in-net credit only past such a bridge; any other shared arc gets no credit (--no-bridge: the stage-B credit). Computed EXACTLY where the audit's own walks expose both
      measured paths: rule E (skew.py's divergence point X: the replayed predecessor chains of the two walks; credit =
      sum over the shared arcs of MAX - MIN), tighten.check() rows (rule A / B: both legs from one start, paths from a
      predecessor-tracking replay of the same walks), rule J (arb_fork's shared-route estimate c, taken at MIN on the
      early leg and MAX on the late: an ESTIMATE, arb_fork's own). Every other row gets credit 0 (pessimistic) and is
      marked "nocrpr". prjxray gives ONE arc per net sink, so a net's trunk shared by two sinks cannot be split: the
      pessimistic split (no credit) is taken at every net fanout, and rows whose legs diverge at a fanout say so.
  (c) CRPR + one value per element TYPE per corner (no across-instance range): every cell arc (IOPATH) of the die at
      one value in [MIN, MAX], every interconnect arc at one value; both legs see the same values, so a shared segment
      cancels. The margin is concave in each value (a minimum of sums against a maximum of sums), so its worst case
      is at a vertex: the four runs {cells MIN, MAX} x {wires MIN, MAX}, no guards; (c) is the worst of the four.
Rows the verdict marks superseded (corner_audit.SUPERSEDED) are reported, not gated.
A113 Q-S1: the audits' DIRECT arc reads on a must-be-later term go through tighten.arc_later, which install_twin sets to
the corner's MIN; rule C reads the RAM clock (must be earlier) from the longest walk. Formal A114 F1: rule C's (b) is,
per start, X-relative where a node X dominates both pins (c_pair checks the three conditions), else the bridge credit.
A114 F2: the join dip on A'j rows is research/tools/signoff_joindip.py on this tool's output (each corner's twin run
carries corner_audit's aj_dip: every (launch, capture) pair's margin and its request walk's derivation). Formal A115:
the twin run (corner_audit.DIP_CAPTURE) grants an A'j row's sibling credit only if its path conditions hold on EVERY
path of the credit walk's derivation (corner_audit.credit_paths_ok, Q2); the credit's D rides on its leaf inside the dip
recursion (Q1); rule Ch is C's best + delta, delta = tighten.hold_delta (the ack -> the RAM's payload) at the corner's
MIN (Q3). (c) is reported, not a sign-off (A113 Q-S2).

Needs the prjxray SDF with all four values: cells/gls/fid/xray_delay.py writes FAST_MIN:SLOW_MIN:SLOW_MAX and, with
the FAST_MAX patch, "/* FAST_MAX n */" after each arc (--xray names it if it is not ROUTE_DIR/pnr/soak_xray.sdf).
Writes DIR/<corner>.tsv (one row per constraint: a, b, credit, c, the four vertices, today's margins if --today),
DIR/<corner>_gate.tsv and DIR/summary.txt. The environment is the caller's (the shipped flow's BD_* / CA_* knobs, as
corner_audit reads them); CA_FAST is not used here (every run is a fresh process).
THE GATE ROWS (B, research/tools/verdict/signoff_verdict.sh; LANDING items 3 and 4): DIR/<corner>_gate.tsv is corner_audit's
negative_sized.tsv computed on the twin run with every row at its (b) -- the sized kernel rows below 0, then
corner_audit.verdict_rows' gating rows: rule J / Ch below 0, a gating row not measured (rule J unresolved at the
corner's MIN and MAX: -1), U (a rule letter no set places), G (a gap the gap triage does not cover, e.g. A115's "hold not
checked"), Ix (a measured gap below 0), X (an audit exit not 0 / 1). The twin run is corner_audit's base run here (its
gap triage runs), as it is the sizer's (research/tools/signoff_size.py), so the two lists are one computation; the
summary line says "B gate rows N"."""
import argparse, collections, json, os, pathlib, re, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent
VERIFY = REPO / "cells" / "verify"
COLS = {"fmin": 0, "smin": 1, "smax": 2}          # positions in the xray triple; fmax is the comment
CORNERS = {"slow": ("smin", "smax"), "fast": ("fmin", "fmax")}
RE_ARC = re.compile(r"\((INTERCONNECT|IOPATH)\s")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")


def write_corner(xsdf, out, io_col, ic_col):
    """xsdf -> out with every IOPATH triple at io_col and every INTERCONNECT triple at ic_col (v:v:v), the comment
    dropped; SETUPHOLD and anything else kept as written (the RAM windows are single-valued in xray_delay).
    An arc whose corner MIN exceeds its MAX (prjxray-db gives some pips FAST min > max: npnr review2 #3) is read as the
    interval [min, max] at both sides -- MIN' = min, MAX' = max -- and counted (swapped_<kind>): taken as given, its MIN
    twin lay above its MAX weight, both legs were optimistic on it and credit() = MAX - MIN went negative (the premise
    of check()'s pair pruning, A117 / CAP, is credit >= 0)."""
    n = collections.Counter()
    lo_hi = {"fmin": ("fmin", "fmax"), "fmax": ("fmin", "fmax"), "smin": ("smin", "smax"), "smax": ("smin", "smax")}
    with open(out, "w") as f:
        for ln in open(xsdf):
            m = RE_ARC.search(ln)
            if m:
                col = io_col if m.group(1) == "IOPATH" else ic_col
                fmax = None
                if "fmax" in lo_hi[col]:
                    mf = RE_FMAX.search(ln)
                    if mf:
                        fmax = int(mf.group(1))
                    else:       # an arc xray_delay kept at nextpnr's one number (v:v:v): FAST_MAX is that number too
                        tri = set(RE_TRI.search(ln).groups()) if RE_TRI.search(ln) else set()
                        if len(tri) != 1:
                            sys.exit("signoff_audit: %s has no FAST_MAX comment on: %s (xray_delay.py's FAST_MAX "
                                     "patch)" % (xsdf, ln.strip()[:120]))
                        fmax = int(tri.pop())
                        if col == "fmax":
                            n["kept_" + m.group(1)] += 1
                swapped = []

                def pick(t, col=col, fmax=fmax, swapped=swapped):
                    c_lo, c_hi = lo_hi[col]
                    lo, hi = t.group(COLS[c_lo] + 1), (str(fmax) if c_hi == "fmax" else t.group(COLS[c_hi] + 1))
                    if int(lo) > int(hi):           # inverted at this corner: the interval [min, max]
                        swapped.append(1)
                        lo, hi = hi, lo
                    v = lo if col == c_lo else hi
                    return "(%s:%s:%s)" % ((str(int(v)) if col == "fmax" else v,) * 3)
                ln = RE_TRI.sub(pick, ln)
                if swapped:
                    n["swapped_" + m.group(1)] += 1
                ln = RE_FMAX.sub("", ln)
                n[m.group(1)] += 1
            f.write(ln)
    return n


RE_RAMCO = re.compile(r"\(IOPATH CLK(?:ARDCLK|BWRCLK) DO\w*\s+\((-?\d+):")


def ram_tco(sdf):
    """the RAMs' clock-to-out in a corner SDF written by write_corner (v:v:v): the largest CLK -> DO arc, or None
    (no RAMB18E1). Rule C compares the ack line with tighten.T_CO, a CONSTANT (2454 ps, SLOW_MAX); the sign-off reads
    it at the corner's side instead (FAST_MAX 1098 at the fast corner), as every walked arc is."""
    v = [int(m.group(1)) for m in map(RE_RAMCO.search, open(sdf)) if m]
    return max(v) if v else None


# ------------------------------------------------------------------ the child: one audit run in a fresh process
CR = {"E": {}, "check": [], "C": {}, "miss": 0, "twins": 0, "inverted": 0}


def install_twin(T, skew, CA, min_sdf, max_sdf, apply_check_crpr, net_credit=None, e_hooks=True):
    """Shortest walks on MIN arcs, longest on MAX arcs (see the docstring); CRPR captured for E and check() rows.
    e_hooks False: rule E's divergence records are NOT hooked here; install_twin.hook_e() hooks them later, on
    whatever skew.path_to / level_item are then (the sign-off sizer calls it after ca_fast.install, whose
    level_item reads a memoized walk without calling the function it replaced)."""
    WMIN, WMAX = {}, {}
    for path, W in ((min_sdf, WMIN), (max_sdf, WMAX)):
        e, _, _, _ = T.parse_sdf(pathlib.Path(path))
        for s, lst in e.items():
            for d, w in lst:
                W[(s, d)] = min(w, W.get((s, d), w))
    # an arc whose MIN is above its MAX after the parse (write_corner sorts the line's values; a folded bd_c2n_split arc,
    # whose lag is taken per SDF, can still invert): its MIN twin is clamped to its MAX, so credit() = MAX - MIN >= 0 on
    # every arc (npnr review2 #3), and counted
    inv = [k for k, m in WMIN.items() if k in WMAX and m > WMAX[k]]
    for k in inv:
        WMIN[k] = WMAX[k]
    CR["inverted"] = len(inv)
    twins, base_of = {}, {}

    def wmin(s, d, w):
        m = WMIN.get((s, d))
        if m is None:
            CR["miss"] += 1
            return w
        if w == m:              # already the MIN twin's (a twinned table handed to a direct read): not again
            return m
        M = WMAX.get((s, d))
        return m if (M is None or M == w or M == 0) else int(round(w * m / M))

    # formal A113 Q-S1: an arc the audits read DIRECTLY onto a must-be-LATER term (rules I / K / L's close, rule F's side
    # tap, skew --steer-self, corner_audit A'j) goes through tighten.arc_later: the corner's MIN here, as the walks
    T.arc_later = wmin

    def twin(obj, longest, incoming=False):
        if longest:
            return base_of.get(id(obj), obj)
        if id(obj) in base_of:
            return obj
        k = (id(obj), incoming)
        t = twins.get(k)
        if t is not None and t[0] is obj and t[2] == len(obj):
            return t[1]
        if incoming:     # binc {pin: [(src, w)]}
            new = {d: [(s, wmin(s, d, w)) for s, w in lst] for d, lst in obj.items()}
        else:
            new = {s: [(d, wmin(s, d, w)) for d, w in lst] for s, lst in obj.items()}
        twins[k] = (obj, new, len(obj))
        base_of[id(new)] = obj
        CR["twins"] += 1
        return new

    o_walk, o_short = T.walk, T.shortest_to
    T.walk = lambda edges, start, stops, longest, confine=None: o_walk(twin(edges, longest), start, stops, longest,
                                                                        confine)
    T.shortest_to = lambda edges, start, target, limit=200000: o_short(twin(edges, False), start, target, limit)
    # formal A115 Q3: rule C's hold bound, best + delta: delta (the ack -> the RAM's payload, every arc) at the corner's MIN
    o_hd = T.hold_delta
    T.hold_delta = lambda edges, ack, ram, limit=200000: o_hd(twin(edges, False), ack, ram, limit)
    o_skw = skew.walk

    def skw(walked_edges, stops, binc, feed, launch, longest, *a, **k):
        return o_skw(twin(walked_edges, longest), stops, twin(binc, longest, True), feed, launch, longest, *a, **k)
    skew.walk = skw
    C = getattr(skew, "_WALKC", None)
    if C is not None:
        class Proxy:
            def walk(self, *a):
                a = list(a)
                a[0] = twin(a[0], a[7])
                a[2] = twin(a[2], a[7], True)
                return C.walk(*a)
        skew._WALKC = Proxy()
    o_wf = CA.walk_floor

    def wf(skew_, walked_edges, stops, binc, feed, launch, longest, *a, **k):
        return o_wf(skew_, twin(walked_edges, longest), stops, twin(binc, longest, True), feed, launch, longest,
                    *a, **k)
    CA.walk_floor = wf
    # formal A114 F2: A'j rows record their request walks' derivations (corner_audit.walk_derive, on the same MIN twin)
    o_wd = CA.walk_derive

    def wd(skew_, walked_edges, stops, binc, feed, *a, **k):
        return o_wd(skew_, twin(walked_edges, False), stops, twin(binc, False, True), feed, *a, **k)
    CA.walk_derive = wd
    # row Ix's chain check (corner_audit._leg_pins, ixrow v2 / formal A116) re-derives a one-edge walk's pin chain by its own
    # shortest search over timing.early_edges / fall_edges and requires it to equal the walk's table (timing.early /
    # early_fall, made by T.walk, i.e. on the MIN twin): it must search the same MIN twin, or every leg "could not be
    # rebuilt pin by pin" and fails closed (land34, 12-23: digitdiv s1 Ix -118 ns at SLOW under the corner rule)
    o_lp = getattr(CA, "_leg_pins", None)
    if o_lp is not None:
        class _LegView:
            def __init__(self, t):
                self.early_edges, self.fall_edges = twin(t.early_edges, False), twin(t.fall_edges, False)
                self.early, self.early_fall, self.stops = t.early, t.early_fall, t.stops
        CA._leg_pins = lambda timing, nodes, falls: o_lp(_LegView(timing), nodes, falls)
    CA.DIP_CAPTURE = True

    def credit(path):       # [(level, node)...] of the shared prefix -> sum of MAX - MIN over its arcs
        c = 0
        for (_, a), (_, b) in zip(path, path[1:]):
            c += WMAX.get((a, b), 0) - WMIN.get((a, b), WMAX.get((a, b), 0))
        return c

    def tmin(path):
        return sum(WMIN.get((a, b), 0) for (_, a), (_, b) in zip(path, path[1:]))

    # formal A113 Q-S2: (b)'s credit is exact only for a shared arc that EVERY path from the launch to BOTH pins crosses
    # (a bridge of both cones), inside one event. The cheaper test formal allows: per credited row, each shared arc
    # (u, v) is credited only if removing it disconnects the launch from each pin; the search does not expand through a
    # storage node (another event) except those on the two measured paths; the credit stops at the first storage node
    # after the launch. Any arc that fails: no credit for it. A pin not reached at all: no credit for the row.
    GMAX = collections.defaultdict(list)
    for (a_, b_) in WMAX:
        GMAX[a_].append(b_)
    STOPS = []

    def stops_():
        if not STOPS:
            e_, _, _, _ = T.parse_sdf(pathlib.Path(max_sdf))
            STOPS.append(set(T.storage_nodes(e_)))
        return STOPS[0]

    def reach(src, q, cut, allow):
        st, seen, fr = stops_(), {src}, [src]
        while fr:
            nx = []
            for u in fr:
                if u != src and u in st and u not in allow:
                    continue
                for v in GMAX.get(u, ()):
                    if (u, v) == cut or v in seen:
                        continue
                    if v == q:
                        return True
                    seen.add(v)
                    nx.append(v)
            fr = nx
        return False

    def bridge_credit(pre, pins, chains):
        """-> (credit over the bridge arcs, bridge arcs, arcs, whole prefix bridged)"""
        nodes = [n for _, n in pre]
        allow = {n for ch in chains for _, n in ch}
        if len(nodes) == 1:                     # the legs leave the launch pin itself: no arc to test (whole, vacuously;
            return 0, 0, 0, True                # net_ok still tests the two sink arcs before any in-net credit)
        if len(nodes) < 2 or not all(reach(nodes[0], q, None, allow) for q in pins):
            return 0, 0, max(0, len(nodes) - 1), False
        st, c, nb, whole = stops_(), 0, 0, True
        for i, (a_, b_) in enumerate(zip(nodes, nodes[1:])):
            if i > 0 and a_ in st:              # past a storage node: another event's arcs
                whole = False
                break
            if not any(reach(nodes[0], q, (a_, b_), allow) for q in pins):
                c += WMAX.get((a_, b_), 0) - WMIN.get((a_, b_), WMAX.get((a_, b_), 0))
                nb += 1
            else:
                whole = False
        return c, nb, len(nodes) - 1, whole

    def net_ok(pre, x, nr, ns, pr_pin, ps_pin, chains):
        """the in-net credit at X (signoff_netsplit): only when X's two sink arcs are bridges for their own pins"""
        if x is None or nr is None or ns is None:
            return False
        allow = {n for ch in chains for _, n in ch}
        s0 = pre[0][1]
        return not reach(s0, pr_pin, (x, nr), allow) and not reach(s0, ps_pin, (x, ns), allow)

    # rule E: divergence() replays both walks' predecessor chains (path_to twice) and reads X's arrival (level_item)
    last = []

    def hook_e():
        o_pt, o_li = skew.path_to, skew.level_item

        def pt(pred_out, level, node):
            r = o_pt(pred_out, level, node)
            last.append(r)
            del last[:-2]
            return r

        def li(levels, k, pin):
            r = o_li(levels, k, pin)
            if len(last) == 2 and last[0] and last[1]:
                pr, ps = last
                n = 0
                for x, y in zip(pr, ps):
                    if x != y:
                        break
                    n += 1
                if n and tuple(pr[n - 1]) == (k, pin):
                    nr_ = pr[n][1] if len(pr) > n else None
                    ns_ = ps[n][1] if len(ps) > n else None
                    try:
                        bc = bridge_credit(pr[:n], (pr[-1][1], ps[-1][1]), (pr, ps))
                        nok = bc[3] and net_ok(pr[:n], pin, nr_, ns_, pr[-1][1], ps[-1][1], (pr, ps))
                    except Exception:       # noqa: BLE001 -- no test, no credit
                        bc, nok = (0, 0, n - 1, False), False
                    CR["E"][(pr[0][1], pr[-1][1], ps[-1][1])] = (credit(pr[:n]), n, tmin(pr[:n]), pin, nr_, ns_,
                                                                 bc[0], bc[1], bc[2], nok)
            return r
        skew.path_to, skew.level_item = pt, li
    install_twin.hook_e = hook_e
    if e_hooks:
        hook_e()

    # tighten.check(): both legs from one start s; replay the two walks with predecessors (same arcs, same rule)
    o_check = T.check

    def pwalk(edges, start, stops, longest, confine):
        prefixes = None if confine is None else ((confine,) if isinstance(confine, str) else confine)
        best, pred, frontier, passes = {start: 0}, {start: None}, [start], 0
        while frontier:
            passes += 1
            if passes > len(edges) + 1:
                raise RuntimeError("pwalk did not settle")
            nxt = []
            for pin in frontier:
                t = best[pin]
                for dst, d in edges.get(pin, ()):
                    if dst == start:    # back round a loop to the launch (a storage start): not this event's path;
                        continue        # recording it would make the predecessor chains miss the launch
                    if prefixes is not None:
                        i = T.pin_split(dst)[0]
                        if not any(i == p or i.startswith(p + ".") for p in prefixes):
                            continue
                    v = t + d
                    if dst not in best or (v > best[dst] if longest else v < best[dst]):
                        best[dst], pred[dst] = v, pin
                        if dst not in stops:
                            nxt.append(dst)
            frontier = nxt
        return best, pred

    def chain(pred, pin):
        out, seen = [], set()
        while pin is not None and pin not in seen:
            seen.add(pin)
            out.append((0, pin))
            pin = pred.get(pin)
        return out[::-1]

    def replay(timing, s, early_pin, p, confine, walks):
        """one (start, late pin) pair's two walks, replayed with predecessors -> (all-shared credit, shared nodes, X,
        X's next on the early leg, on the late leg, bridge_credit's tuple, in-net allowed); walks: per-start cache"""
        try:
            if s not in walks:
                walks[s] = (pwalk(twin(timing.early_edges, False), s, timing.stops, False, confine)[1],
                            pwalk(timing.edges, s, timing.stops, True, confine)[1])
            pe, pl = walks[s]
            a, b = chain(pe, early_pin), chain(pl, p)
            n = 0
            for x, y in zip(a, b):
                if x != y:
                    break
                n += 1
            c = credit(a[:n]) if n > 1 else 0
            x_, nr, ns = (a[n - 1][1] if n else None, a[n][1] if len(a) > n else None,
                          b[n][1] if len(b) > n else None)
            bc = bridge_credit(a[:n], (early_pin, p), (a, b)) if n >= 1 else (0, 0, 0, False)
            nok = bc[3] and net_ok(a[:n], x_, nr, ns, early_pin, p, (a, b))
            return c, n, x_, nr, ns, bc, nok
        except Exception:           # noqa: BLE001 -- a replay that fails gives no credit (pessimistic)
            return 0, -1, None, None, None, (0, 0, 0, False), False

    def check(timing, srcs, late_pins, early_pin, guard_of, confine=None):
        res = o_check(timing, srcs, late_pins, early_pin, guard_of, confine)
        if res is None:
            return res
        margin, g, t_e, t_l, p, s = res
        walks = {}
        c, n, x_, nr, ns, bc, nok = replay(timing, s, early_pin, p, confine, walks)
        cn = (net_credit or {}).get("%s|%s|%s" % (x_, nr, ns), 0)
        # formal A117 (Q-SOS1a): the row's (b) is the minimum over EVERY (start, late pin) pair check() ranges over of
        # (a) + credit, not the least-(a) pair's credit added after the fact. Every pair's (a) margin comes from the
        # tables check() itself read (cached); by A117's prune_exact only a pair with m < m* + bridge* + CAP can bind
        # (credits >= 0; pair_min caps the post-hoc pair's in-net credit at CAP, so the bound holds whatever it is), and
        # only those are replayed and kept with the record
        thr, cont, npairs = int(margin) + bc[0] + CAP, [], 0
        for s2 in srcs:
            e_tab, l_tab = timing.early(s2, confine), timing.late(s2, confine)
            if early_pin not in e_tab:
                continue
            for p2 in late_pins:
                if p2 not in l_tab:
                    continue
                npairs += 1
                m2 = e_tab[early_pin] - l_tab[p2] - guard_of(p2, l_tab[p2])
                if (s2, p2) == (s, p) or m2 >= thr:
                    continue
                c2, n2, x2, nr2, ns2, bc2, nok2 = replay(timing, s2, early_pin, p2, confine, walks)
                cont.append((s2, p2, int(m2), c2, n2, x2, nr2, ns2, bc2[0], bc2[1], bc2[2], nok2))
        rec = (s, early_pin, p, int(margin), c, n, x_, nr, ns, cn, bc[0], bc[1], bc[2], nok, tuple(cont), npairs)
        CR["check"].append(rec)
        if apply_check_crpr:
            cr = (pair_min(rec, net_credit or {})[0] - int(margin)) if BRIDGE else (c + cn)
            if cr:
                return (margin + cr,) + tuple(res[1:])
        return res
    T.check = check

    # rule C: the ack's shortest walk and the clock's longest walk from one start s; replay both with predecessors and
    # credit their shared prefix where it is a bridge of both cones (as check()); per row: [(s, d, credit, n bridges,
    # n arcs, X-relative delta or None, n shared, why, X, fall, ack pin, clock pin)], (b) = min over s of d + (delta if X
    # else credit)
    def dominates(s, x, pins, timing):
        """formal A114 F1 condition 1: every path from s to each pin passes x, in the ALL-arc graph (GMAX: every arc of
        the MAX SDF, with the walks' own timing.edges, of which early_edges / fall_edges are subsets) expanding no
        storage node but s (stops_() and timing.stops: the same census), as tighten.walk"""
        st = stops_() | set(timing.stops)
        for q in pins:
            seen, fr = {s, x}, [s]
            while fr:
                nx = []
                for u in fr:
                    if u != s and u in st:
                        continue
                    for v in list(GMAX.get(u, ())) + [d_ for d_, _ in timing.edges.get(u, ())]:
                        if v == q:
                            return False
                        if v not in seen:
                            seen.add(v)
                            nx.append(v)
                fr = nx
        return True

    def c_pair(base, s, tail, clk, d, timing):
        try:
            be, pe = pwalk(twin(timing.early_edges, False), s, timing.stops, False, None)
            bl, pl = pwalk(timing.edges, s, timing.stops, True, None)
            why = "%s%s" % ("" if tail in be else "tail unreached ", "" if clk in bl else "clk unreached")
            a, b = chain(pe, tail), chain(pl, clk)
            n = 0
            for x, y in zip(a, b):
                if x != y:
                    break
                n += 1
            bc = bridge_credit(a[:n], (tail, clk), (a, b)) if n > 1 else (0, 0, max(0, n - 1), False)
        except Exception as ex_:       # noqa: BLE001 -- a replay that fails gives no credit (pessimistic)
            a, b, n, bc, why = [], [], 0, (0, 0, -1, False), "replay failed: %s" % str(ex_)[:80]
        # formal A114 F1 (Lean dominator_cancels): if a node X lies on every path from s to both pins, both legs see X's
        # one transition and the row is X-relative: shortest_MIN(X -> tail) - longest_MAX(X -> clk), whatever brought
        # X's transition (everything before X cancels). Its three conditions, each checked here (fail closed: no X ->
        # the bridge credit): (1) X dominates both pins in the all-arc graph, no storage node expanded (dominates());
        # (2) one transition of X reaches both pins: no storage node on the prefix after s, at X, or inside either
        # leg from X (pwalk, as tighten.walk, expands none; checked on the replayed chains anyway); (3) per start,
        # mixed with the bridge credit of other starts (main() takes the minimum over starts). X is the LAST node of
        # the shared prefix that dominates (a later dominator cancels more); X = s gives d itself (no delta).
        # (The tuple's `fall` slot stays, always None: A114's best + fall estimate for rule Ch was withdrawn by formal
        # A115 Q3; Ch is now best + delta, tighten.hold_delta.)
        dom, xn, fall = None, None, None
        try:
            st = stops_() | set(timing.stops)
            if n > 1 and not any(m in st for _, m in a[1:n]):
                for i in range(n - 1, 0, -1):
                    x = a[i][1]
                    if not dominates(s, x, (tail, clk), timing):
                        continue
                    ex, pex = pwalk(twin(timing.early_edges, False), x, timing.stops, False, None)
                    lx, plx = pwalk(timing.edges, x, timing.stops, True, None)
                    if tail not in ex or clk not in lx:
                        break
                    legs = chain(pex, tail)[1:-1] + chain(plx, clk)[1:-1]
                    if chain(pex, tail)[0][1] != x or chain(plx, clk)[0][1] != x or any(m in st for _, m in legs):
                        break
                    dom, xn = int(ex[tail] - lx[clk]) - int(d), x
                    break
        except Exception as ex_:       # noqa: BLE001 -- fail closed: no X-relative value
            dom, xn, why = None, None, (why + " X-check failed: %s" % str(ex_)[:60]).strip()
        CR["C"].setdefault(base, []).append((s, int(d), int(bc[0]), bc[1], bc[2], dom, n, why, xn, fall, tail, clk))
    T.c_pair = c_pair


def child(spec):
    sys.path.insert(0, str(VERIFY))
    sys.path.insert(0, str(HERE))
    sys.argv = [sys.argv[0], spec["sdf"]] + [x for o in spec.get("osc", []) for x in ("--osc", o)]
    os.environ.pop("CA_FAST", None)
    import skew                                   # noqa: F401  (imports tighten with this argv, as worker does)
    import tighten as T
    import corner_audit as CA
    # a plain run (one SDF) is corner_audit's own base run, CA_FAST's memo included (its outputs are byte-identical to
    # the plain path: research/tools/auto/ca_fast_e2e.sh); a twin run is NOT memoized: ca_fast keys walks by the
    # graph's topology and would hand a MAX table to a MIN walk of the same topology
    CA.FAST = not spec.get("twin")
    if "t_co" in spec:                  # rule C's clock-to-out at this run's side of the corner (ram_tco)
        T.T_CO = spec["t_co"]
    if "ram_guard" in spec:             # rule B's residual guard (BD_RAM_GUARD_PS): 0 in the sign-off, as every guard
        T.RAM_GUARD = spec["ram_guard"]
    if spec.get("twin"):
        install_twin(T, skew, CA, spec["min_sdf"], spec["sdf"], spec.get("apply_check_crpr", False),
                     spec.get("net_credit"))
    wspec = {"a_frac": spec["a_frac"], "a_min": spec["a_min"], "glo": spec["glo"], "ghi": spec["ghi"],
             "drop_const": True, "rule_a_link": True, "osc": spec.get("osc", []), "cut": [], "drop": [],
             "prefix": spec["prefix"], "keep_logs": True}
    if spec.get("twin"):                # the sign-off's base run: corner_audit's gap triage (out["gaps"]) runs on it
        wspec["chains"] = True
    out = CA.worker(pathlib.Path(spec["sdf"]), wspec)
    r = {"cons": out["constraints"], "rc": [out.get("tighten_rc"), out.get("skew_rc"), out.get("arb_rc")],
         "arb_log": out.get("arb_log", ""),
         "crpr_E": [[k[0], k[1], k[2]] + list(v) for k, v in CR["E"].items()],
         "crpr_check": CR["check"], "crpr_C": CR["C"], "miss": CR["miss"], "twins": CR["twins"], "aj_dip": out.get("aj_dip", {}),
         "gaps": out.get("gaps") if spec.get("twin") else None,
         # without keep/gates.patch corner_audit has no SUPERSEDED / GATE_ONLY: the sets that patch defines
         "superseded": sorted(getattr(CA, "SUPERSEDED", {"D": 0, "a": 0, "j": 0})),
         "gate_rules": sorted(set(CA.SIZED_RULES) | set(getattr(CA, "GATE_ONLY", {"J", "Ch"})))}
    for k in ("tighten_log", "skew_log"):
        (pathlib.Path(spec["log"]) / (k + ".txt")).write_text(out.get(k, ""))
    (pathlib.Path(spec["log"]) / "arb_log.txt").write_text(out.get("arb_log", ""))
    return r


def run(spec):
    os.makedirs(spec["log"], exist_ok=True)
    cache = pathlib.Path(spec["log"]) / "result.json"
    if cache.exists():                  # the same spec, already run (a resumed or re-cut invocation)
        c = json.loads(cache.read_text())
        if c.get("spec") == spec and (c.get("code") == CODE or REUSE):
            return c["r"]
    r = subprocess.run([sys.executable, __file__, "--_run", json.dumps(spec)], stdout=subprocess.PIPE,
                       stderr=subprocess.PIPE, text=True, env={k: v for k, v in os.environ.items() if k != "CA_FAST"})
    if r.returncode != 0:
        sys.exit("signoff_audit: run %s failed:\n%s" % (spec["log"], r.stderr[-3000:]))
    out = json.loads(r.stdout.strip().splitlines()[-1])
    cache.write_text(json.dumps({"spec": spec, "code": CODE, "r": out}))
    return out


def _code_id():
    """the audits' code this result depends on (corner_audit, tighten, skew, arb_fork and this file), by content"""
    import hashlib
    h = hashlib.md5()
    for f in (HERE / "corner_audit.py", VERIFY / "tighten.py", VERIFY / "skew.py", VERIFY / "arb_fork.py",
              HERE / "station_row.py", pathlib.Path(__file__).resolve()):
        h.update(f.read_bytes())
    return h.hexdigest()[:16]


CODE = _code_id()
BRIDGE = True       # A113 Q-S2: (b) credits bridge arcs only (--no-bridge: the stage-B credit, for the comparison)
REUSE = False       # --reuse-runs: a cached run is taken whatever code made it (the caller vouches for the audits)
CAP = 500           # formal A117: a check() pair is replayed when its (a) margin is below the post-hoc pair's (a) + bridge
                    # credit + CAP; the post-hoc pair's in-net credit counts up to CAP (beyond it: capped and flagged)


def hashable(x):
    """a record read back from a run's JSON (lists) as the tuple it was written as"""
    return tuple(hashable(y) for y in x) if isinstance(x, (list, tuple)) else x


def check_triples(c):
    """the in-net split candidates (X, X's next on the early leg, on the late leg) of one check() record: its post-hoc
    pair's and every replayed pair's that may take the in-net credit"""
    out = []
    if c[6] and c[7] and c[8] and c[7] != c[8]:
        out.append((c[6], c[7], c[8]))
    for k in (c[14] if len(c) > 15 else ()):
        if k[11] and k[5] and k[6] and k[7] and k[6] != k[7]:
            out.append((k[5], k[6], k[7]))
    return out


def pair_min(c, ncr):
    """formal A117 Q-SOS1a (Lean formal/lean/Formal/Signoff/Starts.lean: sound_bound, prune_exact): (b) of one check()
    record = the minimum over its pairs of (a) + bridge credit + the in-net split past a bridge; the pairs are the
    post-hoc one (the least (a), check()'s answer) and every pair replayed beside it (m < m* + bridge* + CAP). The
    post-hoc pair's in-net credit is capped at CAP: every pair not replayed has m >= m* + bridge* + CAP, so the value
    is still a lower bound when that credit is larger (and exact when it is not). -> (vb, credit, how)"""
    def net(x, nr, ns, ok):
        return ncr.get("%s|%s|%s" % (x, nr, ns), 0) if ok else 0
    cn = net(c[6], c[7], c[8], c[13])
    v0 = int(c[3]) + int(c[10]) + min(cn, CAP)
    best = (v0, None)
    for k in c[14]:
        v = int(k[2]) + int(k[8]) + net(k[5], k[6], k[7], k[11])
        if v < best[0]:
            best = (v, k)
    how = "check(): min over %d pair(s), %d replayed; post-hoc pair %d of %d shared arc(s) bridges (%d of %d ps) + net " \
          "split %d ps%s" % (c[15], len(c[14]) + 1, c[11], c[12], c[10], c[4], cn,
                             " (> CAP %d: counted as %d, FLAG)" % (CAP, CAP) if cn > CAP else "")
    if best[1] is not None:
        k = best[1]
        how += "; binds: start %s pin %s, (a) %+d + bridge %d + net %d (post-hoc would read %+d)" % (
            k[0], k[1], k[2], k[8], net(k[5], k[6], k[7], k[11]), v0)
    return best[0], best[0] - int(c[3]), how


RE_ARB = re.compile(r"^  (?:ok      |VIOLATED) (\S+) client (\d+): A0 late (-?\d+) ps, grant early (-?\d+) ps, "
                    r"shared (-?\d+) ps")


def b_gate(tw, rows, prefix, logdir):
    """B's gating rows of one corner (LANDING items 3 and 4): corner_audit's negative_sized.tsv on the twin run with every
    row at its (b) (None, i.e. rule J unresolved at the corner's MIN and MAX: -1, "not measured") -- the sized kernel
    rows below 0, then corner_audit.verdict_rows (J / Ch below 0, U, G, Ix, X), as the sizer's base run writes it.
    tw: the twin run's result; rows: main's (key, rule, status, va, vb, ...); logdir: the twin run's dir (its audit
    logs, for an X row's text). -> [(rule, margin, key, why)]"""
    sys.path.insert(0, str(HERE))
    import corner_audit as CA
    cons = {r[0]: {"rule": r[1], "margin": -1 if r[4] is None else int(r[4])} for r in rows if r[0] in tw["cons"]}
    rd = lambda n: (pathlib.Path(logdir) / (n + ".txt")).read_text() if (pathlib.Path(logdir) / (n + ".txt")).exists() else ""
    base = {"tighten_rc": tw["rc"][0], "skew_rc": tw["rc"][1], "arb_rc": tw["rc"][2], "gaps": tw.get("gaps") or [],
            "tighten_log": rd("tighten_log"), "skew_log": rd("skew_log"), "arb_log": rd("arb_log"),
            "twin_miss": tw.get("miss", 0)}             # arcs the twin read with no MIN value: an X row (review2 #4)

    def kernel_con(k):
        return len(k.split()) > 1 and k.split()[1].startswith(prefix)
    out = [(c["rule"], c["margin"], k, "sized rule below 0") for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"])
           if c["rule"] in CA.SIZED_RULES and kernel_con(k) and c["margin"] < 0]
    gate, _ = CA.verdict_rows(base, cons, kernel_con, 0, prefix)
    out += [(r_, int(m_), k_, why) for r_, m_, k_, why in gate]
    if tw.get("gaps") is None:          # a twin run without the gap triage (older code's cached run): fail closed
        out.append(("G", -1, "G twin-run-without-gap-triage", "the twin run has no gap triage (older code's run)"))
    return out


def arb_rows(log):
    return {"J %s c%s" % (m.group(1), m.group(2)): (int(m.group(3)), int(m.group(4)), int(m.group(5)))
            for m in map(RE_ARB.match, log.splitlines()) if m}



def b_value(k, c0, tc_k, va, ecr, chk, crpr_C, ncr, arb_min, arb_max, prefix):
    """Variant (b) of one row from one twin run (the sign-off's CRPR, A113 Q-S2 sound form + A114 F1 + A115 Q3): -> (va,
    vb, credit, how). k the row key, c0 its constraint (any run's), tc_k the twin run's constraint (None: not in the twin
    run), va the twin run's margin (variant (a)), ecr {(launch, req, sel): the E record}, chk {margin: [check() record]},
    crpr_C the twin run's rule C records, ncr the in-net credits at this corner, arb_min / arb_max rule J's rows read from
    arb_fork at the corner's MIN / MAX SDF. signoff_audit's verdict (main) and the sign-off sizer (signoff_size.py) both
    call this, so the sizer's target and the verdict are one computation."""
    rule = c0["rule"]
    vb, cred, how = va, 0, "nocrpr"
    if rule == "J":
        if k in arb_min and k in arb_max:
            (lmn, emn, cmn), (lmx, emx, cmx) = arb_min[k], arb_max[k]
            va = emn - lmx
            cred = cmx - cmn
            vb, how = va + cred, "arb_fork estimate c"
        else:
            va = vb = None
    elif rule == "E" and va is not None:
        me = re.search(r"req (\S+) .* sel (\S+) .* launch (\S+) tc (-?\d+)", tc_k["text"])
        if me:
            hit = ecr.get((me.group(3), me.group(1), me.group(2)))
            if hit is None:
                how = "E: legs diverge at the launch's fanout (no shared arc)" if int(me.group(4)) == 0 \
                    else "E: divergence not captured (credit 0)"
            elif hit[2] != int(me.group(4)):
                how = "E: tc %s != captured prefix %d (e-join / floor case; credit 0)" % (me.group(4), hit[2])
            elif BRIDGE and hit[6] is not None:      # A113 Q-S2: bridge arcs only, net split only past a bridge
                cn = ncr.get("%s|%s|%s" % (hit[3], hit[4], hit[5]), 0) if hit[9] else 0
                cred = hit[6] + cn
                how = "E: %d of %d shared arc(s) bridges (%d of %d ps) + net split %d ps%s" % (
                    hit[7], hit[8], hit[6], hit[0], cn, "" if hit[9] else " (not a bridge: 0)")
                vb = va + cred
            else:
                cn = ncr.get("%s|%s|%s" % (hit[3], hit[4], hit[5]), 0)
                cred, how = hit[0] + cn, "E: %d shared node(s) + net split %d ps, exact" % (hit[1], cn)
                vb = va + cred
    elif k.split(" ", 1)[0] in ("A", "B") and va is not None:
        lab = k.split(" ", 1)[1].split(" #")[0]
        # one capture recorded twice (tighten measures some cells twice; a forked sizer run reuses the base run's
        # records) is one capture: identical records count once
        m_ = list(dict.fromkeys(hashable(c) for c in chk.get(va, []) if c[1].startswith(lab + ".")
                                or c[2].startswith(lab + ".") or c[1].startswith(lab + "/") or c[2].startswith(lab + "/")))
        if len(m_) == 1 and BRIDGE and len(m_[0]) > 15:     # formal A117: the minimum over the row's pairs
            vb, cred, how = pair_min(m_[0], ncr)
        elif len(m_) == 1 and BRIDGE:       # a record without the pair census (a run of older code): no credit
            how = "check(): record without the pair census (older code's run; A117): credit 0"
        elif len(m_) == 1:              # --no-bridge (stage-B comparison only, not sound): the post-hoc pair's credit
            c = m_[0]
            cn = ncr.get("%s|%s|%s" % (c[6], c[7], c[8]), 0)
            cred = c[4] + cn
            vb, how = va + cred, "check(): %d shared node(s) + net split %d ps, exact" % (c[5], cn)
        else:
            how = "check(): %d capture(s) match the row (credit 0)" % len(m_)
    if rule in ("C", "Ch") and va is not None:
        # A113 Q-S1: the clock leg now comes from the longest walk; before, both legs came from one shortest
        # table, which cancelled the shared path (and read the clock at MIN under the twin). (b), per start:
        # the X-relative value where a node X dominates both pins (formal A114 F1, c_pair's three conditions),
        # else the shared prefix's bridge credit (A113 Q-S2); the row's best start re-taken. Ch = C's best +
        # delta (formal A115 Q3: the ack -> payload path, at MIN, the same in (a) and (b)), so Ch takes C's credit
        # once; a Ch row whose text does not say best + delta gets none
        cs = list(dict.fromkeys(tuple(x) for x in crpr_C.get(k.split(" ", 1)[1].split(" #")[0]) or ())) or None
        hx = 1
        if rule == "Ch":
            hx = 1 if "(best + delta " in tc_k.get("text", "") else None
        if BRIDGE and cs and hx is not None:
            d0 = min(x[1] for x in cs)
            per = [(x[1] + (x[5] if len(x) > 8 and x[5] is not None else x[2]), x) for x in cs]
            vbest, sb = min(per, key=lambda y: (y[0], y[1][0]))
            cred = (vbest - d0) * hx
            vb = va + cred
            nx_ = sum(1 for _, x in per if len(x) > 8 and x[5] is not None)
            how = ("C: clock longest, ack shortest (A113); best start of %d: %s; X-relative on %d of %d "
                   "start(s), bridge credit on the rest%s" % (
                       len(cs), ("X-relative from %s (%+d ps)" % (str(sb[8]).replace(prefix, ""), sb[5]))
                       if len(sb) > 8 and sb[5] is not None else
                       ("%d of %d shared arc(s) bridges (%d ps)" % (sb[3], sb[4], sb[2])),
                       nx_, len(cs), "; Ch = best + delta" if rule == "Ch" else ""))
        elif rule == "Ch" and hx is None:     # a Ch row whose bound this code cannot read: no credit
            cred, vb = 0, va
            how = "Ch: the row's text does not say best + delta; (b) = (a), no credit"
        else:
            cred, vb = 0, va
            how = "C: clock from the longest walk, ack from the shortest (A113); shared path not credited"
    if rule == "S" and va is not None:      # rule S (station_row.py) reads rule C's best: C's credit, same line
        import station_row
        sc = station_row.station_credit(crpr_C, tc_k.get("parts") or [], BRIDGE)
        cred, vb, how = (sc[1], sc[0], sc[2]) if sc else (0, va, "S: no rule C record for its line (credit 0)")
    return va, vb, cred, how


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "--_run":
        r = child(json.loads(sys.argv[2]))
        sys.stdout.write("\n" + json.dumps(r) + "\n")
        return 0
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    ap.add_argument("--corners", default="slow,fast")
    ap.add_argument("--xray", type=pathlib.Path, help="the four-value prjxray SDF (default ROUTE_DIR/pnr/soak_xray.sdf)")
    ap.add_argument("--prefix", default="bridge_i.udut.")
    ap.add_argument("--osc", action="append", default=[])
    ap.add_argument("--today", action="append", default=[],
                    help="DIR:BAND -- a corner_audit --out DIR (its soak.sdf, today's rule) whose rows are re-read "
                         "with today's guards for the comparison column (repeatable)")
    ap.add_argument("--today-guards", default="0.90,1.10,0.03,50", help="glo,ghi,a_frac,a_min of today's rule")
    ap.add_argument("--jobs", type=int, default=1, help="audit runs at a time (each one process)")
    ap.add_argument("--ram-guard", type=int, default=0,
                    help="rule B's residual guard in the corner runs (BD_RAM_GUARD_PS; default 0, as every guard)")
    ap.add_argument("--reuse-runs", action="store_true",
                    help="take a cached run (DIR/<corner>/<run>/result.json, same spec) even if this file changed")
    ap.add_argument("--prjxray", default=os.path.join(os.environ.get("TC", os.path.expanduser(
        "~/dev2/lib/fpgatoolchain")), "openxc7-src", "prjxray"), help="prjxray's python package dir (net split)")
    ap.add_argument("--no-bridge", action="store_true", help="(b) as in stage B: every shared arc of the two critical "
                    "walks credited (A113 Q-S2: not sound; for the comparison only)")
    a = ap.parse_args()
    global REUSE, BRIDGE
    REUSE = a.reuse_runs
    BRIDGE = not a.no_bridge
    rd = a.route_dir.resolve()
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    xsdf = a.xray or pnr / "soak_xray.sdf"
    a.out.mkdir(parents=True, exist_ok=True)
    rj = pnr / "soak_routed.json"
    base = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": a.prefix, "osc": a.osc}
    summary = []
    today = {}
    glo, ghi, af, am = (float(x) for x in a.today_guards.split(","))
    jobs = {}
    for td in a.today:
        d, band = td.rsplit(":", 1)
        jobs[("today", band)] = {**base, "a_frac": af, "a_min": int(am), "glo": glo, "ghi": ghi,
                                 "sdf": str(pathlib.Path(d) / "soak.sdf"), "log": str(a.out / ("today_" + band))}
    for corner in a.corners.split(","):
        lo, hi = CORNERS[corner]
        cdir = a.out / corner
        sdfs = {}
        for name, io_c, ic_c in (("min", lo, lo), ("max", hi, hi), ("cmin_wmax", lo, hi), ("cmax_wmin", hi, lo)):
            dd = cdir / name
            dd.mkdir(parents=True, exist_ok=True)
            write_corner(xsdf, dd / "soak.sdf", io_c, ic_c)
            ln = dd / "soak_routed.json"
            if ln.is_symlink() or ln.exists():
                ln.unlink()
            ln.symlink_to(rj)
            sdfs[name] = dd / "soak.sdf"
        for name in ("min", "max", "cmin_wmax", "cmax_wmin"):
            jobs[(corner, name)] = {**base, "sdf": str(sdfs[name]), "log": str(cdir / name)}
        jobs[(corner, "twin")] = {**base, "sdf": str(sdfs["max"]), "min_sdf": str(sdfs["min"]), "twin": True,
                                  "log": str(cdir / "twin")}
        for name in ("min", "max", "cmin_wmax", "cmax_wmin", "twin"):
            t = ram_tco(jobs[(corner, name)]["sdf"])      # a route with RAMs: T_CO at the side, rule B unguarded
            if t is not None:
                jobs[(corner, name)].update(t_co=t, ram_guard=a.ram_guard)
    import concurrent.futures as cf
    order = sorted(jobs, key=lambda k: (k[1] != "twin", k))       # the twin runs (no memo) are the longest
    with cf.ThreadPoolExecutor(max_workers=max(1, a.jobs)) as ex:
        done = dict(zip(order, ex.map(run, [jobs[k] for k in order])))
    for (k0, band), r in done.items():
        if k0 == "today":
            today[band] = {k: v["margin"] for k, v in r["cons"].items()}
    # CRPR inside a net: every pair of legs that leave one output pin on two different sinks (research/tools/
    # signoff_netsplit.py, xray_delay's RC tree); E rows and check() rows of every corner's twin run
    allc = set()
    for corner in a.corners.split(","):
        tw = done[(corner, "twin")]
        for e in tw["crpr_E"]:              # [launch, req pin, sel pin, credit, n, t_min, X, X's next on req, on sel]
            if e[6] and e[7] and e[8] and e[7] != e[8]:
                allc.add((e[6], e[7], e[8]))
        for c in tw["crpr_check"]:          # [s, early pin, late pin, margin, credit, n, X, next early, next late, net,
            allc.update(check_triples(c))   #  bridge credit, bridges, arcs, net ok, replayed pairs, pairs] (A117)
    net = {}
    (a.out / "netsplit_cands.json").write_text(json.dumps(sorted(allc)))
    if allc:
        r = subprocess.run([sys.executable, str(HERE / "signoff_netsplit.py"), str(rj),
                            str(a.out / "netsplit_cands.json"), str(a.out / "netsplit.json")],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                           env={**os.environ, "PYTHONPATH": a.prjxray})
        if r.returncode != 0:
            sys.exit("signoff_audit: signoff_netsplit failed:\n" + r.stderr[-2000:])
        net = json.loads((a.out / "netsplit.json").read_text())
        summary.append(r.stdout.strip().splitlines()[-1])
    for corner in a.corners.split(","):
        lo, hi = CORNERS[corner]
        cdir = a.out / corner
        sdfs = {n: cdir / n / "soak.sdf" for n in ("min", "max")}
        res = {n: done[(corner, n)] for n in ("min", "max", "cmin_wmax", "cmax_wmin")}
        tw = done[(corner, "twin")]
        ncr = {k: v[corner] for k, v in net.items() if v.get(corner)}
        # check() rows (tighten's A / B): the capture whose margin is the row's and whose early or late pin is under the
        # row's instance; credit = its shared arcs + the net split at its divergence; none or several match: no credit
        chk = collections.defaultdict(list)
        for c in tw["crpr_check"]:
            chk[c[3]].append(c)
        sup, gate_rules = set(tw["superseded"]), set(tw["gate_rules"])
        ecr = {tuple(e[:3]): tuple(e[3:]) + ((None,) * (13 - len(e))) for e in tw["crpr_E"]}
        arb_min, arb_max = arb_rows(res["min"]["arb_log"]), arb_rows(res["max"]["arb_log"])
        keys = sorted(set(tw["cons"]) | set().union(*(set(r["cons"]) for r in res.values())))
        rows = []
        for k in keys:
            c0 = tw["cons"].get(k) or next(r["cons"][k] for r in res.values() if k in r["cons"])
            rule = c0["rule"]
            va = tw["cons"][k]["margin"] if k in tw["cons"] else None
            va, vb, cred, how = b_value(k, c0, tw["cons"].get(k), va, ecr, chk, tw.get("crpr_C", {}), ncr,
                                        arb_min, arb_max, a.prefix)
            vert = {n: (r["cons"][k]["margin"] if k in r["cons"] else None) for n, r in res.items()}
            vv = [v for v in vert.values() if v is not None]
            vc = min(vv) if vv else None
            wv = min((n for n in vert if vert[n] is not None), key=lambda n: vert[n]) if vv else ""
            status = "superseded" if rule in sup else "gate" if rule in gate_rules else "other"
            rows.append((k, rule, status, va, vb, cred, how, vc, wv, vert, {b: today[b].get(k) for b in today},
                         (tw["cons"].get(k) or c0).get("knob")))
        with open(a.out / ("%s.tsv" % corner), "w") as f:
            f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\tcrpr_credit\tcrpr_how\tc_onevalue\tc_worst_vertex\t"
                    "v_min\tv_max\tv_cmin_wmax\tv_cmax_wmin\t%sknob\ttext\n" % "".join("today_" + b + "\t" for b in today))
            for k, rule, status, va, vb, cred, how, vc, wv, vert, td, knob in rows:
                f.write("\t".join(str(x) for x in (k, rule, status, va, vb, cred, how, vc, wv, vert["min"],
                                                   vert["max"], vert["cmin_wmax"], vert["cmax_wmin"],
                                                   *[td[b] for b in today], knob,
                                                   (tw["cons"].get(k) or {}).get("text", "")[:200])) + "\n")
        g = [r for r in rows if r[2] == "gate"]
        bg = b_gate(tw, rows, a.prefix, cdir / "twin")
        with open(a.out / ("%s_gate.tsv" % corner), "w") as f:
            f.write("rule\tmargin\tkey\twhy\n")
            f.writelines("%s\t%d\t%s\t%s\n" % r for r in bg)

        def neg(i):
            xs = [r[i] for r in g if r[i] is not None]
            return sum(1 for x in xs if x < 0), min(xs, default=None), len(xs)
        line = ("%s: %d gating rows; below 0: (a) %d (worst %s) (b) %d (worst %s) (c) %d (worst %s)%s; CRPR credit > 0 "
                "on %d row(s) (max %d ps); twin arcs not in the MIN map: %d; audit exits min %s max %s twin %s"
                % (corner, len(g), neg(3)[0], neg(3)[1], neg(4)[0], neg(4)[1], neg(7)[0], neg(7)[1],
                   "".join("; today %s: %d below 0" % (b, sum(1 for r in g if (r[10].get(b) is not None
                                                                              and r[10][b] < 0))) for b in today),
                   sum(1 for r in rows if r[5] > 0), max((r[5] for r in rows), default=0), tw["miss"],
                   res["min"]["rc"], res["max"]["rc"], tw["rc"]))
        line += "; B gate rows %d (%s)" % (len(bg), ", ".join("%s %d" % kv for kv in sorted(collections.Counter(
            r[0] for r in bg).items())) or "-")
        summary.append(line)
        by = collections.Counter((r[1], r[3] is not None and r[3] < 0, r[7] is not None and r[7] < 0) for r in g)
        summary.append("  by rule (rule, a<0, c<0): " + ", ".join("%s %s %s: %d" % (k[0], int(k[1]), int(k[2]), v)
                                                                   for k, v in sorted(by.items())))
    (a.out / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    return 0


if __name__ == "__main__":
    sys.exit(main())
