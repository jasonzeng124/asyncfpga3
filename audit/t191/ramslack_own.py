#!/usr/bin/env python3
"""T191: setup slack at every RAMB18 pin class from rammon.py's RAMMON lines (own monitor) in a GLS run log.
usage: ramslack_own.py RUN.log NETLIST_BAKED.v [TOP]
For every clean rising edge of a RAM's clock (at the RAM pin): margin(class) = t_edge - last change of any pin of the
class before the edge (ADDR: ADDRARDADDR0..13; WE: WEA0..3; DI: DIADI/DIPADIP, counted only when WE != 0 at the edge, as
prims.v checks it), slack = margin - TSU_class (TSU baked into netlist_baked.v from research's xray SDF).  Each edge is
attributed to the launch (RAMMON_LAUNCH) that is high at the edge and rose last; R = edge - launch rise, D = last change
of the class - launch rise (payload settling after the claim; '<0' = the class did not change after the claim)."""
import re, sys
log, nl = sys.argv[1:3]; TOP = int(sys.argv[3]) if len(sys.argv) > 3 else 5
# PORTMAP (argv[4]): which launches belong to which memory port, e.g. "umem_controller2=0,2;umem_controller3=1,3"
# (an edge is attributed only to its own port's claims; without it, to any launch)
PM = {}
if len(sys.argv) > 4:
    for kv in sys.argv[4].split(";"):
        k, v = kv.split("="); PM[k] = [int(x) for x in v.split(",")]
hdr, edges, xclk = {}, {}, {}
for ln0 in open(log, errors="replace"):
    # the host's BENCHMEM $write sequence can put a RAMMON $display mid-line: parse from wherever it starts
    i = ln0.find("RAMMON")
    if i < 0:
        continue
    ln = ln0[i:]
    if ln.startswith("RAMMONHDR"):
        d = dict(re.findall(r"(\w+)=(\S+)", ln)); k = int(d["ram"])
        hdr[k] = (d["bel"], d["cell"], d["inst"], d["pins"].split(","), [x for x in d["launches"].split(",") if x])
    elif ln.startswith("RAMMON ram=") and "XCLK" in ln:
        k = int(re.search(r"ram=(\d+)", ln).group(1)); xclk[k] = xclk.get(k, 0) + 1
    elif ln.startswith("RAMMON ram="):
        m = re.match(r"RAMMON ram=(\d+) t=(\d+) we=(\S+) en=(\S+) addr=(\S+) last: ([\d ]+)\| launch: (.*)$", ln.strip())
        if not m:
            continue
        k = int(m.group(1))
        ls = [int(x) for x in m.group(6).split()]
        la = [(int(a), b) for a, b in re.findall(r"(\d+)/(\S+)", m.group(7))]
        edges.setdefault(k, []).append((int(m.group(2)), m.group(3), m.group(4), m.group(5), ls, la))
txt = open(nl).read()
tsu = {}
for k, (bel, cell, inst, pins, lau) in hdr.items():
    mm = re.search(r"RAMB18E1_RAMB18E1 #\(([^;]*?)\)\s+%s\s*\(" % re.escape(inst), txt)
    if not mm:
        sys.exit("no baked RAM instance %s" % inst)
    tsu[k] = {p: int(v) for p, v in re.findall(r"\.(T(?:SU|HD)_\w+)\((\d+)\)", mm.group(1))}
for k in sorted(hdr):
    bel, cell, inst, pins, lau = hdr[k]
    T = tsu[k]
    print("== RAM %d %s (%s, %s): edges %d, non-clean clock transitions %d; baked TSU ADDR %d WE %d DI %d EN %d (THD ADDR %d WE %d DI %d)" % (
        k, bel, cell.replace("bridge_i.udut.", ""), inst, len(edges.get(k, [])), xclk.get(k, 0),
        T.get("TSU_ADDR", -1), T.get("TSU_WE", -1), T.get("TSU_DI", -1), T.get("TSU_EN", -1),
        T.get("THD_ADDR", -1), T.get("THD_WE", -1), T.get("THD_DI", -1)))
    cls = {"A": [i for i, p in enumerate(pins) if p.startswith("ADDR")], "W": [i for i, p in enumerate(pins) if p.startswith("WEA")],
           "D": [i for i, p in enumerate(pins) if p.startswith("DI")]}
    su = {"A": T.get("TSU_ADDR", 0), "W": T.get("TSU_WE", 0), "D": T.get("TSU_DI", 0)}
    rows = {}   # (launch, class) -> list of (slack, t, pin, R, D)
    for (t, we, en, addr, ls, la) in edges.get(k, []):
        own = [j for k2, js in PM.items() if k2 in cell for j in js] or list(range(len(la)))
        hi = [(tl, j) for j, (tl, v) in enumerate(la) if j in own and v == "1" and 0 < tl <= t]
        lj = max(hi)[1] if hi else -1
        tl = la[lj][0] if lj >= 0 else None
        for c, idx in cls.items():
            if c == "D" and we in ("0000",):
                continue
            ch = [(ls[i], i) for i in idx if 0 < ls[i] <= t]
            if not ch:
                continue
            last, pi = max(ch)
            sl = (t - last) - su[c]
            R = (t - tl) if tl is not None else None
            Dd = (last - tl) if tl is not None else None
            rows.setdefault((lj, c), []).append((sl, t, pins[pi], R, Dd, we, addr))
    for (lj, c), v in sorted(rows.items()):
        v.sort()
        name = lau[lj] if lj >= 0 else "none high"
        sl, t, pin, R, Dd, we, addr = v[0]
        changed = [x for x in v if x[4] is not None and x[4] >= 0]
        print("  launch %-22s %s: %4d edges; min setup slack %+d ps (%s, t=%d, R=%s D=%s, we=%s addr=%s); edges whose %s changed after the launch: %d, min slack among them %s" % (
            name, c, len(v), sl, pin, t, R, Dd, we, addr, c, len(changed), ("%+d" % changed[0][0]) if changed else "-"))
        for x in changed[:TOP] if c == "A" else []:
            print("      %+d ps at t=%d pin %s R=%d D=%d we=%s addr=%s" % (x[0], x[1], x[2], x[3], x[4], x[5], x[6]))
