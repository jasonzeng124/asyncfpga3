#!/usr/bin/env python3
"""T264: the audit's own bundling monitor for EVERY storage stage of a kernel (every bd_link, and every stage of every
bd_pipe), on the bits-decoded GLS netlist of one route (bench_gate.sh's env: netlist_baked.v, names.map).
Each stage's cells come from nextpnr's routed json (cell name -> BEL, and which PHYSICAL pin A1..A6 of each LUT carries
which net), BEL -> decoded cell from names.map, and the decoded cell's pin -> the wire that enters it (after the routed
interconnect).  Checked: the ICBUF feeding that wire is driven by the decoded output of the json net's driver cell.
Per stage it watches, at the sink pins: the request req_in where it enters the stage's C-element LUT(s), and every live
data bit where it enters the latch LUT(s).
  LINKMON MIN <stage> <ps> <rise#>   a new least time all data bits had been stable when req_in rose (at the C-element);
  LINKMON LATE <stage> <ps> <rise#>  a new latest change of a data bit, <ps> after req_in rose, while it was high;
  LINKMON LATEN <stage> <count>       running count of such changes (printed at 1, 10, 100, 1000, ...).
  LINKMON ENMIN <stage> <ps> <open#>  a new least time all data bits had been stable when the latch enable (c) rose at the
                                      latch pins (the latch is transparent while c is high: the capture-side margin);
  LINKMON OPEN <stage> <ps> <open#>   a new latest change of a data bit while the latch was open, <ps> after it opened
                                      (OPENN: the running count). A LATE change that is not OPEN never passed the latch.
usage: gen_linkmon.py ROUTED_JSON KERNEL_BENCH_V ENVDIR OUT_V > report"""
import json, re, sys
from collections import defaultdict

rj, bench, env, out = sys.argv[1:5]
src = open(bench).read()
inst = re.findall(r"^\s*(bd_link|bd_pipe)\s*#\((?:[^()]|\([^()]*\))*\)\s*(\w+)\s*\((.*?)\);", src, re.M | re.S)
conn = {n: dict(re.findall(r"\.(\w+)\(\s*([^()]*?)\s*\)", c)) for _, n, c in inst}
W = {n: int((re.search(r"\.W\((\d+)\)", m.group(0)) or [0, 1])[1]) for m in re.finditer(r"^\s*(?:bd_link|bd_pipe)\s*#\((?:[^()]|\([^()]*\))*\)\s*(\w+)", src, re.M) for n in [m.group(1)]}
j = json.load(open(rj)); top = j["modules"]["top"]; cells = top["cells"]; nets = top["netnames"]
bits = {n: v["bits"] for n, v in nets.items()}
drv = {}
for cn, c in cells.items():
    for p, d in c.get("port_directions", {}).items():
        if d == "output":
            for b in c["connections"].get(p, []):
                drv[b] = (cn, p)
site2c = {}
for l in open(f"{env}/names.map"):
    p = l.split()
    if len(p) == 2 and p[0].startswith("c_"):
        site2c[p[1]] = p[0]
net = open(f"{env}/netlist_baked.v").read()
dec = {}
for m in re.finditer(r"\b(SLICE_LUTX|[A-Z][A-Z0-9_]*)\s*(?:#\((?:[^()]|\([^()]*\))*\))?\s*(c_\d+)\s*\(([^;]*)\);", net):
    dec[m.group(2)] = (m.group(1), dict(re.findall(r"\.(\w+)\((\w+)\)", m.group(3))))
icsrc = dict((o, i) for i, o in re.findall(r"ICBUF #\(\.D\(\d+\)\) ic_\d+ \(\.I\((\w+)\), \.O\((\w+)\)\);", net))
bel = lambda cn: cells[cn]["attributes"].get("NEXTPNR_BEL")

def sink_wire(cn, pin):
    """the decoded wire entering json cell cn's physical pin, and whether its ICBUF's source is the net's driver"""
    c = site2c.get(bel(cn))
    if c is None or c not in dec:
        return None, "nodec"
    w = dec[c][1].get(pin)
    if w is None:
        return None, "nopin"
    b = cells[cn]["connections"][pin][0]
    d = drv.get(b)
    ok = "unchecked"
    if d is not None:
        dc = site2c.get(bel(d[0]))
        dw = dec.get(dc, (None, {}))[1].get(d[1]) if dc else None
        s = icsrc.get(w)
        ok = "ok" if (dw is not None and s == dw) else "src-mismatch(%s vs %s)" % (s, dw)
    return w, ok

def vec(base, n=None):
    """json bits of vector `base` (the flattened json keeps a vector either whole or bit by bit as base[i])"""
    if base in bits:
        return bits[base]
    out, i = [], 0
    while (n is None or i < n) and f"{base}[{i}]" in bits:
        out.append(bits[f"{base}[{i}]"][0]); i += 1
    return out or None

def netbits(expr):
    """the json bits of a kernel-level connection expression: NET, NET[i], NET[hi:lo] or a literal (no bits)"""
    e = expr.strip()
    m = re.match(r"^(\w+)(?:\[(\d+)(?::(\d+))?\])?$", e)
    if not m:
        return None
    b = vec("bridge_i.udut." + m.group(1))
    if b is None:
        return None
    if m.group(2) is None:
        return b
    hi = int(m.group(2)); lo = int(m.group(3)) if m.group(3) is not None else hi
    return b[lo:hi + 1]

def resolve(P, lname):
    """(req_in bit, [data_in bits]) of storage stage P: the instance's own connections for a bd_link / a pipe's stage 0,
    the pipe's internal r[k] / dat[W*k +: W] (json NAME.many.r / .dat) for stage k > 0"""
    c = conn[lname]
    m = re.search(r"\.many\.stage\[(\d+)\]\.u$", P)
    k = int(m.group(1)) if m else 0
    if k == 0:
        r = netbits(c.get("req_in", "")); d = netbits(c.get("data_in", "")) or []
        return (r[0] if r else None), d
    w = W.get(lname, 1)
    one = lambda n: bits[n][0] if n in bits else None
    base = "bridge_i.udut.%s.many" % lname
    rk = one(f"{base}.r[{k}]") if f"{base}.r[{k}]" in bits else (bits[f"{base}.r"][k] if f"{base}.r" in bits else None)
    if f"{base}.dat" in bits:
        d = bits[f"{base}.dat"][w * k: w * (k + 1)]
    else:
        d = [one(f"{base}.dat[{i}]") for i in range(w * k, w * (k + 1)) if f"{base}.dat[{i}]" in bits]
    return rk, d

stages = defaultdict(list)
for cn in cells:
    m = re.match(r"(bridge_i\.udut\.(\w+?)(?:\.(?:one|many\.stage\[\d+\])\.u)?)\.(ctl|lat)\.", cn)
    if m:
        stages[m.group(1)].append(cn)
names = {n for _, n, _ in inst}
CONSTB = {b for n in ("$PACKER_VCC_NET", "$PACKER_GND_NET") for b in bits.get(n, [])}
RSTB = set(bits.get("bridge_i.ctrl_rst", []))
dinit = {}
for m in re.finditer(r"SLICE_LUTX #\(\.INIT\(64'h([0-9a-f]+)\)[^;]*?\) (c_\d+) \(", net):
    dinit[m.group(2)] = int(m.group(1), 16)

def out_bits(cn):
    c = cells[cn]
    return {b for p, d in c.get("port_directions", {}).items() if d == "output" for b in c["connections"].get(p, [])}

def lut_eval(cn, ones, opin):
    """the DECODED LUT of json cell cn (its physical INIT) with physical pins `ones` high, every other pin low but A6 (a
    fractured LUT5 / a LUT6 whose A6 the packer tied to VCC reads it high)"""
    c = site2c.get(bel(cn)); init = dinit.get(c)
    if init is None:
        return None
    idx = sum(1 << (int(p[1]) - 1) for p in ones)
    a6 = cells[cn]["connections"].get("A6", [None])[0]
    if a6 in bits.get("$PACKER_VCC_NET", []) or opin == "O5":
        idx |= 32
    if opin == "O5":
        idx &= 31
    return (init >> idx) & 1

mons, report, bad = [], [], 0
for P in sorted(stages):
    lname = P.split(".")[2]
    if lname not in names:
        continue
    ctl6 = [cn for cn in stages[P] if ".ctl." in cn and "O6" in cells[cn]["connections"]]
    ctl5 = [cn for cn in stages[P] if ".ctl." in cn and "O5" in cells[cn]["connections"]]
    lats = [cn for cn in stages[P] if ".lat." in cn]
    if len(ctl6) != 1 or len(ctl5) != 1:
        report.append(f"NOCTL {P} {len(ctl6)} {len(ctl5)}"); bad += 1; continue
    c6, c5 = ctl6[0], ctl5[0]
    bit_c = cells[c6]["connections"]["O6"][0]; bit_h = cells[c5]["connections"]["O5"][0]
    cand = [(p, b[0]) for p, b in cells[c6]["connections"].items() if p.startswith("A") and b and isinstance(b[0], int)
            and b[0] not in CONSTB and b[0] not in RSTB and b[0] != bit_h]
    reqs = [(p, b) for p, b in cand if lut_eval(c6, [p], "O6") == 1]
    if len(cand) != 2 or len(reqs) != 1:
        report.append(f"AMBIGREQ {P} cand={cand} req={reqs}"); bad += 1; continue
    rq = reqs[0][1]
    rw, dw, chk = set(), {}, []
    for cn in (c6, c5):
        for pin, bb in cells[cn]["connections"].items():
            if pin.startswith("A") and bb and bb[0] == rq:
                w, ok = sink_wire(cn, pin); chk.append(ok)
                if w: rw.add(w)
    lat_out = set().union(*[out_bits(cn) for cn in lats]) if lats else set()
    ew = set()   # the latch enable (= c, transparent while high) at every latch LUT's pin
    for cn in lats:
        for pin, bb in cells[cn]["connections"].items():
            if pin.startswith("A") and bb and bb[0] == bit_c:
                w, ok = sink_wire(cn, pin); chk.append(ok)
                if w: ew.add(w)
    for cn in lats:
        for pin, bb in cells[cn]["connections"].items():
            if not pin.startswith("A") or not bb or not isinstance(bb[0], int):
                continue
            b = bb[0]
            if b in CONSTB or b == bit_c or b in lat_out:
                continue
            w, ok = sink_wire(cn, pin); chk.append(ok)
            if w: dw[w] = b
    nbits = len(set(dw.values()))
    flag = "" if all(c == "ok" for c in chk) else " CHECK:" + ",".join(sorted(set(c for c in chk if c != "ok")))
    if not rw:
        report.append(f"INCOMPLETE {P} req_wires=0{flag}"); bad += 1; continue
    if not dw:
        report.append(f"REQONLY {P} (no live data bit)"); continue
    mons.append((P[len("bridge_i.udut."):], sorted(rw), sorted(dw), sorted(ew)))
    report.append(f"stage {P[len('bridge_i.udut.'):]} req_wires={len(rw)} data_bits={nbits} data_wires={len(dw)}{flag}")

L = ["`timescale 1ps/1ps", "module audit_linkmon;"]
for i, (name, rws, dws, ews) in enumerate(mons):
    req = " | ".join(f"tb_ps.dut.{w}" for w in rws)
    # the enable seen by the EARLIEST latch pin to open (an OR of the pins): data must be settled when it opens and stay
    # settled while it is open; a change while every enable pin is low cannot pass the latch
    en = " | ".join(f"tb_ps.dut.{w}" for w in ews) if ews else "1'b0"
    L += [f"  // {name}: req {' '.join(rws)}; data {' '.join(dws)}; en {' '.join(ews)}",
          f"  realtime te{i} = 0, me{i} = 1e12, lo{i} = 0; integer ne{i} = 0, no{i} = 0; wire en{i} = {en};",
          f"  always @(posedge en{i}) begin ne{i} = ne{i} + 1; te{i} = $realtime; if ($realtime - td{i} < me{i} && $realtime > 0) begin me{i} = $realtime - td{i}; "
          f"$display(\"LINKMON ENMIN {name} %0t %0d\", me{i}, ne{i}); end end",
          f"  realtime td{i} = 0, tr{i} = 0, mn{i} = 1e12; integer nr{i} = 0, nl{i} = 0, nx{i} = 0; wire rq{i} = {req};",
          f"  realtime lm{i} = 0; task chg{i}; begin td{i} = $realtime; "
          f"if (en{i} === 1'b1 && ne{i} > 0) begin no{i} = no{i} + 1; if ($realtime - te{i} > lo{i}) begin lo{i} = $realtime - te{i}; $display(\"LINKMON OPEN {name} %0t %0d\", lo{i}, ne{i}); end "
          f"if (no{i} == 1 || no{i} == 10 || no{i} == 100 || no{i} == 1000 || no{i} == 10000) $display(\"LINKMON OPENN {name} %0d\", no{i}); end "
          f"if (rq{i} === 1'b1 && nr{i} > 0) begin nl{i} = nl{i} + 1; "
          f"if ($realtime - tr{i} > lm{i}) begin lm{i} = $realtime - tr{i}; $display(\"LINKMON LATE {name} %0t %0d\", lm{i}, nr{i}); end "
          f"if (nl{i} == 1 || nl{i} == 10 || nl{i} == 100 || nl{i} == 1000 || nl{i} == 10000) $display(\"LINKMON LATEN {name} %0d\", nl{i}); end end endtask",
          f"  always @(posedge rq{i}) begin nr{i} = nr{i} + 1; tr{i} = $realtime; if ($realtime - td{i} < mn{i} && $realtime > 0) begin mn{i} = $realtime - td{i}; "
          f"$display(\"LINKMON MIN {name} %0t %0d\", mn{i}, nr{i}); end end"]
    for k, w in enumerate(dws):       # a 0 <-> 1 change counts; a change to or from x / z is counted apart (XCHG)
        L += [f"  reg p{i}_{k} = 1'bx; always @(tb_ps.dut.{w}) begin "
              f"if (p{i}_{k} !== 1'bx && p{i}_{k} !== 1'bz && tb_ps.dut.{w} !== 1'bx && tb_ps.dut.{w} !== 1'bz) chg{i}; "
              f"else if ($realtime > 0 && p{i}_{k} !== 1'bx) begin nx{i} = nx{i} + 1; if (nx{i} <= 3) $display(\"LINKMON XCHG {name} {w} %b->%b at %0t\", p{i}_{k}, tb_ps.dut.{w}, $realtime); end "
              f"p{i}_{k} = tb_ps.dut.{w}; end"]
L += ["endmodule"]
open(out, "w").write("\n".join(L) + "\n")
print("\n".join(report))
print(f"MONITORED {len(mons)} storage stages of {len(names)} bd_link / bd_pipe instances; {bad} incomplete")
