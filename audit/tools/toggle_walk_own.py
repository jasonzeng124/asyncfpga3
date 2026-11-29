#!/usr/bin/env python3
"""toggle_walk_own.py (audit, board item 50): own walk of every ring of toggle_ro_top through the route's prjxray SDF.

    python3 -I toggle_walk_own.py XRAY.sdf PREDICTED.tsv [--x 0.23]

No research code imported. The ring path is built EXPLICITLY from the design's structure (toggle_ro_top.v at research
73ed626e17), not by a cycle search:
  L rings: inv/O6 -> lring.lk[0..N-1].u -> inv (z pin)
  T / B rings: inv/O6 -> tring.lk[0..4].u -> for each stage i: st[i].ux (the pin driven by the previous stage = the
  XOR's DIRECT input) -> st[i].ram.uram CLKARDCLK -> DOADO0 | st[i].flop.uff CK -> Q -> st[i].uy (the pin driven by
  q) -> next stage / inv (z pin).
Period = 2 x loop. Per arc the (FAST_MIN:SLOW_MIN:SLOW_MAX) triple; rise and fall triples are compared (reported if
they differ; the walk uses the max of the two, per field). Terms: LO = 2 sum FAST_MIN; B = 2 sum span of RAMB18E1
IOPATH arcs; F = 2 sum span of the toggle flop's IOPATH; R = 2 sum span of every other arc. R is further split into
R_bram (INTERCONNECT arcs with a RAMB18 pin at either end) and R_clb (the rest), to show how much of a B ring's
x-term runs on BRAM-interface wires (if those sit at another x than the L rings' wires, the fit puts the difference
into the RAM's y).
Also, per stage: the clock pulse width (XOR's delayed input arrival - direct input arrival, + XOR arcs) against the
pass time (the next edge one loop later) at FAST_MIN / SLOW_MAX and at band x (all arcs at lo + x span) -- the
toggle needs pass > pulse; and the hold-latch race at enable: en -> uenn -> up (latch closes) against en -> inv ->
... -> q -> up (the first edge reaches the latch's data pin), worst case edge path at FAST_MIN, en_n path at SLOW_MAX.
"""
import collections
import csv
import re
import sys

sdf, predp = sys.argv[1], sys.argv[2]
X = 0.23
PRE1 = int(sys.argv[sys.argv.index("--pre1") + 1]) if "--pre1" in sys.argv else 5
if "--x" in sys.argv:
    X = float(sys.argv[sys.argv.index("--x") + 1])
un = lambda s: s.replace("\\", "")
TR = r"\((-?\d+):(-?\d+):(-?\d+)\)"
KINDS = ["L8", "B1", "T1", "B2", "T4", "L16", "B4", "T8"]  # KIND[(g+b)%8] from toggle_ro_top.v's kcls / klen


def split_pin(ref):
    k = len(ref) - 1
    while k >= 0 and not (ref[k] == "/" and (k == 0 or ref[k - 1] != "\\")):
        k -= 1
    return un(ref[:k]), ref[k + 1:]


IO = collections.defaultdict(dict)        # inst -> {(src pin, dst pin): tri}
IC = collections.defaultdict(dict)        # (src inst, src pin) -> {(dst inst, dst pin): tri}
CT = {}
nrf = 0
ct = inst = None
for ln in open(sdf):
    s = ln.strip()
    if s.startswith("(CELLTYPE"):
        ct = s.split('"')[1]
    elif s.startswith("(INSTANCE"):
        inst = un(s[len("(INSTANCE"):].rstrip(")").strip())
        CT[inst] = ct
    elif s.startswith("(IOPATH"):
        m = re.match(r"\(IOPATH\s+(\S+)\s+(\S+)\s+" + TR + r"\s*(?:" + TR + r")?", s)
        if m:
            t1 = tuple(int(x) for x in m.group(3, 4, 5))
            t2 = tuple(int(x) for x in m.group(6, 7, 8)) if m.group(6) else t1
            if t1 != t2:
                nrf += 1
            IO[inst][(m.group(1), m.group(2))] = tuple(max(a, b) for a, b in zip(t1, t2))
    elif s.startswith("(INTERCONNECT"):
        p = s.split()
        a, b = split_pin(p[1]), split_pin(p[2])
        m = re.findall(TR, s)
        t1 = tuple(int(x) for x in m[0]); t2 = tuple(int(x) for x in m[1]) if len(m) > 1 else t1
        if t1 != t2:
            nrf += 1
        IC[a][b] = tuple(max(x, y) for x, y in zip(t1, t2))


def net(src_inst, src_pin, dst_inst):
    """the one INTERCONNECT arc from src_inst/src_pin to a pin of dst_inst -> (dst pin, tri)"""
    hits = [(p, t) for (i, p), t in IC[(src_inst, src_pin)].items() if i == dst_inst]
    if len(hits) != 1:
        raise SystemExit("net %s/%s -> %s: %d arcs" % (src_inst, src_pin, dst_inst, len(hits)))
    return hits[0]


def cell(inst, pin_in, pin_out):
    t = IO[inst].get((pin_in, pin_out))
    if t is None:
        raise SystemExit("no IOPATH %s %s -> %s" % (inst, pin_in, pin_out))
    return t


def walk(g, b):
    k = KINDS[(g + b) % 8]
    cls, n = k[0], int(k[1:])
    P = "grp[%d].ro[%d]." % (g, b)
    inv = P + "inv"
    arcs = []                         # (tri, class) class in IC_bram / IC / LUT / RAM / FF
    stage_info = []
    pre = (PRE1 if n == 1 else 5)   # lead-in LUT1s ahead of the toggle chain (research e48c931a3b: 17 on one-stage rings)
    chain = [P + "lring.lk[%d].u" % i for i in range(n)] if cls == "L" else [P + "tring.lk[%d].u" % i for i in range(pre)]
    cur = (inv, "O6")
    for u in chain:
        pin, t = net(cur[0], cur[1], u); arcs.append((t, "IC"))
        arcs.append((cell(u, pin, "O6"), "LUT")); cur = (u, "O6")
    if cls != "L":
        for i in range(n):
            S = P + "tring.st[%d]." % i
            ux = S + "ux"
            t_in_start = len(arcs)
            pin_d, t = net(cur[0], cur[1], ux); arcs.append((t, "IC"))
            # the delayed input: pd chain from cur
            dpath = []
            c2 = cur
            for j in range(8):
                u = S + "pd[%d].u" % j
                pin, t2 = net(c2[0], c2[1], u); dpath.append(t2); dpath.append(cell(u, pin, "O6")); c2 = (u, "O6")
            pin_dl, t2 = net(c2[0], c2[1], ux); dpath.append(t2)
            xd = cell(ux, pin_d, "O6"); xl = cell(ux, pin_dl, "O6")
            arcs.append((xd, "LUT"))
            if cls == "B":
                ram = S + "ram.uram"
                pin, t = net(ux, "O6", ram); assert pin == "CLKARDCLK", pin; arcs.append((t, "IC_bram"))
                arcs.append((cell(ram, "CLKARDCLK", "DOADO0"), "RAM")); q = (ram, "DOADO0")
            else:
                ff = S + "flop.uff"
                pin, t = net(ux, "O6", ff); assert pin == "CK", pin; arcs.append((t, "IC"))
                arcs.append((cell(ff, "CK", "Q"), "FF")); q = (ff, "Q")
            uy = S + "uy"
            pin, t = net(q[0], q[1], uy); arcs.append((t, "IC_bram" if cls == "B" else "IC"))
            arcs.append((cell(uy, pin, "O6"), "LUT"))
            # latch data pin arrival of q (first edge) and the en_n path, filled in below
            upin, tq_up = net(q[0], q[1], S + "up")
            stage_info.append({"S": S, "dpath": dpath, "d_direct": arcs[t_in_start][0], "xd": xd, "xl": xl,
                               "arcs_to_q": len(arcs) - 2, "tq_up": tq_up})
            cur = (uy, "O6")
    pin, t = net(cur[0], cur[1], inv); arcs.append((t, "IC"))
    arcs.append((cell(inv, pin, "O6"), "LUT"))
    return k, arcs, stage_info


def at(t, x):
    return t[0] + x * (t[2] - t[0])


pred = {r["ring"]: r for r in csv.DictReader(open(predp), delimiter="\t")}
worst = collections.Counter()
nbad = 0
rows = []
pw_margin = {"fast": 1e9, "slow": 1e9, "x": 1e9, "mixed": 1e9}
pw_vals = []
latch_margin = 1e9
start_margin = {"fast": 1e9, "slow": 1e9, "x": 1e9}
start_hops = 0
# en -> uenn -> en_n
for g in range(8):
    en_n = "grp[%d].uenn" % g
    for b in range(8):
        k, arcs, st = walk(g, b)
        lo = 2 * sum(t[0] for t, c in arcs)
        span = lambda cs: 2 * sum(t[2] - t[0] for t, c in arcs if c in cs)
        Bv, Fv = span(("RAM",)), span(("FF",))
        Rb, Rc = span(("IC_bram",)), span(("IC", "LUT"))
        R = Rb + Rc
        loop = {"fast": sum(t[0] for t, c in arcs), "slow": sum(t[2] for t, c in arcs), "x": sum(at(t, X) for t, c in arcs)}
        for s in st:
            # pulse width at the XOR output: delayed arrival - direct arrival, through the XOR arcs
            for cn, f in (("fast", lambda t: t[0]), ("slow", lambda t: t[2]), ("x", lambda t: at(t, X))):
                pw = sum(f(t) for t in s["dpath"]) + f(s["xl"]) - f(s["d_direct"]) - f(s["xd"])
                pw_margin[cn] = min(pw_margin[cn], loop[cn] - pw)
                if cn == "x":
                    pw_vals.append(pw)
            pw_s = sum(t[2] for t in s["dpath"]) + s["xl"][2] - s["d_direct"][2] - s["xd"][2]
            pw_margin["mixed"] = min(pw_margin["mixed"], loop["fast"] - pw_s)
        if st:
            # enable race: en (the group's compare LUT, uenn's driver) reaches the ring's NAND (directly, or through a
            # delay chain grp[g].edl[*].u in research's third build) and, through uenn, each stage's hold latch select.
            inv = "grp[%d].ro[%d].inv" % (g, b)
            en_list = [a for a, dd in IC.items() for d in dd if d[0] == en_n]
            assert len(en_list) == 1, en_list
            en = en_list[0]
            src = [(a, d) for a, dd in IC.items() for d in dd if d[0] == inv]
            cur = [a for a, d in src if not a[0].startswith("grp[%d].ro[%d]." % (g, b))]
            assert len(cur) == 1, cur
            cur = cur[0]
            pin_inv, t_last = net(cur[0], cur[1], inv)
            path = [t_last]                 # arcs from en to inv's en pin
            hops = 0
            while cur != en:
                into = [(a, d) for a, dd in IC.items() for d in dd if d[0] == cur[0]]
                assert len(into) == 1, (cur, into)
                a_src, d_pin = into[0]
                path.append(cell(cur[0], d_pin[1], "O6")); path.append(IC[a_src][d_pin])
                cur = a_src; hops += 1
                assert hops < 20, "no way back to en"
            pin_uenn, t_en_uenn = net(en[0], en[1], en_n)
            t_uenn = cell(en_n, pin_uenn, "O6")
            inv_arc = cell(inv, pin_inv, "O6")
            for s in st:
                upin, t_enn_up = net(en_n, "O6", s["S"] + "up")
                for cn, f in (("fast", lambda t: t[0]), ("slow", lambda t: t[2]), ("x", lambda t: at(t, X))):
                    close = f(t_en_uenn) + f(t_uenn) + f(t_enn_up)
                    edge = sum(f(t) for t in path) + f(inv_arc) + sum(f(t) for t, c in arcs[:s["arcs_to_q"]]) + f(s["tq_up"])
                    start_margin[cn] = min(start_margin[cn], edge - close)
                close_slow = t_en_uenn[2] + t_uenn[2] + t_enn_up[2]
                edge_fast = sum(t[0] for t in path) + inv_arc[0] + sum(t[0] for t, c in arcs[:s["arcs_to_q"]]) + s["tq_up"][0]
                latch_margin = min(latch_margin, edge_fast - close_slow)
                start_hops = hops
        r = pred["g%d.b%d" % (g, b)]
        own = {"lo": lo, "R": R, "C": Bv, "F": Fv}
        th = {"lo": float(r["lo_ps"]), "R": float(r["R_ps"]), "C": float(r["C_ps"]), "F": float(r["F_ps"])}
        d = {q: own[q] - th[q] for q in own}
        for q in d:
            worst[q] = max(worst[q], abs(d[q]))
        bad = any(abs(v) > 2 for v in d.values())
        nbad += bad
        rows.append((g, b, k, lo, R, Rb, Bv, Fv, len(arcs), th, bad))
print("ring\tkind\tLO\tR\tR_bram\tB\tF\tarcs\t| pred LO R B F")
for g, b, k, lo, R, Rb, Bv, Fv, na, th, bad in rows:
    print("g%d.b%d\t%s\t%d\t%d\t%d\t%d\t%d\t%d\t| %d %d %d %d%s" % (g, b, k, lo, R, Rb, Bv, Fv, na, th["lo"], th["R"], th["C"],
                                                                    th["F"], "  DIFF" if bad else ""))
print("rings %d; differing from predicted.tsv by > 2 ps in any term: %d; worst |diff| ps: %s" % (len(rows), nbad, dict(worst)))
print("arcs whose rise and fall triples differ (whole SDF): %d" % nrf)
by = collections.defaultdict(list)
for g, b, k, lo, R, Rb, Bv, Fv, na, th, bad in rows:
    by[k].append((Rb, R, Bv, Fv))
for k in KINDS:
    v = by[k]
    print("%s: R_bram / R median %.3f; R_bram / B median %.3f; B per stage %s; F per stage %s" % (
        k, sorted(x[0] / x[1] for x in v)[len(v) // 2],
        sorted((x[0] / x[2]) if x[2] else 0 for x in v)[len(v) // 2],
        sorted(set(x[2] // int(k[1:]) for x in v)), sorted(set(x[3] // int(k[1:]) for x in v))))
print("pulse vs pass (min over stages of loop - pulse width), ps: FAST_MIN %d, SLOW_MAX %d, x=%.2f %d, mixed (loop FAST_MIN,"
      " pulse SLOW_MAX) %d" % (pw_margin["fast"], pw_margin["slow"], X, pw_margin["x"], pw_margin["mixed"]))
print("clock pulse width at x=%.2f (all arcs lo + x span): min %d median %d max %d ps" % (
    X, min(pw_vals), sorted(pw_vals)[len(pw_vals) // 2], max(pw_vals)))
print("enable race (first edge at the latch's data pin at FAST_MIN minus latch close via en_n at SLOW_MAX), min ps: %d"
      % latch_margin)
print("start race, same corner (first edge at the latch's data pin minus latch close), min ps: FAST_MIN %d, x=%.2f %d, "
      "SLOW_MAX %d (en -> NAND through %d delay LUTs)" % (start_margin["fast"], X, start_margin["x"], start_margin["slow"], start_hops))
