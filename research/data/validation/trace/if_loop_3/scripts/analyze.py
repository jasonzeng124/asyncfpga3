#!/usr/bin/env python3
"""analyze.py ROUTED_JSON NAMES TRACE [--marker NAME] [--walk-from NAME:EDGE:K] -- per-trip times and the dynamic
critical cycle of one traced GLS run (gen_trace_mon.py's trace / names).

Structure: each logged wire's SOURCES are the logged wires feeding its driver cell in nextpnr's routed JSON, reached
through delay-chain elements (names with chain.s[ / .tp[), which are collapsed into the arc (so a matched-delay line is
one arc: head -> tail).  Hold loops (*.h), the cell's own output and rst are not sources.
Walk (trace.py's method, on the logged edges): from an event (wire, t), the enabling event is the LATEST transition
of any source strictly before t; repeat.  The walk stops when it reaches a (wire, edge) it has visited before: the
events between the two visits are one lap of the cycle the run was limited by, and their time span is that lap's
length.  Heuristic: the latest-changing input enables a C-element / AND rise and an OR fall; an input that changed
later without causing the output would mislead it, so every step is printed with its delay for checking.
"""
import collections, json, re, sys, bisect

rj, namesf, tracef = sys.argv[1:4]
args = sys.argv[4:]
opt = dict(a.split("=", 1) for a in args if "=" in a)
MARK = opt.get("--marker", "n12_req")

m = list(json.load(open(rj))["modules"].values())[0]
nets, cells = m["netnames"], m["cells"]
bitname = collections.defaultdict(list)
for n, d in nets.items():
    for b in d["bits"]:
        if isinstance(b, int):
            bitname[b].append(n)
drv, ins = {}, {}
for cn, c in cells.items():
    for p, d in c.get("port_directions", {}).items():
        for b in c["connections"].get(p, []):
            if not isinstance(b, int):
                continue
            if d == "output":
                drv[b] = cn
    ins[cn] = [(p, b) for p, d in c.get("port_directions", {}).items() if d == "input"
               for b in c["connections"].get(p, []) if isinstance(b, int)]

wire_of_bit, short = {}, {}
for line in open(namesf):
    if line.startswith("#"):
        continue
    w, b, pin, ns = line.rstrip("\n").split("\t")
    wire_of_bit[int(b)] = w
    short[w] = ns.split()[0] if ns else w
    # prefer a channel name for display
    for n in ns.split():
        if re.search(r"_(req|ack)$", n):
            short[w] = n
            break
name2wire = {}
for line in open(namesf):
    if line.startswith("#"):
        continue
    w, b, pin, ns = line.rstrip("\n").split("\t")
    for n in ns.split():
        name2wire[n] = w

CHAIN = re.compile(r"chain\.s\[|\.tp\[|\.dly\b")


def is_chain(b):
    return any(CHAIN.search(n) for n in bitname.get(b, []))


def holdish(b):
    return any(n.endswith(".h") or "rst" in n.split(".")[-1] for n in bitname.get(b, []))


src_memo = {}


def sources(b, depth=0):
    """logged bits feeding bit b's driver, through chain elements; value: {src_bit: via_chain}"""
    if b in src_memo:
        return src_memo[b]
    out = {}
    cn = drv.get(b)
    if cn is None:
        src_memo[b] = out
        return out
    own = {bb for p, d in cells[cn].get("port_directions", {}).items() if d == "output"
           for bb in cells[cn]["connections"].get(p, [])}
    stack = [(bi, False) for p, bi in ins[cn]]
    seen = set()
    while stack:
        bi, via = stack.pop()
        if bi in seen or bi in own or bi == b:
            continue
        seen.add(bi)
        if bi in wire_of_bit and not holdish(bi):
            out[bi] = out.get(bi, False) or via
        elif is_chain(bi) and drv.get(bi):
            for p, bj in ins[drv[bi]]:
                stack.append((bj, True))
    src_memo[b] = out
    return out


ev = collections.defaultdict(list)   # wire -> [(t, v)]
for line in open(tracef):
    p = line.split()
    if len(p) != 3:
        continue
    ev[p[1]].append((int(p[0]), p[2]))
times = {w: [t for t, v in e] for w, e in ev.items()}
bit_of_wire = {w: b for b, w in wire_of_bit.items()}


def last_before(w, t):
    ts = times.get(w)
    if not ts:
        return None
    i = bisect.bisect_left(ts, t) - 1
    return (ts[i], ev[w][i][1]) if i >= 0 else None


def enabler(w, t):
    b = bit_of_wire[w]
    best = None
    for sb, via in sources(b).items():
        sw = wire_of_bit[sb]
        lb = last_before(sw, t)
        if lb and (best is None or lb[0] > best[1]):
            best = (sw, lb[0], lb[1], via)
    return best


def val_at(w, t):
    for tt, v in ev[w]:
        if tt == t:
            return v
    return "?"


def walk(w, t, maxsteps=400, out=print):
    seen = {}
    path = [(w, t, val_at(w, t), False)]
    seen[(w, val_at(w, t))] = 0
    while len(path) < maxsteps:
        e = enabler(path[-1][0], path[-1][1])
        if e is None:
            out("  walk stops: no source event before %d for %s" % (path[-1][1], short[path[-1][0]]))
            return path, None
        sw, st, sv, via = e
        path.append((sw, st, sv, via))
        k = (sw, sv)
        if k in seen:
            return path, seen[k]
        seen[k] = len(path) - 1
    return path, None


def rises(name):
    w = name2wire.get(name)
    if w is None:
        sys.exit("no logged wire named %s" % name)
    return [t for t, v in ev[w] if v == "1"], w


def edges(name, val):
    w = name2wire.get(name)
    return [t for t, v in ev[w] if v == val] if w else []


def nxt(lst, t):
    i = bisect.bisect_left(lst, t)
    return lst[i] if i < len(lst) else None


def prv(lst, t):
    i = bisect.bisect_right(lst, t) - 1
    return lst[i] if i >= 0 else None


def bus_changes(bus):
    """times at which any logged bit of BUS (e.g. n34_data) changed"""
    rx = re.compile(r"(^|\s)" + re.escape(bus) + r"\[\d+\]")
    ws = [w for line in open(namesf) if not line.startswith("#")
          for w, b, pin, ns in [line.rstrip("\n").split("\t")] if rx.search(ns)]
    return sorted(t for w in ws for t, v in ev.get(w, [])), len(ws)


def mux3_report(runs):
    """per trip: mux3's line (rise / fall), which mux3 input arrived last, the divider's timing, data settle times"""
    E = {n: (edges(n, "1"), edges(n, "0")) for n in
         ["umux3.either", "n34_req", "n34_ack", "umux3.j0", "umux3.j1", "n_falseResult_15_req", "n30_req", "n38__0_req",
          "udivsi0.joined", "n29_req", "n43_req", "ucond_br13_req", "n12_req"]}
    bc = {b: bus_changes(b) for b in ["n29_data", "n30_data", "n34_data"]}
    print("\nmux3 per trip (ps; t = either+ of the trip; data = last change of any logged bit before the request rose)")
    print("logged data bits: " + ", ".join("%s %d" % (b, bc[b][1]) for b in bc))
    print("%4s %4s %3s %8s %8s %8s %8s | %9s %9s %9s %9s | %8s %8s %8s %8s | %8s %8s" % (
        "run", "trip", "in", "rise", "fall", "hi", "cycle", "x_req+", "y_req+", "ctl_req+", "fork10+",
        "div_j+", "div_z+", "n30+", "z-data", "q@n29", "q@n34"))
    for ri, r in enumerate(runs):
        er, ef = E["umux3.either"]
        ts = [t for t in er if r[0] - 50_000 <= t <= r[-1] + 1_000_000]
        for k, t in enumerate(ts):
            zr = nxt(E["n34_req"][0], t)
            ef_ = nxt(ef, t)
            zf = nxt(E["n34_req"][1], ef_) if ef_ else None
            j1 = prv(E["umux3.j1"][0], t)
            j0 = prv(E["umux3.j0"][0], t)
            inp = "y" if (j1 or -1) > (j0 or -1) else "x"
            nt = ts[k + 1] if k + 1 < len(ts) else None
            pv = ts[k - 1] if k else r[0] - 10**9
            xr = prv(E["n_falseResult_15_req"][0], t)
            yr = prv(E["n30_req"][0], t)
            cr = prv(E["n38__0_req"][0], t)
            fk = nxt(E["n43_req"][0], pv + 1)
            dj = prv(E["udivsi0.joined"][0], t)
            dz = prv(E["n29_req"][0], t)
            rel = lambda x: ("%9d" % (x - t)) if x is not None and x > pv else "%9s" % "-"
            # data settle: last change of n29_data before n29_req+ (divide trips), of n34_data before n34_req+
            q29 = prv(bc["n29_data"][0], dz) if inp == "y" and dz else None
            q34 = prv(bc["n34_data"][0], zr) if zr else None
            print("%4d %4d %3s %8d %8s %8s %8s | %s %s %s %s | %s %s %s %8s | %8s %8s" % (
                ri, k, inp, zr - t, (zf - ef_) if zf else "-", (ef_ - zr) if ef_ else "-", (nt - t) if nt else "-",
                rel(xr), rel(yr), rel(cr), rel(fk), rel(dj), rel(dz), rel(yr),
                (zr - q34) if q34 is not None and q34 > pv else "-",
                ("%d" % (dz - q29)) if q29 is not None and q29 > pv else "-",
                ("%d" % (zr - q34)) if q34 is not None and q34 > pv else "-"))


def main():
    mk, mw = rises(MARK)
    print("marker %s (%s): %d rises" % (MARK, mw, len(mk)))
    # group trips into runs: a gap > 3 us starts a new run
    runs, cur = [], []
    for t in mk:
        if cur and t - cur[-1] > 3_000_000:
            runs.append(cur)
            cur = []
        cur.append(t)
    if cur:
        runs.append(cur)
    for i, r in enumerate(runs):
        d = [b - a for a, b in zip(r, r[1:])]
        print("run %d: %d trips from t=%d; trip periods (ps): %s" % (i, len(r), r[0], " ".join(map(str, d))))
    if "--table" in opt:
        # --table=RUN:name1,name2,... : per trip of run RUN, each net's first rise and the fall after it, in ps after
        # the trip's marker rise
        ri, nl = opt["--table"].split(":", 1)
        r = runs[int(ri)]
        nms = nl.split(",")
        print("\nrun %s, ps after the trip's %s rise: rise/fall of each net (first rise at or after the marker)" % (ri, MARK))
        print("trip " + " ".join("%22s" % n[-22:] for n in nms))
        for k, t0 in enumerate(r):
            t1 = r[k + 1] if k + 1 < len(r) else t0 + 2_000_000
            row = []
            for n in nms:
                w = name2wire.get(n)
                if w is None:
                    row.append("%22s" % "(none)")
                    continue
                rr = [t for t, v in ev[w] if v == "1" and t0 <= t < t1]
                ff = [t for t, v in ev[w] if v == "0" and rr and t > rr[0]]
                row.append("%22s" % ("%d/%s" % (rr[0] - t0, (ff[0] - t0) if ff else "-") if rr else "-"))
            print("%4d " % k + " ".join(row))
    if "--mux3" in opt:
        mux3_report(runs)
    if "--walk" in opt:
        # --walk=RUN:TRIP:NAME  walk back from NAME's first rise after the TRIP-th marker rise of run RUN
        ri, ti, nm = opt["--walk"].split(":")
        t0 = runs[int(ri)][int(ti)]
        rr, ww = rises(nm)
        ts = [t for t in rr if t >= t0][0]
        print("\nwalk from %s rise at %d (run %s trip %s, marker at %d)" % (nm, ts, ri, ti, t0))
        path, j = walk(ww, ts)
        for k, (w, t, v, via) in enumerate(path):
            dt = path[k - 1][1] - t if k else 0
            print("  %4d %12d %-40s %s %s%s" % (k, t, short[w], "+" if v == "1" else "-",
                                             ("-> %-34s in %7d ps" % (short[path[k - 1][0]], dt)) if k else "",
                                             "  (through a delay line)" if k and via else ""))
        if j is not None:
            lap = path[j:]
            span = lap[0][1] - lap[-1][1]
            print("\n  CYCLE: steps %d..%d, %d events, span %d ps" % (j, len(path) - 1, len(lap) - 1, span))
            print("  in time order (event, then the delay to the next event of the lap):")
            seq = list(reversed(lap))
            for a, b in zip(seq, seq[1:]):
                print("    %12d %-40s %s  -> %7d ps%s" % (a[1], short[a[0]], "+" if a[2] == "1" else "-", b[1] - a[1],
                                                       "  (delay line)" if a[3] else ""))
        else:
            print("  no cycle closed within the walk")


main()
