#!/usr/bin/env python3
"""hs_trace.py GLSDIR OUTPREFIX [--mode PIPE|SEQ] [--anchor NETNAME] [--keep-log] [--prims cells/gls/prims.v]
GLS causality trace of a routed bundled-data design (helper h13b, PROGRAM 13 b).

GLSDIR is a gls_<corner>/ directory left by research/tools/pipe/gls_stream.py (netlist_baked.v, names.map, nets.map,
tb_stream.v; gate.ok = ANNOTATE_DONE with no SDF warning/error).  The testbench is gls_stream.py's own, unchanged, with
one $display per monitored net appended (the control fabric of the kernel: every link controller, join / fork
C-element, uor, matched-delay chain, DACK / SDELAY / request line, the per-sink ICBUF wires into them, and every net
the testbench forces or observes).  Delays are the baked SDF numbers of the route (ICBUF = transport wire, LUT = one
specify value per pin, edge-independent, as in cells/gls/prims.v).

Causality walk (no fitting): an event (net, value, t) on
  - an ICBUF output came from its input's event at t - D (D = the wire's routed delay); must exist exactly;
  - a LUT output came from the input pin p whose latest event <= t satisfies t_p + T_p == t (iverilog's specify rule:
    the most recently changed path sets the delay); exact matches only are accepted, else the arc is flagged INEXACT;
  - a net the testbench forces came from the testbench: source request rise = its acknowledge's previous fall + SETUP,
    request fall = acknowledge rise; sink acknowledge rise = request rise + CAP, fall = request fall (gls_stream.py's
    st_src / st_snk, read from tb_stream.v).
Walking back from an anchor event in the steady state, the walk enters the binding cycle and stays in it; the first
(net, value) that repeats closes it.  Its arcs sum to the time between the two occurrences (tokens x period) by
construction; the CHECK (check_sum) compares that with the testbench's measured steady interval.

Writes OUTPREFIX.arcs.tsv (one arc per row, in causal order) and OUTPREFIX.summary.txt.
"""
import argparse, collections, json, os, re, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("gls")
ap.add_argument("out")
ap.add_argument("--mode", default="PIPE")
ap.add_argument("--anchor", default="")
ap.add_argument("--anchor-call", type=int, default=30)
ap.add_argument("--keep-log", action="store_true")
ap.add_argument("--reuse-log", action="store_true")
ap.add_argument("--prims", default="cells/gls/prims.v", help="the GLS primitives (cells/gls/prims.v of the route's tree)")
args = ap.parse_args()
G = os.path.abspath(args.gls)
CELLS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..")  # unused; prims.v path below

# ---- names --------------------------------------------------------------------------------------------------------
cname = {}
for l in open(os.path.join(G, "names.map")):
    if l.startswith("#"):
        continue
    a, b = l.split(None, 1)
    cname[a] = b.strip()
nname = {}
for l in open(os.path.join(G, "nets.map")):
    if l.startswith("#"):
        continue
    a, b = l.split(None, 1)
    nname[a] = b.strip()

# ---- netlist ------------------------------------------------------------------------------------------------------
CELL = re.compile(r"^\s+(\w+)\s+#\((.*?)\)\s+(\w+)\s+\((.*)\);\s*$")
CELL0 = re.compile(r"^\s+(\w+)\s+(\w+)\s+\((.*)\);\s*$")
PIN = re.compile(r"\.(\w+)\(([^()]*)\)")
PAR = re.compile(r"\.(\w+)\(([^()]*)\)")
icb = {}       # out net -> (in net, D, name)
cells = {}     # name -> dict(type, par, pins)
drv = {}       # net -> (cell, pin)
OUTPINS = {"SLICE_LUTX": ("O5", "O6"), "ICBUF": ("O",), "CARRY4": ("O0", "O1", "O2", "O3", "CO0", "CO1", "CO2", "CO3"),
           "SELMUX2_1": ("OUT",), "SLICE_FFX": ("Q",), "PSEUDO_GND": ("Y",), "PSEUDO_VCC": ("Y",),
           "IOB33_INBUF_EN": ("OUT",), "IOB33_OUTBUF": ("OUT",)}
for l in open(os.path.join(G, "netlist_baked.v")):
    m = CELL.match(l)
    if m:
        typ, par, nm, pins = m.groups()
    else:
        m = CELL0.match(l)
        if not m:
            continue
        typ, nm, pins = m.groups()
        par = ""
    if typ in ("module", "wire"):
        continue
    pd = dict(PAR.findall(par))
    pn = dict(PIN.findall(pins))
    if typ == "ICBUF":
        icb[pn["O"]] = (pn["I"], int(pd.get("D", "1")), nm)
        drv[pn["O"]] = (nm, "O")
        continue
    cells[nm] = dict(type=typ, par=pd, pins=pn)
    for p in OUTPINS.get(typ, ()):
        if p in pn and pn[p] and not pn[p].startswith("1'b"):
            drv[pn[p]] = (nm, p)

CTL = re.compile(r"^uut\.(\w+)\.(.*)$")


def cclass(orig):
    """(instance, class) of a kernel cell from its routed name; None for datapath / harness."""
    m = CTL.match(orig)
    if not m:
        return None
    inst, rest = m.groups()
    st = re.search(r"stage\[(\d+)\]", rest)
    si = ("[%s]" % st.group(1)) if st else ""
    if ".lat." in "." + rest or rest.startswith("lat."):
        return None
    if re.search(r"(^|\.)ctl\.u\.u\$LUT6$", rest):
        return inst + si, "linkC"
    if re.search(r"(^|\.)ctl\.u\.u\$LUT5$", rest):
        return inst + si, "linkC_hold"
    if re.search(r"(^|\.)ctl\.u\.u$", rest):
        return inst + si, "linkC"
    if re.search(r"(^|\.)uack\.chain\.g\[(\d+)\]", rest):
        return inst + si, "dack"
    if re.search(r"(^|\.)rdly\.chain\.g\[(\d+)\]", rest):
        return inst + si, "rdly"
    if re.search(r"^udly\.chain\.g\[0\]", rest):
        return inst, "line_head"
    if re.search(r"^udly\.chain\.g\[(\d+)\]", rest):
        return inst, "line"
    if rest == "uor":
        return inst, "uor"
    if rest.startswith("ujoin."):
        return inst, "joinC"
    if inst.startswith("ufork") and re.search(r"(^|\.)u\.u$|genblk", rest):
        return inst, "forkC"
    if re.search(r"\.u\.u$", rest) or rest == "u":
        return inst, "ctl_other"
    return None


ctl = {}
for nm, c in cells.items():
    if c["type"] != "SLICE_LUTX":
        continue
    k = cclass(cname.get(nm, ""))
    if k:
        ctl[nm] = k
# bd_pipe: which stage is the last one (its rdly is the link's DELAY, the others' are SDELAY)
laststage = collections.defaultdict(int)
for nm, (inst, cl) in ctl.items():
    m = re.match(r"(\w+)\[(\d+)\]$", inst)
    if m:
        laststage[m.group(1)] = max(laststage[m.group(1)], int(m.group(2)))

# ---- testbench boundary -------------------------------------------------------------------------------------------
tbsrc = open(os.path.join(G, "tb_stream.v")).read()
forced = {}    # net -> port
for m in re.finditer(r"wire drive_(\d+) = (\w+)(\[\d+\])?;", tbsrc):
    if not m.group(3):
        forced["n" + m.group(1)] = m.group(2)
observed = {}  # port -> net
for m in re.finditer(r"assign (\w+) = \{dut\.(n\d+)\};", tbsrc):
    observed[m.group(1)] = m.group(2)
SETUP = {}
for m in re.finditer(r"st_c?src #\((?:\.W\(\d+\), )?\.SETUP\((\d+)\)\) (\w+)_src", tbsrc):
    SETUP[m.group(2)] = int(m.group(1))
CAP = {}
for m in re.finditer(r"st_snk #\(\.W\(\d+\), \.CAP\((\d+)\)\) (\w+)_snk", tbsrc):
    CAP[m.group(2)] = int(m.group(1))

# ---- monitored nets -----------------------------------------------------------------------------------------------
mon = set(forced) | set(observed.values())
for nm in ctl:
    c = cells[nm]
    for p, n in c["pins"].items():
        if not n or n.startswith("1'b"):
            continue
        mon.add(n)
        if n in icb:
            mon.add(icb[n][0])
mon = sorted(mon, key=lambda s: (s[0], int(s[1:])))

LOG = args.out + ".events.log"
if not (args.reuse_log and os.path.exists(LOG)):
    tb = tbsrc
    i = tb.rfind("endmodule")
    probe = "\n".join('    always @(dut.%s) $display("E %%0t %s %%b", $time, dut.%s);' % (n, n, n) for n in mon)
    tb = tb[:i] + probe + "\n" + tb[i:]
    tbf = os.path.join(G, "tb_hstrace.v")
    open(tbf, "w").write(tb)
    prims = args.prims
    vvp = os.path.join(G, "hstrace.vvp")
    cmd = ["iverilog", "-g2012", "-gspecify", "-DGLS_TRANSPORT_IC", "-s", "tb", "-o", vvp]
    if args.mode == "PIPE":
        cmd.append("-DBD_PIPE_CALLS")
    subprocess.run(cmd + [prims, os.path.join(G, "netlist_baked.v"), tbf], check=True)
    with open(LOG, "w") as f:
        subprocess.run(["vvp", "-n", vvp], stdout=f, check=True, cwd=G)
    os.remove(vvp)

ev = collections.defaultdict(list)   # net -> [(t, v)]
stt = {}
res = ""
for l in open(LOG):
    if l.startswith("E "):
        _, t, n, v = l.split()
        ev[n].append((int(t), v))
    elif l.startswith("STT "):
        m = re.match(r"STT call=(\d+) out_rise=(\d+)", l)
        stt[int(m.group(1))] = int(m.group(2))
    elif l.startswith("STRES") or l.startswith("STBAD") or l.startswith("STWEDGE"):
        res += l
for n in ev:
    ev[n].sort()
import bisect
evt = {n: [t for t, v in e] for n, e in ev.items()}


def at(net, t):
    """index of net's event exactly at t (last one if several), or None"""
    ts = evt.get(net)
    if not ts:
        return None
    i = bisect.bisect_right(ts, t) - 1
    if i >= 0 and ts[i] == t:
        return i
    return None


def last_before(net, t):
    ts = evt.get(net)
    if not ts:
        return None
    i = bisect.bisect_right(ts, t) - 1
    return i if i >= 0 else None


def lut_delay(c, pin, outp):
    return int(c["par"].get("T%s%s" % (pin, outp), "124"))


def env_cause(net, t, v):
    port = forced[net]
    if port.endswith("_req"):
        b = port[:-4]
        ackn = observed.get(b + "_ack")
        if v == "1":
            i = last_before(ackn, t)
            # previous acknowledge fall + SETUP
            while i is not None and i >= 0:
                ta, va = ev[ackn][i]
                if va == "0" and ta + SETUP.get(b, 0) == t:
                    return (ackn, ta, "0", SETUP.get(b, 0), "env:src_setup")
                if va == "0":
                    break
                i -= 1
            return None
        i = at(ackn, t)
        if i is not None:
            return (ackn, t, "1", 0, "env:src_ack")
        return None
    if port.endswith("_ack"):
        b = port[:-4]
        reqn = observed.get(b + "_req")
        if v == "1":
            i = at(reqn, t - CAP.get(b, 0))
            if i is not None:
                return (reqn, t - CAP.get(b, 0), "1", CAP.get(b, 0), "env:snk_cap")
            return None
        i = at(reqn, t)
        if i is not None:
            return (reqn, t, "0", 0, "env:snk_rtz")
    return None


def cause(net, t, v):
    """(prev_net, prev_t, prev_v, delay, kind, cell, pin, exact)"""
    if net in forced:
        r = env_cause(net, t, v)
        if r:
            return r + (None, None, True)
        return None
    if net in icb:
        src, D, nm = icb[net]
        i = at(src, t - D)
        if i is None:
            return None
        return (src, t - D, ev[src][i][1], D, "wire", nm, "I", True)
    if net not in drv:
        return None
    nm, outp = drv[net]
    c = cells[nm]
    if c["type"] != "SLICE_LUTX":
        return None
    best = None
    cand = []
    for p, n in c["pins"].items():
        if not p.startswith("A") or not n or n.startswith("1'b"):
            continue
        T = lut_delay(c, p, outp)
        i = last_before(n, t - T)
        if i is None:
            continue
        tp, vp = ev[n][i]
        if tp + T == t:
            cand.append((tp, n, vp, T, p))
        elif best is None or tp > best[0]:
            best = (tp, n, vp, t - tp, p)
    if cand:
        cand.sort()
        tp, n, vp, T, p = cand[-1]
        return (n, tp, vp, T, "cell", nm, p, True)
    if best:
        tp, n, vp, T, p = best
        return (n, tp, vp, T, "cell", nm, p, False)
    return None


# ---- anchor -------------------------------------------------------------------------------------------------------
if args.anchor:
    an = args.anchor
else:
    an = observed.get("out0_req") or sorted(observed.values())[0]
calls = sorted(stt)
tanc = stt.get(args.anchor_call)
i = last_before(an, tanc) if tanc is not None else None
if i is None:
    raise SystemExit("hs_trace: no anchor event")
t, v = ev[an][i]
net = an
seq = [(net, t, v, None)]
seen = {}
cyc = None
for step in range(200000):
    key = (net, v)
    if key in seen:
        j = seen[key]
        cyc = (j, len(seq) - 1)
        break
    seen[key] = len(seq) - 1
    c = cause(net, t, v)
    if c is None:
        break
    pn, pt, pv, d, kind, cell, pin, exact = c
    seq[-1] = (net, t, v, (d, kind, cell, pin, exact))
    net, t, v = pn, pt, pv
    seq.append((net, t, v, None))

out = open(args.out + ".summary.txt", "w")


def say(s):
    print(s)
    out.write(s + "\n")


m = re.search(r"interval_ps=(\d+)", res)
st0, st1 = (stt[16], stt[40]) if 16 in stt and 40 in stt else (None, None)
per_tb = (st1 - st0) / 24 if st0 else None
say("# hs_trace %s mode=%s anchor=%s@call%d" % (G, args.mode, an, args.anchor_call))
say("# STRES: %s" % res.strip().replace("\n", " | "))
if cyc is None:
    say("NO CYCLE: walk stopped at %s t=%d v=%s after %d steps (cause unknown)" % (net, t, v, len(seq)))
    sys.exit(2)
a, b = cyc
loop = seq[a:b]           # each has its arc to the next (earlier) event
dur = seq[a][1] - seq[b][1]
say("cycle: %d arcs, duration %d ps, from %s@%d back to %s@%d" % (len(loop), dur, seq[a][0], seq[a][1], seq[b][0], seq[b][1]))
say("tb period (out0 rises 16..40): %s ps; gls_stream interval_ps: %s" % (("%.1f" % per_tb) if per_tb else "-", m.group(1) if m else "-"))

# ---- arcs in causal (forward) order -------------------------------------------------------------------------------
rows = []
for k in range(b - 1, a - 1, -1):
    net, t, v, arc = seq[k]
    d, kind, cell, pin, exact = arc
    src = seq[k + 1]
    if kind == "wire":
        dn, dp = None, None
        # the wire's sink cell: who reads this ICBUF output
        sinks = [(nm, p) for nm, c in cells.items() for p, n in c["pins"].items() if n == net]
        dcell = sinks[0][0] if sinks else "?"
        dpin = sinks[0][1] if sinks else "?"
        scell = drv.get(src[0], ("?", "?"))[0]
        di = ctl.get(dcell, (cname.get(dcell, dcell), "other"))
        si = ctl.get(scell, (cname.get(scell, scell) if scell in cname else ("tb:" + forced.get(src[0], src[0])), "other"))
        rows.append(dict(t=t, edge="+" if v == "1" else "-", kind="wire", d=d, dst=dcell, dinst=di[0], dcls=di[1],
                         src=scell, sinst=si[0], scls=si[1], pin=dpin, net=net, exact=exact))
    elif kind == "cell":
        di = ctl.get(cell, (cname.get(cell, cell), "other"))
        rows.append(dict(t=t, edge="+" if v == "1" else "-", kind="cell", d=d, dst=cell, dinst=di[0], dcls=di[1],
                         src=cell, sinst=di[0], scls=di[1], pin=pin, net=net, exact=exact))
    else:
        rows.append(dict(t=t, edge="+" if v == "1" else "-", kind=kind, d=d, dst="tb", dinst="tb:" + forced.get(net, net),
                         dcls="env", src="tb", sinst="tb", scls="env", pin="-", net=net, exact=exact))
# rdly in a bd_pipe's inner stages is SDELAY
for r in rows:
    for side in ("d", "s"):
        if r[side + "cls"] == "rdly":
            mm = re.match(r"(\w+)\[(\d+)\]$", r[side + "inst"])
            if mm and int(mm.group(2)) < laststage[mm.group(1)]:
                r[side + "cls"] = "sdelay"
            else:
                r[side + "cls"] = "linkdelay"

with open(args.out + ".arcs.tsv", "w") as f:
    f.write("t_ps\tedge\tkind\tdelay_ps\tdst_inst\tdst_class\tsrc_inst\tsrc_class\tpin\tnet\texact\tdst_cell\n")
    for r in rows:
        f.write("%d\t%s\t%s\t%d\t%s\t%s\t%s\t%s\t%s\t%s\t%d\t%s\n" % (r["t"], r["edge"], r["kind"], r["d"], r["dinst"],
                r["dcls"], r["sinst"], r["scls"], r["pin"], r["net"], 1 if r["exact"] else 0, cname.get(r["dst"], r["dst"])))
tot = sum(r["d"] for r in rows)
nin = sum(1 for r in rows if not r["exact"])
say("sum of arcs %d ps (= duration %d: %s); inexact arcs %d" % (tot, dur, "yes" if tot == dur else "NO", nin))
tokens = round(dur / per_tb) if per_tb else 0
say("tokens (duration / tb period) = %s" % tokens)
json.dump(dict(rows=rows, dur=dur, per_tb=per_tb, interval=int(m.group(1)) if m else None, tokens=tokens),
          open(args.out + ".json", "w"))
