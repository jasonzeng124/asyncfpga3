#!/usr/bin/env python3
"""in_sta.py ENV HWJSON -- auditor c4: own static timing of the kernel's INPUT port (the bench -> kernel arguments), on the
GLS's baked netlist (reuses port_sta.py's parser only).  Launch: the bench's operand registers (bench_op* / op*, and the
bench_busy select of op*_to_core) at their clock arrival + TCKQ on edge e0; the request register req_core on edge e0 + 2T
at the earliest (gen_bench.py: S_PREP loads bench_op* on the edge where prep_ctr == 0 and, with run_gap 0, moves to S_ISSUE
on that edge; S_ISSUE sets bench_set_req on e1; req_core is set on e2).  Arrival at every kernel input pin (cell under
bridge_i.udut.) the launch reaches through bench combinational cells; no kernel cell is crossed.
  margin(T) = 2T + min R(kernel pin) - max D(kernel pin)   (data at the kernel's boundary before its request, run_gap 0)
"""
import sys, re, io, contextlib, runpy, heapq, collections
env, hj = sys.argv[1:3]
sys.argv = ["port_sta.py", env, hj]
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path("/tmp/bot/t274/c4/scripts/port_sta.py", run_name="in_sta")
cells, icb, sinks, driver, rtl_of, name2net, net_names = (g[k] for k in ("cells", "icb", "sinks", "driver", "rtl_of",
                                                                           "name2net", "net_names"))
arcs, is_storage, ck_arrival, cbel = g["arcs"], g["is_storage"], g["ck_arrival"], g["cbel"]
kern = {c for c in cells if any(r.startswith("bridge_i.udut.") for r in rtl_of(c))}


def ffs(rx):
    out = []
    for n, nms in net_names.items():
        if n in driver and any(re.match(rx, x) for x in nms):
            c, p = driver[n]
            if cells[c][0] == "SLICE_FFX" and p == "Q":
                out.append((c, n, [x for x in nms if "/" not in x][0]))
    return out


def walk(starts, early):
    """starts [(net, t)]; bench comb cells only; -> {kernel (cell, pin): t}"""
    best = {}
    pq = [(t if early else -t, n) for n, t in starts]
    heapq.heapify(pq)
    seen = {}
    # longest path via Bellman-style relaxation bounded by depth (bench comb from a register to the kernel is shallow)
    tt = dict((n, t) for n, t in starts)
    frontier = dict(tt)
    for depth in range(12):
        nxt = {}
        for n, t in frontier.items():
            for c, p, w, d in sinks.get(n, ()):
                ta = t + d
                if c in kern:
                    k = (c, p)
                    if k not in best or (ta < best[k] if early else ta > best[k]):
                        best[k] = ta
                    continue
                if is_storage(c):
                    continue
                for n2, d2 in arcs(c, p):
                    t2 = ta + d2
                    if n2 not in tt or (t2 < tt[n2] if early else t2 > tt[n2]):
                        tt[n2] = t2; nxt[n2] = t2
        frontier = nxt
        if not frontier:
            break
    return best


dat = ffs(r"^bridge_i\.(bench_op\d+|op\d+)\[\d+\]$") + ffs(r"^bridge_i\.bench_busy$")
req = ffs(r"^bridge_i\.req_core$")
if not req:     # yosys names the Q net after an alias (e.g. the kernel's end port when `end` passes start through): find the
    # flop by its D net, $0\req_core[0:0] (the register's next-state net)
    dn = [n for n, nms in net_names.items() if any(re.search(r"\\req_core\[0:0\]$", x) for x in nms)]
    for c, (t, pm, ins, outs) in cells.items():
        if t == "SLICE_FFX" and ins.get("D") in icb and icb[ins["D"]][0] in dn:
            req.append((c, outs["Q"], "req_core (by its D net; Q named %s)" % [x for x in net_names.get(outs["Q"], []) if "/" not in x]))
D = walk([(n, ck_arrival(c) + int(cells[c][1].get("TCKQ", 0))) for c, n, nm in dat], False)
R = walk([(n, ck_arrival(c) + int(cells[c][1].get("TCKQ", 0))) for c, n, nm in req], True)
print("IN data registers %d (e.g. %s), request registers %s" % (len(dat), dat[0][2] if dat else "-", [x[2] for x in req]))
if D and R:
    dk = max(D, key=D.get); rk = min(R, key=R.get)
    print("  D_in_max %d at %s/%s (%s)" % (D[dk], dk[0], dk[1], (rtl_of(dk[0]) or ["?"])[0][-60:]))
    print("  R_in_min %d at %s/%s (%s)" % (R[rk], rk[0], rk[1], (rtl_of(rk[0]) or ["?"])[0][-60:]))
    print("  kernel pins reached: data %d, request %d" % (len(D), len(R)))
    for T in (10000, 12000):
        print("  margin_in_T%d %d" % (T, 2 * T + R[rk] - D[dk]))
else:
    print("  no path: data %d request %d" % (len(D), len(R)))

# per link (added 19:25Z): the bundling pair that matters is a link's latch data vs THAT link's request, not the earliest
# request anywhere; a link whose data comes from the bench but whose request is made inside the kernel has more margin.
def link_of(c):
    for r in rtl_of(c):
        m = re.match(r"^(bridge_i\.udut\.[^.]+(?:\.many\.stage\[\d+\]\.u)?)\.(lat|ctl)\.", r)
        if m:
            return m.group(1), m.group(2)
    return (rtl_of(c) or ["?"])[0], "-"
byl = collections.defaultdict(lambda: {"D": None, "Dpin": None, "R": None})
for (c, p), t in D.items():
    L, kind = link_of(c)
    e = byl[L]
    if e["D"] is None or t > e["D"]:
        e["D"], e["Dpin"] = t, "%s/%s" % (c, p)
for (c, p), t in R.items():
    L, kind = link_of(c)
    e = byl[L]
    if e["R"] is None or t < e["R"]:
        e["R"] = t
print("  per link (data max / its own request min / margin T=10ns):")
for L, e in sorted(byl.items(), key=lambda kv: -(kv[1]["D"] or 0))[:12]:
    m = (20000 + e["R"] - e["D"]) if (e["R"] is not None and e["D"] is not None) else None
    print("    %-70s D %s (%s) R %s margin %s" % (L.replace("bridge_i.udut.", "")[-70:], e["D"], e["Dpin"], e["R"], m))
