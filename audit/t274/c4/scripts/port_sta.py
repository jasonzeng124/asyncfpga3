#!/usr/bin/env python3
"""port_sta.py ENVDIR HWJSON [--json OUT] -- auditor c4 (T274): own static timing of a kernel's OUTPUT port (out0) into the
gen_bench.py bench, from the GLS's own baked netlist (netlist_baked.v: per-sink ICBUF wire delays + per-cell arcs, i.e.
the corner the env was built at) and the routed JSON (RTL names by NEXTPNR_BEL).  Imports nothing from research.

Model (check_bundled-style pairing at the out0 operator's boundary; t = 0 is when the operator's input request reaches its
boundary, and its input data is taken valid at its boundary pins by t = 0 -- the upstream sender's obligation):
  op      = the cell prefix driving core_o_req (bridge_i.udut.<op>.udly.chain.g[0].u)
  R(x)    = EARLIEST arrival at x from the op's boundary *_req pins, walking through the op's own storage LUTs (its join
            and delay line, by their non-feedback arcs) and through combinational cells; stops at any other storage
  D(x)    = LATEST arrival at x from the op's other boundary input pins (not *_req / *_ack), through combinational
            cells only (stops at every storage node, the op's own included)
  ports   = core_o_req / o_data_pl[k] at their driver outputs
  bench   = sync_o_req[0]/D (first synchroniser stage), every flip-flop input the request reaches (entries),
            result_hold[k]/D and o_data_capture[k]/D
  capture = the bench takes result_hold at the 3rd edge after sync_o_req[0] can first have seen the request:
            margin(T) = R(sync D) - THD(sync) - ck(sync) + 2T + ck(hold) - TSU(hold) - D(result_hold D)
"""
import os, json, re, sys, collections, heapq

envdir, hwjson = sys.argv[1], sys.argv[2]
out_json = sys.argv[sys.argv.index("--json") + 1] if "--json" in sys.argv else None
PRIMS = "/tmp/bot/t274/c4/rs/cells/gls/prims.v"

# ---- CARRY4 default arcs (what the GLS uses where gen.py baked none) -------------------------------------------------
c4def = {}
txt = open(PRIMS).read()
m = re.search(r"module CARRY4 \((.*?)endmodule", txt, re.S)
for k, v in re.findall(r"(T(?:CIN|CYINIT|DI\d|S\d)(?:CO|O)\d)=(\d+)", m.group(1)):
    c4def[k] = int(v)

# ---- netlist --------------------------------------------------------------------------------------------------------
RE_INST = re.compile(r"^\s*(\w+)\s*(#\((.*?)\))?\s+(c_\d+|ic_\d+)\s*\((.*)\);\s*$")
RE_PAR = re.compile(r"\.(\w+)\(([^()]*)\)")
icb = {}            # w -> (n, D)
cells = {}          # c -> (type, params, {pin: wire}, {outpin: net})
OUTPINS = {"SLICE_LUTX": ("O5", "O6"), "SLICE_FFX": ("Q",), "SLICE_LATX": ("Q",), "SELMUX2_1": ("OUT",),
           "CARRY4": ("O0", "O1", "O2", "O3", "CO0", "CO1", "CO2", "CO3"), "BUFGCTRL": ("O",)}
for ln in open(envdir + "/netlist_baked.v"):
    mm = RE_INST.match(ln)
    if not mm:
        continue
    typ, _, pars, inst, conns = mm.groups()
    pm = dict(RE_PAR.findall(pars or ""))
    cm = dict(RE_PAR.findall(conns))
    if typ == "ICBUF":
        icb[cm["O"]] = (cm["I"], int(pm["D"]))
        continue
    if typ == "PS7_PS7":
        outs = {p: n for p, n in cm.items() if n.startswith("n")}
        ins = {p: w for p, w in cm.items() if w.startswith("w")}
    else:
        op = OUTPINS.get(typ, ())
        outs = {p: n for p, n in cm.items() if p in op and n.startswith("n")}
        ins = {p: w for p, w in cm.items() if p not in op and w.startswith("w")}
    cells[inst] = (typ, pm, ins, outs)

driver = {}                                     # net -> (cell, outpin)
for c, (t, pm, ins, outs) in cells.items():
    for p, n in outs.items():
        driver[n] = (c, p)
sinks = collections.defaultdict(list)           # net -> [(cell, pin, wire, D)]
w2pin = {}
for c, (t, pm, ins, outs) in cells.items():
    for p, w in ins.items():
        w2pin[w] = (c, p)
        if w in icb:
            n, d = icb[w]
            sinks[n].append((c, p, w, d))


def ival(v):
    try:
        return int(v.replace("'b", "").replace("1'b", ""), 0) if "'" not in v else int(v.split("'")[1][1:], 2)
    except Exception:
        return 0


def is_storage(c):
    t, pm, _, _ = cells[c]
    if t in ("SLICE_FFX", "SLICE_LATX", "PS7_PS7", "RAMB18E1_RAMB18E1", "DSP48E1_DSP48E1"):
        return True
    if t == "SLICE_LUTX":
        fb = ival(pm.get("FB6", "0")) | ival(pm.get("FB5", "0"))
        return bool(fb) or pm.get("META6", "0") not in ("0",) or pm.get("META5", "0") not in ("0",)
    return False


def fb_pins(c):
    t, pm, _, _ = cells[c]
    s = set()
    for key in ("FB6", "FB5"):
        v = ival(pm.get(key, "0"))
        for b in range(6):
            if v >> b & 1:
                s.add("A%d" % (b + 1))
    return s


def arcs(c, pin):
    """(outnet, delay) for the combinational arcs from input `pin` of cell c."""
    t, pm, ins, outs = cells[c]
    r = []
    if t == "SLICE_LUTX":
        for o in ("O6", "O5"):
            k = "T%s%s" % (pin, o)
            if o in outs and k in pm:
                r.append((outs[o], int(pm[k])))
    elif t == "SELMUX2_1":
        k = {"D0": "TD0OUT", "D1": "TD1OUT", "S0": "TS0OUT"}.get(pin)
        if k and "OUT" in outs:
            r.append((outs["OUT"], int(pm.get(k, 0))))
    elif t == "CARRY4":
        for o, n in outs.items():
            k = "T%s%s" % (pin, o)
            if k in pm:
                r.append((n, int(pm[k])))
            elif k in c4def:
                r.append((n, c4def[k]))
    elif t == "BUFGCTRL":
        if pin == "I0" and "O" in outs:
            r.append((outs["O"], int(pm.get("TI0O", 0))))
    elif t in ("IOB33_OUTBUF",):
        pass
    return r


# ---- names: nets.map (RTL net names), names.map + routed JSON (RTL cell names) -------------------------------------
net_names = collections.defaultdict(list)
name2net = {}
for ln in open(envdir + "/nets.map"):
    if ln.startswith("#"):
        continue
    w, _, nm = ln.rstrip("\n").partition(" ")
    net_names[w].append(nm)
    name2net.setdefault(nm, w)
cbel = {}
for ln in open(envdir + "/names.map"):
    if ln.startswith("#"):
        continue
    c, _, nm = ln.strip().partition(" ")
    cbel.setdefault(c, nm)
jm = list(json.load(open(hwjson))["modules"].values())[0]
bel2rtl = collections.defaultdict(list)
for n, c in jm["cells"].items():
    b = c.get("attributes", {}).get("NEXTPNR_BEL")
    if b:
        bel2rtl[b].append(n)


def rtl_of(c):
    b = cbel.get(c, "")
    r = list(bel2rtl.get(b, []))
    if b.endswith("6LUT"):
        r += bel2rtl.get(b[:-4] + "5LUT", [])
    return r


def net(nm):
    if nm not in name2net:
        sys.exit("port_sta: no net %r in nets.map" % nm)
    return name2net[nm]


# ---- the out0 operator ----------------------------------------------------------------------------------------------
n_req = net("core_o_req")
c_tail = driver[n_req][0]
tail_rtl = [r for r in rtl_of(c_tail) if ".udut." in r]
mm = re.match(r"^(bridge_i\.udut\.[^.]+)\.", tail_rtl[0]) if tail_rtl else None
if not mm:
    sys.exit("port_sta: core_o_req's driver %s (%s) is not an operator cell" % (c_tail, tail_rtl))
OP = mm.group(1)
op_cells = {c for c in cells if any(r.startswith(OP + ".") for r in rtl_of(c))}
chain = sorted({r for c in op_cells for r in rtl_of(c) if re.search(r"\.udly\.chain\.g\[\d+\]\.u$", r)})
width = sum(1 for k in range(64) if ("bridge_i.o_data_pl[%d]" % k) in name2net)

breq, bdata = [], []
for c in op_cells:
    t, pm, ins, outs = cells[c]
    for p, w in ins.items():
        if w not in icb:
            continue
        n, d = icb[w]
        dc = driver.get(n, (None,))[0]
        if dc in op_cells:
            continue
        nms = [x for x in net_names.get(n, []) if "/" not in x]
        if any(x.startswith("$PACKER_VCC") or x.startswith("$PACKER_GND") for x in nms) or n in ("n2", "n3"):
            continue                            # a constant: never changes
        if any(x in ("bridge_i.ctrl_rst", "rst_pl", "bridge_i.rst_pl") or x.endswith(".rst") for x in nms):
            continue                            # the kernel reset: static during calls
        if any(x.endswith("_ack") for x in nms):
            continue
        (breq if any(x.endswith("_req") for x in nms) else bdata).append((c, p, w, n, nms))


DATA_SCOPE = None                               # set of cells a LATE (data) walk may pass; None = any
BLOCK_NETS = set()


def walk(starts, early, through_op_storage):
    """starts: [(cell, pin, t)] arrival at input pins.  Returns arrival at every input pin reached {(cell,pin): t} and at
    every net {net: t}.  early: min (Dijkstra); else max (longest path, comb cone must be acyclic)."""
    pin_t, net_t = {}, {}
    pred = PRED if early else {}

    start_pins = {(c, p) for c, p, t in starts}

    def can_pass(c, p):
        if through_op_storage and c in op_cells and (c, p) not in start_pins:
            w = cells[c][2].get(p)                  # re-entering the op from outside (its ack): not this phase
            if w in icb and driver.get(icb[w][0], (None,))[0] not in op_cells:
                return False
        if not is_storage(c):
            return True
        return through_op_storage and c in op_cells and cells[c][0] == "SLICE_LUTX" and p not in fb_pins(c)
    if early:
        pq = []
        for c, p, t in starts:
            heapq.heappush(pq, (t, 0, c, p, None))
        while pq:
            t, kind, a, b, fr = heapq.heappop(pq)
            if kind == 0:                       # input pin (a=cell, b=pin)
                if (a, b) in pin_t:
                    continue
                pin_t[(a, b)] = t; pred[("p", a, b)] = fr
                if can_pass(a, b):
                    for n, d in arcs(a, b):
                        heapq.heappush(pq, (t + d, 1, n, None, ("p", a, b)))
            else:                               # net
                if a in net_t:
                    continue
                net_t[a] = t; pred[("n", a)] = fr
                for c, p, w, d in sinks.get(a, ()):
                    heapq.heappush(pq, (t + d, 0, c, p, ("n", a)))
        return pin_t, net_t
    # late: build the reachable cone, then longest path in topological order
    succ = collections.defaultdict(list)
    seen, work = set(), []
    for c, p, t in starts:
        work.append(("p", c, p))
    while work:
        x = work.pop()
        if x in seen:
            continue
        seen.add(x)
        if x[0] == "p":
            c, p = x[1], x[2]
            if can_pass(c, p) and (DATA_SCOPE is None or c in DATA_SCOPE):
                for n, d in arcs(c, p):
                    if n in BLOCK_NETS:
                        continue
                    succ[x].append((("n", n, None), d)); work.append(("n", n, None))
        else:
            for c, p, w, d in sinks.get(x[1], ()):
                succ[x].append((("p", c, p), d)); work.append(("p", c, p))
    indeg = collections.Counter()
    for x in seen:
        for y, _ in succ[x]:
            indeg[y] += 1
    tt = {}
    for c, p, t in starts:
        tt[("p", c, p)] = max(tt.get(("p", c, p), -1 << 60), t)
    q = [x for x in seen if indeg[x] == 0]
    done = 0
    while q:
        x = q.pop(); done += 1
        for y, d in succ[x]:
            if x in tt:
                tt[y] = max(tt.get(y, -1 << 60), tt[x] + d)
            indeg[y] -= 1
            if indeg[y] == 0:
                q.append(y)
    if done != len(seen):
        print("WARNING: late walk: combinational cycle, %d of %d nodes unordered" % (len(seen) - done, len(seen)))
    for x, t in tt.items():
        if x[0] == "p":
            pin_t[(x[1], x[2])] = t
        else:
            net_t[x[1]] = t
    return pin_t, net_t


PRED = {}


def rpath(c, p):
    x, out = ("p", c, p), []
    while x is not None:
        if x[0] == "p":
            out.append("%s/%s[%s]" % (cbel.get(x[1], x[1]), x[2], (rtl_of(x[1]) or ["?"])[0].replace("bridge_i.udut.", "")[-40:]))
        x = PRED.get(x)
    return " < ".join(out)


# the data's scope: the op's cells, and the bench cells within 2 combinational hops of an o_data_pl net (result_hold's
# reset / load mux, o_data_capture); the request net core_o_req is the request, not data
pl_nets = [name2net["bridge_i.o_data_pl[%d]" % k] for k in range(width)]
scope, front = set(op_cells), set(pl_nets)
for hop in range(2):
    nxt = set()
    for n in front:
        for c, p, w, d in sinks.get(n, ()):
            if not is_storage(c) and not any(r.startswith("bridge_i.udut.") for r in rtl_of(c)):
                scope.add(c); nxt |= set(cells[c][3].values())
    front = nxt
BLOCK_NETS.add(n_req)
rp, rn = walk([(c, p, 0) for c, p, w, n, nm in breq], True, True)
DATA_SCOPE = scope
dp, dn = walk([(c, p, 0) for c, p, w, n, nm in bdata], False, False)
# D_all: every boundary input that is not an ack / reset / constant (the requests too: a request-gated data LUT, as
# bdc_muxnN's) and through the op's own storage LUTs (its joins fire on their LAST input: max) -- the conservative data
dp0, dn0 = walk([(c, p, 0) for c, p, w, n, nm in bdata + breq], False, False)
st_out = {}                                     # op storage LUT output net -> its firing time (max of its inputs)
for (c, p), t in dp0.items():
    if c in op_cells and is_storage(c) and cells[c][0] == "SLICE_LUTX" and p not in fb_pins(c):
        for n, d in arcs(c, p):
            st_out[n] = max(st_out.get(n, -1 << 60), t + d)
starts1 = [(c, p, t + d) for n, t in st_out.items() for c, p, w, d in sinks.get(n, ()) if c in op_cells]
dp1, dn1 = walk(starts1, False, False) if starts1 else ({}, {})
dpa = {k: max(dp0.get(k, -1 << 60), dp1.get(k, -1 << 60)) for k in set(dp0) | set(dp1)}
dna = {k: max(dn0.get(k, -1 << 60), dn1.get(k, -1 << 60)) for k in set(dn0) | set(dn1)}


def ff_of(qname):
    n = name2net.get(qname)
    if n is None or n not in driver:
        return None
    c, p = driver[n]
    return c if cells[c][0] == "SLICE_FFX" else None


clk_t = {}


def ck_arrival(c):
    """clock arrival at FF c's CK: BUFG input path + BUFG arc + ICBUF to CK (from the PS7 FCLK output, t=0)."""
    w = cells[c][2].get("CK")
    if w is None or w not in icb:
        return None
    n, d = icb[w]
    t = d
    while n in driver:
        dc, dpn = driver[n]
        typ = cells[dc][0]
        if typ == "BUFGCTRL":
            t += int(cells[dc][1].get("TI0O", 0))
            w2 = cells[dc][2].get("I0")
            n, d = icb[w2]; t += d
        else:
            break
    return t


sync0 = ff_of("bridge_i.sync_o_req[0]")
R_port = rn.get(n_req)
R_sync = rp.get((sync0, "D")) if sync0 else None
entries = sorted(((t, c, p) for (c, p), t in rp.items() if cells[c][0] == "SLICE_FFX" and c not in op_cells), key=lambda x: x[0])
rows = []
for k in range(width):
    pl = name2net.get("bridge_i.o_data_pl[%d]" % k)
    h = ff_of("bridge_i.result_hold[%d]" % k)
    cap = ff_of("bridge_i.o_data_capture[%d]" % k)
    rows.append({"k": k, "port": dn.get(pl), "port_all": dna.get(pl), "hold_D_all": dpa.get((h, "D")) if h else None,
                 "hold_D": dp.get((h, "D")) if h else None,
                 "hold_CE": dp.get((h, "CE")) if h else None, "cap_D": dp.get((cap, "D")) if cap else None,
                 "hold_ff": h, "ck_hold": ck_arrival(h) if h else None,
                 "tsu_hold": int(cells[h][1].get("TSU", 0)) if h else None})
D_port = max((r["port"] for r in rows if r["port"] is not None), default=None)
D_port_all = max((r["port_all"] for r in rows if r["port_all"] is not None), default=None)
hra = [r for r in rows if r["hold_D_all"] is not None]
hr = [r for r in rows if r["hold_D"] is not None]
D_hold = max(hr, key=lambda r: r["hold_D"]) if hr else None
thd_s = int(cells[sync0][1].get("THD", 0)) if sync0 else 0
ck_s = ck_arrival(sync0) if sync0 else None
res = {"env": envdir, "op": OP, "op_cells": len(op_cells), "chain_len": len(chain), "width": width,
       "n_req_pins": len(breq), "n_data_pins": len(bdata), "R_port": R_port, "R_sync": R_sync,
       "R_entry_min": entries[0][0] if entries else None,
       "R_entry_min_at": "%s/%s %s" % (entries[0][1], entries[0][2], cbel.get(entries[0][1])) if entries else None,
       "D_port_max": D_port, "D_hold_max": D_hold["hold_D"] if D_hold else None, "D_hold_k": D_hold["k"] if D_hold else None,
       "D_cap_max": max((r["cap_D"] for r in rows if r["cap_D"] is not None), default=None),
       "thd_sync": thd_s, "ck_sync": ck_s, "ck_hold": D_hold["ck_hold"] if D_hold else None,
       "tsu_hold": D_hold["tsu_hold"] if D_hold else None}
if R_port is not None and D_port is not None:
    res["lag_port"] = D_port - R_port            # > 0: data reaches the port AFTER its request
if R_sync is not None and D_hold:
    res["lag_bench"] = D_hold["hold_D"] - R_sync
    for T in (10000, 12000):
        worst = min(R_sync - thd_s - ck_s + 2 * T + r["ck_hold"] - r["tsu_hold"] - r["hold_D"] for r in hr)
        res["capture_margin_T%d" % T] = worst
    res["rule_model_margin_19000"] = (res["R_entry_min"] + 19000 - D_hold["hold_D"]) if entries else None
if R_sync is not None and hra:
    da = max(hra, key=lambda r: r["hold_D_all"])
    res["D_port_all"] = D_port_all; res["D_hold_all"] = da["hold_D_all"]; res["D_hold_all_k"] = da["k"]
    res["lag_port_all"] = D_port_all - R_port; res["lag_bench_all"] = da["hold_D_all"] - R_sync
    for T in (10000, 12000):
        res["capture_margin_all_T%d" % T] = min(R_sync - thd_s - ck_s + 2 * T + r["ck_hold"] - r["tsu_hold"] - r["hold_D_all"] for r in hra)
    res["rule_model_margin_all_19000"] = (res["R_entry_min"] + 19000 - da["hold_D_all"]) if entries else None
print("OP %s cells %d chain %d width %d boundary req %d data %d" % (OP, len(op_cells), len(chain), width, len(breq), len(bdata)))
for k in ("R_port", "R_sync", "R_entry_min", "R_entry_min_at", "D_port_max", "D_hold_max", "D_hold_k", "D_cap_max",
          "lag_port", "lag_bench", "thd_sync", "ck_sync", "ck_hold", "tsu_hold", "capture_margin_T10000",
          "capture_margin_T12000", "rule_model_margin_19000", "D_port_all", "D_hold_all", "D_hold_all_k", "lag_port_all",
          "lag_bench_all", "capture_margin_all_T10000", "capture_margin_all_T12000", "rule_model_margin_all_19000"):
    print("  %-24s %s" % (k, res.get(k)))
print("  req pins: " + "; ".join("%s/%s<-%s" % (c, p, ",".join(nm)[:60]) for c, p, w, n, nm in breq[:6]))
print("  data pins (%d), first: " % len(bdata) + "; ".join("%s/%s<-%s" % (c, p, ",".join(nm)[:50]) for c, p, w, n, nm in bdata[:4]))
if sync0:
    print("  request path to sync D: " + rpath(sync0, "D"))
print("  entries (first 6): " + "; ".join("%d %s/%s(%s)" % (t, c, p, cbel.get(c)) for t, c, p in entries[:6]))
if out_json:
    res["rows"] = rows
    json.dump(res, open(out_json, "w"), indent=1)

# ---- launch mode (as the rule's A'j): a common start at each upstream link's C node feeding the op -------------------
# R_S: earliest from the C node's output to sync_o_req[0]/D (the request leaves the C node straight to the op's request
# pin, through the op's join / OR / line); D_S: latest from the C node through ONE latch crossing (the link's latch LUT,
# enable -> Q) and the op's data LUTs to result_hold[k]/D.  This includes the link's own request-before-data lead.
if "--launch" in sys.argv[3:] or True:
    lres = []
    launches = {}
    for c, p, w, n, nm in breq:                 # the C node driving each of the op's request pins
        dc = driver.get(n, (None,))[0]
        if dc is None:
            continue
        for r in rtl_of(dc):
            m2 = re.match(r"^(.*)\.ctl\.", r)
            if m2:
                launches[n] = m2.group(1)
    for S, L in sorted(launches.items()):
        lat = {c for c in cells if any(r.startswith(L + ".lat.") for r in rtl_of(c))}
        st = [(c, p, d) for c, p, w, d in sinks.get(S, ())]
        PRED.clear()
        rpS, rnS = walk(st, True, True)
        DATA_SCOPE = scope | lat
        d0, _ = walk(st, False, False)
        lo = {}
        for (c, p), t in d0.items():
            if c in lat and p not in fb_pins(c):
                for n2, d2 in arcs(c, p):
                    lo[n2] = max(lo.get(n2, -1 << 60), t + d2)
        s1 = [(c, p, t + d) for n2, t in lo.items() for c, p, w, d in sinks.get(n2, ()) if c not in lat]
        d1, n1 = walk(s1, False, False) if s1 else ({}, {})
        DATA_SCOPE = scope
        rs = rpS.get((sync0, "D"))
        best = None
        for r in rows:
            h = r["hold_ff"]
            if h and (h, "D") in d1 and rs is not None:
                m3 = rs - thd_s - ck_s + 2 * 10000 + r["ck_hold"] - r["tsu_hold"] - d1[(h, "D")]
                if best is None or m3 < best[0]:
                    best = (m3, r["k"], d1[(h, "D")])
                if os.environ.get("PS_BITS"):
                    print("  BIT %s k %d data_at_hold %d margin_T10000 %d" % (L.replace("bridge_i.udut.", ""), r["k"],
                                                                         d1[(h, "D")], m3))
        pd = max((n1.get(name2net["bridge_i.o_data_pl[%d]" % k], -1) for k in range(width)), default=-1)
        lres.append((L, rs, rnS.get(n_req), pd, best))
        if best:
            print("  LAUNCH %s: req at port %s, at sync D %s; data at port %s, at result_hold[%d] D %d; data-req at "
                  "bench %+d, at port %+d; capture margin T=10ns %d, rule model (entry+19000-data) %d" % (
                      L.replace("bridge_i.udut.", ""), rnS.get(n_req), rs, pd, best[1], best[2], best[2] - rs,
                      pd - rnS.get(n_req, 0), best[0], (entries[0][0] if False else rs) + 19000 - best[2]))
    if out_json:
        res["launch"] = [{"link": L, "R_sync": rs, "R_port": rp_, "D_port": pd, "worst": b} for L, rs, rp_, pd, b in lres]
        json.dump(res, open(out_json, "w"), indent=1)
