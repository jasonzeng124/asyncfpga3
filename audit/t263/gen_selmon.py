#!/usr/bin/env python3
"""T263: the audit's own select monitor for a bits-decoded GLS netlist (bench_gate.sh's env: netlist_baked.v, names.map),
for EVERY bd_steer, bd_mux and bdc_muxnN of the kernel.  Logical cells come from nextpnr's routed json (cell name ->
BEL), BEL -> decoded cell c_NNNNNN from names.map, and each decoded LUT's role pins from its OWN physical INIT: its live
pins (constant-tied ones fixed) are matched against the cell's logical function (bd_steer O5 = req & ~s, O6 = req & s;
bd_mux uj0 / uj1 = cells/rtl/bd_mux.v's INIT AE08 / EA80 over x, ctl, s, feedback, rst), by trying every assignment.
The monitor watches the wires that enter each LUT (after the routed interconnect, the ICBUF outputs):
  SELMON RISK <cell> <role>: s changed while the gating request (steer: req = its join; mux: ctl_req) is high at that LUT;
  SELMON MIN <cell>: a new least time s had been stable when the gating request rose (ps), with the rise count.
usage: gen_selmon.py ROUTED_JSON BENCH_V ENVDIR OUT_V > summary"""
import itertools, json, re, sys

rj, bench, env, out = sys.argv[1:5]
src = open(bench).read()
steers = re.findall(r"\bbd_steer\s+(\w+)\s*\(", src)
muxes = re.findall(r"\bbd_mux\s*#\([^;]*?\)\s*(\w+)\s*\(", src)
muxn = re.findall(r"\bbdc_muxn\d+_\d+\s*#\([^;]*?\)\s*(\w+)\s*\(", src)
j = json.load(open(rj))
cells = j["modules"]["top"]["cells"]
bel = {n: c["attributes"].get("NEXTPNR_BEL") for n, c in cells.items()}
site2c = {}
for l in open(f"{env}/names.map"):
    p = l.split()
    if len(p) == 2 and p[0].startswith("c_"):
        site2c[p[1]] = p[0]
net = open(f"{env}/netlist_baked.v").read()
icsrc = dict((o, i) for i, o in re.findall(r"ICBUF #\(\.D\(\d+\)\) ic_\d+ \(\.I\((\w+)\), \.O\((\w+)\)\);", net))
lut = {}
for m in re.finditer(r"SLICE_LUTX #\(\.INIT\(64'h([0-9a-f]+)\)[^)]*?(?:\)[^;]*?)?\) (c_\d+) \(([^;]*)\);", net):
    pins = dict(re.findall(r"\.(\w+)\((\w+)\)", m.group(3)))
    lut[m.group(2)] = (int(m.group(1), 16), pins)
CONST = {}
for l in open(f"{env}/names.map"):          # ic_NNNNNN INTERCONNECT $GND/Y -> SITE/BEL/Ak : that pin's wire is tied
    p = l.split()
    if len(p) >= 5 and p[1] == "INTERCONNECT" and p[2] in ("$GND/Y", "$VCC/Y"):
        CONST[p[0]] = 0 if p[2] == "$GND/Y" else 1
wire_ic = dict((o, ic) for ic, o in re.findall(r"ICBUF #\(\.D\(\d+\)\) (ic_\d+) \(\.I\(\w+\), \.O\((\w+)\)\);", net))


def live(c, out_pin):
    init, pins = lut[c]
    a = {k: pins.get(f"A{k}") for k in range(1, 7)}
    const = {k: CONST.get(wire_ic.get(w)) for k, w in a.items()}
    if out_pin == "O5":
        const[6] = const.get(6) if const.get(6) is not None else 1   # O5 ignores A6 (fractured: A6 high)
    lv = [k for k in range(1, 7) if const[k] is None and a[k] is not None]
    return init, a, const, lv


def fn(init, const, lv, vals, out_pin):
    idx = 0
    for k in range(1, 7):
        b = vals[lv.index(k)] if k in lv else (const[k] or 0)
        idx |= b << (k - 1)
    if out_pin == "O5":
        idx &= 31
    return (init >> idx) & 1


def match(c, out_pin, names, logical):
    """every assignment of the logical inputs `names` to the LIVE pins (all live pins used) with fn == logical"""
    init, a, const, lv = live(c, out_pin)
    if len(lv) != len(names):
        return [], lv
    sols = []
    for perm in itertools.permutations(lv):
        ok = True
        for vals in itertools.product((0, 1), repeat=len(lv)):
            v = {names[i]: vals[lv.index(perm[i])] for i in range(len(names))}
            if fn(init, const, lv, vals, out_pin) != logical(v):
                ok = False; break
        if ok:
            sols.append({names[i]: a[perm[i]] for i in range(len(names))})
    return sols, lv


def mux_logical(tab):
    def f(v):
        if v["rst"]:
            return 0
        i = v["fb"] * 8 + v["s"] * 4 + v["ctl"] * 2 + v["x"]
        return (tab >> i) & 1
    return f


mons, report, known = [], [], {}
for s in steers:
    for part, op, lg in (("u$LUT5", "O5", lambda v: v["req"] & (1 - v["s"])), ("u$LUT6", "O6", lambda v: v["req"] & v["s"])):
        b = bel.get(f"bridge_i.udut.{s}.{part}")
        c = site2c.get(b)
        if c is None or c not in lut:
            report.append(f"MISSING steer {s} {part} bel {b}"); continue
        sols, lv = match(c, op, ["req", "s"], lg)
        if len(sols) > 1 and s in known:      # O6 = req & s is symmetric: take the pins fed by O5's req / s nets
            sols = [d for d in sols if (icsrc.get(d["req"]), icsrc.get(d["s"])) == known[s]]
        if len(sols) != 1:
            report.append(f"AMBIG steer {s} {part} {c} live A{lv}: {len(sols)} matches"); continue
        mons.append((f"{s}.{op}", "steer", sols[0]["req"], sols[0]["s"]))
        known.setdefault(s, (icsrc.get(sols[0]["req"]), icsrc.get(sols[0]["s"])))
        report.append(f"steer {s} {op} {c}: req {sols[0]['req']} (from {icsrc.get(sols[0]['req'])}) s {sols[0]['s']} (from {icsrc.get(sols[0]['s'])})")
for m_ in muxes:
    for part, tab in (("uj0", 0xAE08), ("uj1", 0xEA80)):
        b = bel.get(f"bridge_i.udut.{m_}.{part}")
        c = site2c.get(b)
        if c is None or c not in lut:
            report.append(f"MISSING mux {m_} {part} bel {b}"); continue
        sols, lv = match(c, "O6", ["x", "ctl", "s", "fb", "rst"], mux_logical(tab))
        if m_ in known:                       # uj1's rise is symmetric in y / ctl / s: take uj0's ctl / s nets
            sols = [d for d in sols if (icsrc.get(d["ctl"]), icsrc.get(d["s"])) == known[m_]]
        ss = {(d["ctl"], d["s"]) for d in sols}
        if len(ss) != 1:
            report.append(f"AMBIG mux {m_} {part} {c} live A{lv}: {len(sols)} matches"); continue
        d = sols[0]
        mons.append((f"{m_}.{part}", "mux", d["ctl"], d["s"]))
        known.setdefault(m_, (icsrc.get(d["ctl"]), icsrc.get(d["s"])))
        report.append(f"mux {m_} {part} {c}: ctl {d['ctl']} (from {icsrc.get(d['ctl'])}) s {d['s']} (from {icsrc.get(d['s'])})")
for m_ in muxn:
    report.append(f"NOT MONITORED bdc_muxn {m_} (its decode is yosys-mapped logic)")

L = ["`timescale 1ps/1ps", "module audit_selmon;"]
for i, (name, kind, g, s) in enumerate(mons):
    L += [f"  // {name} ({kind}): gate {g}, select {s}",
          f"  realtime ts{i} = 0, mn{i} = 1e12; integer nr{i} = 0, nk{i} = 0;",
          f"  always @(tb_ps.dut.{s}) begin ts{i} = $realtime; if (tb_ps.dut.{g} === 1'b1) begin nk{i} = nk{i} + 1; "
          f"if (nk{i} <= 5) $display(\"SELMON RISK {name} {kind} s=%b at %0t gate high\", tb_ps.dut.{s}, $realtime); end end",
          f"  always @(posedge tb_ps.dut.{g}) begin nr{i} = nr{i} + 1; if ($realtime - ts{i} < mn{i}) begin mn{i} = $realtime - ts{i}; "
          f"$display(\"SELMON MIN {name} %0t rise %0d at %0t\", mn{i}, nr{i}, $realtime); end end"]
L += ["endmodule"]
open(out, "w").write("\n".join(L) + "\n")
print("\n".join(report))
print(f"MONITORED {len(mons)} LUTs: {len(steers)} bd_steer, {len(muxes)} bd_mux, {len(muxn)} bdc_muxn (not monitored)")
