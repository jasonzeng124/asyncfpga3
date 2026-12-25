#!/usr/bin/env python3
"""test_v341d_rule.py [TREE] [--neg MODE] -- the rule part of v34.1d (helper v341d, 2026-12-24) on constructed graphs.
TREE (the code under test) defaults to the checkout this file sits in (research/data/signoff/v341d/tests/ when committed).
Every expected value is a sum of the arcs written below (wires 100 ps, LUT arcs 50 ps, taps 20 ps unless said), not a value
read from a run.

 1. elem_arc on a NON-forced LUT hop (formal A124 condition 2, iverilog's tie rule): the tail T falls into c/A1 (wire
    100), c's O5 half has A1 -> O5 80 ps and A2 -> O5 40 ps (A2 live, fed from elsewhere), c is + on A1; c/O5 -> S/A1
    (wire 100), S + on A1 (arc 50); the walk T FALL -> S FALL: 100 + min(80, 40) + 100 + 50 = 290 (polf's walk, which
    charges the entered arc: 100 + 80 + 100 + 50 = 330).
 2. rule F' passes a filled line: a Muller link n's ack-hold line n.uack (FASTRISE: g[0] LUT1 fed from n's node S0 by a
    100 ps wire, g[1..3] ORs: chain wire 100, tap 20, every arc 50), whose tail feeds the consumer k (+, wire 100, arc 50)
    and k feeds n's node's c_next pin A2 (-, wire 100, arc 50).  t_exit_R = 20 + 50 = 70 (g[3]'s tap); t_back(tail RISE ->
    S0 FALL) = 100 + 50 + 100 + 50 = 300, t_reuse 370.  t_fill: g0 rises at 100 + 50 = 150; g1's ripple input is high at
    150 + 100 = 250 while its tap sees S0 20 ps after it moves: 250 - 20 = 230; g2 / g3 rise on their taps at 70, their
    ripple inputs at 70 + 100 = 170: 150.  t_fill = 230, margin 370 - 230 - 0 = +140.
 3. rule F' FAILS a line still filling (the planted violation): case 2 with g[1]'s chain wire 1000: g1's ripple input
    high at 150 + 1000 = 1150, 1150 - 20 = 1130 = t_fill, margin 370 - 1130 = -760: a gating row.
 3b. elem_arc decides a verdict (the planted violation only the tie rule sees): case 2 with g[1]'s chain wire 220 and a
    second input k/A2 (fed from elsewhere, arc 10 ps): t_fill = 150 + 220 - 20 = 350; polf's walk charges k's entered
    arc, t_reuse 70 + 300 = 370, margin +20; elem_arc charges min(50, 10): t_reuse 70 + 260 = 330, margin -20.
 4. rule F' excuses only an exhaustive, polarity-blind no-path: case 2 without the k -> n arc: NO_PATH_BACK.
 5. ... and gates a polarity-only no-path: case 2 with n's node + on A2 (a rise of the tail can only raise S0; the blind
    graph still reaches S0): NA "no path from the tail back to its input", a gap.
 6. a walk that passes its expansion limit is a gap for F' (WalkLimit, never "no path"): case 2 with limit 1.
 7. corner_audit: parse_logs turns F' rows into "F' <base>" rows (rule "F'", gating only: in GATE_ONLY, not in
    SIZED_RULES, so below slack they gate and size no line); gap_triage reads the F' section: "-- not audited" -> F'-unmeasured GATE, the exhaustive no-path -> COVERED.
 8. the tie order: find_chains' bases and skew.stop_order in name order, and skew.walk's predecessor on a tie the same,
    under PYTHONHASHSEED 0..7 (subprocesses), in the compiled walk and the Python loop.
 9. part (3): tighten.unescape keeps an escaped backslash ('\\$flatten\\\\b\\.u' -> '$flatten\\b.u').
NEGs (each must exit 1, failing its cases): nohopmin (polf's walk: elem_arc on forced elements only) 1, 3b;
nofprime (audit_fastrise returns no rows) 2-6, 3b, 7a; excuseall (every None excused: reaches() finds nothing) 5; unsorted (HEAD's
find_chains and stop_order = the set's order) 8; oldunesc (HEAD's unescape) 9."""
import json, os, pathlib, subprocess, sys, types
from collections import defaultdict

args = [a for a in sys.argv[1:] if not a.startswith("--")]
neg = sys.argv[sys.argv.index("--neg") + 1] if "--neg" in sys.argv else None
if neg:
    args = [a for a in args if a != neg]
TREE = pathlib.Path(args[0]).resolve() if args else next(d for d in pathlib.Path(__file__).resolve().parents
                                                          if (d / "cells/verify/tighten.py").exists())
sys.path.insert(0, str(TREE / "research" / "tools"))
sys.path.insert(0, str(TREE / "cells" / "verify"))
sys.argv = [sys.argv[0], "/nonexistent.sdf"]
import tighten as T                                                     # noqa: E402
import skew                                                             # noqa: E402
import corner_audit as CA                                               # noqa: E402

T.req_guard = lambda p, t: 0
ok = True


def check(name, got, want):
    global ok
    good = got == want
    ok &= good
    print("%-66s %s (got %s, want %s)" % (name, "ok" if good else "FAIL", got, want))


def back_of(e):
    b = defaultdict(set)
    for s, lst in e.items():
        for d, _ in lst:
            b[d].add(s)
    return b


# ---------------------------------------------------------------------------------------------- NEG modes
def polf_walk(edges, back, start, start_rise, target, target_rise, unate, limit=400000, sides=None):
    """polf_rule_f_polarity.patch's walk (elem_arc on chain-forced delay elements only)"""
    import heapq
    fall_only, rise_only = sides or (T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges))
    forced = {}
    for _, d in fall_only:
        forced[T.pin_split(d)[0]] = True
    for _, d in rise_only:
        forced[T.pin_split(d)[0]] = False
    emin = {}

    def elem_arc(inst, out):
        if out not in emin:
            emin[out] = min(T.arc_later(p, out, w) for p in back.get(out, ()) if T.pin_split(p)[0] == inst
                            for x, w in edges.get(p, ()) if x == out)
        return emin[out]
    best, heap, n = {(start, start_rise): 0}, [(0, start, start_rise)], 0
    while heap:
        t, pin, r = heapq.heappop(heap)
        if pin == target and r == target_rise:
            return t
        if t > best.get((pin, r), t):
            continue
        n += 1
        if n > limit:
            raise T.WalkLimit("limit")
        inst = T.pin_split(pin)[0]
        skip = fall_only if r else rise_only
        cell_in = not T.is_output(pin)
        for dst, d in edges.get(pin, ()):
            if (pin, dst) in skip:
                continue
            through = cell_in and T.is_output(dst) and T.pin_split(dst)[0] == inst
            u = unate.get((pin, dst)) if through else 1
            outs = (r,) if u == 1 else (not r,) if u == -1 else (r, not r)
            w = T.arc_later(pin, dst, d)
            for r2 in outs:
                v = t + (elem_arc(inst, dst) if through and forced.get(inst) is r2 else w)
                if (dst, r2) not in best or v < best[(dst, r2)]:
                    best[(dst, r2)] = v
                    heapq.heappush(heap, (v, dst, r2))
    return None


if neg == "nohopmin":
    T.shortest_to_pol = polf_walk
elif neg == "nofprime":
    T.audit_fastrise = lambda *a, **k: []
elif neg == "excuseall":
    T.reaches = lambda edges, start, stops: set()
elif neg == "oldunesc":
    T.unescape = lambda s: s.replace("\\", "")
elif neg not in (None, "unsorted"):
    sys.exit("unknown NEG " + neg)

# ---------------------------------------------------------------------------------------------- 1. elem_arc
e1 = defaultdict(list)
e1["t.x/O6"] += [("c/A1", 100)]
e1["c/A1"] += [("c/O5", 80)]
e1["z/O6"] += [("c/A2", 100)]
e1["c/A2"] += [("c/O5", 40)]
e1["c/O5"] += [("s/A1", 100)]
e1["s/A1"] += [("s/O6", 50)]
u1 = {("c/A1", "c/O5"): 1, ("c/A2", "c/O5"): 1, ("s/A1", "s/O6"): 1}
check("1: a LUT hop is charged its output's smallest live input arc",
      T.shortest_to_pol(e1, back_of(e1), "t.x/O6", False, "s/O6", False, u1), 290)

# ---------------------------------------------------------------------------------------------- 2-6. rule F'
S0 = "n.ctl.u.u/O6"


def fr_graph(w1=100, ret=True, a2_sign=-1, k_a2=None):
    e = defaultdict(list)
    e["up.x/O6"] += [("n.ctl.u.u/A1", 100)]
    e["n.ctl.u.u/A1"] += [(S0, 50)]
    e["n.ctl.u.u/A2"] += [(S0, 50)]
    prev = S0
    for i in range(4):
        g = f"n.uack.chain.g[{i}].u"
        e[prev] += [(g + "/A1", w1 if i == 1 else 100)]
        e[g + "/A1"] += [(g + "/O6", 50)]
        if i > 0:
            e[S0] += [(g + "/A2", 20)]
            e[g + "/A2"] += [(g + "/O6", 50)]
        prev = g + "/O6"
    e[prev] += [("k.u/A1", 100)]
    e["k.u/A1"] += [("k.u/O6", 50)]
    if k_a2 is not None:
        e["z.u/O6"] += [("k.u/A2", 100)]
        e["k.u/A2"] += [("k.u/O6", k_a2)]
    if ret:
        e["k.u/O6"] += [("n.ctl.u.u/A2", 100)]
    u = {("k.u/A1", "k.u/O6"): 1, ("k.u/A2", "k.u/O6"): 1, ("n.ctl.u.u/A1", S0): 1, ("n.ctl.u.u/A2", S0): a2_sign}
    for i in range(4):
        g = f"n.uack.chain.g[{i}].u"
        u[(g + "/A1", g + "/O6")] = 1
        if i:
            u[(g + "/A2", g + "/O6")] = 1
    return e, u


def fprime(e, u):
    b = back_of(e)
    return T.audit_fastrise(e, b, T.find_chains(e), T.Timing(e, {S0}), u)


def row(rows):
    r = [x for x in rows if x[0] == "n.uack"]
    return (r[0][2], r[0][3], r[0][5]) if r else None


e2, u2 = fr_graph()
assert len(T.fastrise_side_arcs(e2)) == 3 and not T.fastfall_side_arcs(e2)
check("2: F' row of a filled line (t_fill, t_reuse, margin)", row(fprime(e2, u2)), (230, 370, 140))
e3, u3 = fr_graph(w1=1000)
check("3: F' row of a line still filling (planted violation)", row(fprime(e3, u3)), (1130, 370, -760))
e3b, u3b = fr_graph(w1=220, k_a2=10)
check("3b: elem_arc decides a verdict (margin -20, polf's walk +20)", row(fprime(e3b, u3b)), (350, 330, -20))
e4, u4 = fr_graph(ret=False)
check("4: exhaustive no-path: excused (NO_PATH_BACK)", row(fprime(e4, u4)), (T.NO_PATH_BACK, None, None))
e5, u5 = fr_graph(a2_sign=1)
check("5: polarity-only no-path: a gap", row(fprime(e5, u5)), ("no path from the tail back to its input", None, None))
real = T.shortest_to_pol
T.shortest_to_pol = lambda *a, **k: real(*a, **dict(k, limit=1))
r6 = row(fprime(e2, u2))
T.shortest_to_pol = real
check("6: past the walk limit: a gap that names the limit", (r6[0].startswith("the walk back from the tail passed its "
                                                                              "limit"), r6[2]) if r6 else None, (True, None))

# ---------------------------------------------------------------------------------------------- 7. corner_audit
fr_rows = fprime(e3, u3) + [("x.uack", 2, T.NO_PATH_BACK, None, None, None)]
cons = CA.parse_logs({"tighten_log": "", "skew_log": "", "arb_log": ""}, [], T, fr_rows)
k7 = cons.get("F' n.uack")
check("7a: parse_logs: an F' row, rule F', gating only (GATE_ONLY, not SIZED_RULES)",
      (k7["rule"], k7["margin"], k7["rule"] in CA.GATE_ONLY, k7["rule"] in CA.SIZED_RULES) if k7 else None,
      ("F'", -760, True, False))
log = ("F'. a fast-rise line is filled before its input can fall again\n" + "-" * 78 + "\n"
       "  x.uack                                   %s: no rule F walk crosses this line\n" % T.NO_PATH_BACK +
       "  y.uack                                   chain not traceable in the SDF -- not audited\n")
stub = types.SimpleNamespace(routed_graph=lambda p: ({}, {}, set()), latch_enables=lambda e, c: [], pin_split=T.pin_split)
g7 = CA.gap_triage(stub, "/nonexistent.sdf", {"constraints": cons, "tighten_log": log, "skew_log": "", "arb_log": ""}, "")
check("7b: gap_triage: F' no-path COVERED, F' not audited GATE",
      sorted((g["kind"], g["label"], g["disp"]) for g in g7),
      [("F'-nopath", "x.uack", "COVERED"), ("F'-unmeasured", "y.uack", "GATE")])

# ---------------------------------------------------------------------------------------------- 8. the tie order
PROBE = r'''
import sys, json
sys.path.insert(0, sys.argv[1] + "/research/tools"); sys.path.insert(0, sys.argv[1] + "/cells/verify")
sys.argv = [sys.argv[0], "/nonexistent.sdf"]
import tighten as T, skew
from collections import defaultdict
if __NEG__:
    def fc(edges):
        links = defaultdict(dict)
        pins = set(edges)
        for lst in edges.values():
            pins.update(d for d, _ in lst)
        for pin in pins:
            inst, _ = T.pin_split(pin)
            m = T.RE_LINK.match(inst)
            if m:
                links[m.group("base")][int(m.group("i"))] = inst
        return {b: [d[i] for i in sorted(d)] for b, d in links.items()}
    T.find_chains = fc
    skew.stop_order = lambda s: tuple(s)
names = ["u%02d_%s" % (i, w) for i, w in enumerate("kq zb mm aa rt pe xc lo dd fy hu jw ns ov gq bt".split())]
e = defaultdict(list)
for nm in names:
    e[nm + ".d.chain.g[0].u/O6"].append((nm + ".d.chain.g[1].u/A1", 10))
order = list(T.find_chains(e))
# the walk: launch L -> stop o_k (each a C node with a feedback arc) -> x_k -> D, every path the same length
E = defaultdict(list); stops = set()
for nm in names:
    o = nm + ".c/O6"; stops.add(o)
    E["L/O6"].append((nm + ".c/A1", 10)); E[nm + ".c/A1"].append((o, 10))
    E[o].append((nm + ".c/A2", 1)); E[nm + ".c/A2"].append((o, 10))
    E[o].append((nm + ".x/A1", 10)); E[nm + ".x/A1"].append(("D/A1", 10))
stops.add("L/O6")
binc, srcs, feed = skew._incoming(E, stops)
res = {}
for mode in ("c", "py"):
    if mode == "py":
        skew._WALKC = None
    out, pred = skew.walk(E, stops, binc, feed, "L/O6", False)
    lv = next(k for k in range(len(out)) if "D/A1" in out[k])
    res[mode] = [lv, list(pred[lv]["D/A1"]), skew.stop_order(stops)[:3]]
print(json.dumps({"chains": order, "walk": res}))
'''.replace("__NEG__", "True" if neg == "unsorted" else "False")
outs = set()
for hs in range(8):
    r = subprocess.run([sys.executable, "-c", PROBE, str(TREE)], capture_output=True, text=True,
                       env=dict(os.environ, PYTHONHASHSEED=str(hs)))
    outs.add(r.stdout.strip() or ("ERR " + r.stderr.strip().splitlines()[-1] if r.stderr.strip() else "ERR"))
o8 = json.loads(sorted(outs)[0]) if len(outs) == 1 and not sorted(outs)[0].startswith("ERR") else None
check("8a: find_chains, stop_order, walk pred: one answer under 8 hash seeds", len(outs), 1)
first = "u00_kq"
check("8b: ... and it is name order (chains sorted; D/A1's pred via the first stop by name)",
      (o8["chains"] == sorted(o8["chains"]), o8["walk"]["c"][1][1].split(".")[0], o8["walk"]["py"][1][1].split(".")[0])
      if o8 else None, (True, first, first))

# ---------------------------------------------------------------------------------------------- 9. part (3)
check("9: unescape keeps an escaped backslash", T.unescape(r"\$flatten\\bridge_i\.u\[3\]"), r"$flatten\bridge_i.u[3]")

print("RESULT %s%s" % ("PASS" if ok else "FAIL", " (NEG %s)" % neg if neg else ""))
sys.exit(0 if ok else 1)
