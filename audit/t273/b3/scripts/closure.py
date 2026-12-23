#!/usr/bin/env python3
"""closure.py ENV ROUTED_JSON AUD_ENDPOINTS_TSV PERIOD -- auditor: which bench flops (by routed-json Q-net name) can reach the
verdict registers through bench registers and harness comb (sync AND async-reset pins followed), which drive kernel cells,
and which of them fail setup at PERIOD in my STA (aud_sta.py's endpoint file)."""
import sys, re, json, os, collections
env, rj, ep, P = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
m = list(json.load(open(rj))["modules"].values())[0]
bel2 = {c["attributes"].get("NEXTPNR_BEL"): cn for cn, c in m["cells"].items() if c["attributes"].get("NEXTPNR_BEL")}
bitn = collections.defaultdict(list)
for n, d in m["netnames"].items():
    for b in d["bits"]: bitn[b].append(n)
names = {}
for ln in open(os.path.join(env, "names.map")):
    if not ln.startswith("#"):
        a, _, b = ln.strip().partition(" "); names[a] = b
cells = {}
for ln in open(os.path.join(env, "netlist_baked.v")):
    mm = re.match(r"^\s+(\w+)\s+(?:#\((.*)\)\s+)?(\S+)\s+\((.*)\);\s*$", ln.rstrip("\n"))
    if mm: cells[mm.group(3)] = (mm.group(1), dict(re.findall(r"\.(\w+)\(([^()]*)\)", mm.group(4))))
OUT = {"SLICE_LUTX": ("O5", "O6"), "SLICE_FFX": ("Q",), "SLICE_LATX": ("Q",), "SELMUX2_1": ("OUT",), "ICBUF": ("O",),
       "CARRY4": ("O0", "O1", "O2", "O3", "CO0", "CO1", "CO2", "CO3"), "BUFGCTRL": ("O",)}
drv = {}
for nm, (t, ps) in cells.items():
    for p, n in ps.items():
        if p in OUT.get(t, ()) or (t not in OUT and n.startswith("n")): drv[n] = nm
def rname(nm):
    rc = bel2.get(names.get(nm)); q = []
    if rc and "Q" in m["cells"][rc]["connections"]:
        for b in m["cells"][rc]["connections"]["Q"]: q += bitn.get(b, [])
    br = [x for x in q if x.startswith("bridge_i.")]
    return (br or q or [rc or nm])[0]
def orig(nm):
    return bel2.get(names.get(nm), "")
kern = lambda nm: orig(nm).startswith("bridge_i.udut.")
ffs = [nm for nm, (t, ps) in cells.items() if t == "SLICE_FFX" and not kern(nm)]
RN = {nm: rname(nm) for nm in ffs}
VRX = re.compile(r"^bridge_i\.(result_hold|hold_valid|o_data_capture|runs_done|bench_done|mismatch_sticky|hold_fallback|sig|cycles|"
                 r"mem_rd|mem_count|mem_timeout|mem_refused|mem_busy|op0)(\[\d+\])?$")
vff = {nm for nm in ffs if VRX.match(RN[nm])}
def srcff(nets):
    out, seen, st = set(), set(), list(nets)
    while st:
        n = st.pop()
        if n in seen or n not in drv: continue
        seen.add(n); c = drv[n]; t, ps = cells[c]
        if t == "SLICE_FFX":
            if not kern(c): out.add(c)
        elif t in ("ICBUF",): st.append(ps["I"])
        elif t in ("SLICE_LUTX", "SELMUX2_1", "CARRY4") and not kern(c):
            st.extend(v for k, v in ps.items() if k not in OUT[t])
    return out
clos, todo = set(vff), list(vff)
while todo:
    f = todo.pop()
    for g in srcff([cells[f][1][p] for p in ("D", "CE", "SR") if p in cells[f][1]]):
        if g not in clos: clos.add(g); todo.append(g)
kin = srcff([v for nm, (t, ps) in cells.items() if kern(nm) for k, v in ps.items() if k not in OUT.get(t, ())])
fail = set()
for l in open(ep):
    if l.startswith("#"): continue
    x = l.rstrip("\n").split("\t")
    if x[0] == "FF" and x[2] != "SRasync" and len(x) > 11 and x[11] == "-" and x[6] != "None" and int(x[6]) > P: fail.add(x[1])
g = collections.Counter(re.sub(r"\[\d+\]", "", RN[f]) for f in vff)
print("verdict registers %d %s" % (len(vff), dict(sorted(g.items()))))
print("bench flops reaching them (sync + async-SR pins, through bench regs) %d; failing at %d: %d %s" % (
    len(clos), P, len(fail & clos), sorted(RN[f] for f in fail & clos)))
print("bench flops driving kernel cells %d; failing: %d %s" % (len(kin), len(fail & kin), sorted(RN[f] for f in fail & kin)))
print("all failing FFs at %d: %d %s" % (P, len(fail), sorted(RN[f] for f in fail)))
