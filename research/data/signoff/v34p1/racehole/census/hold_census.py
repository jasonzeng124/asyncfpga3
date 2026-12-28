#!/usr/bin/env python3
"""hold_census.py TREE SDF ROUTED_JSON [LABEL] -- item 3 (helper racehole): hold_fast.py's own parse / clock_tree / earliest
(TREE's research/tools/static/hold_fast.py, imported, unchanged) on one route, and every endpoint class it does not
check: (1) clocked cells' connected input pins with no SETUPHOLD (LUT-RAM / SRL write pins, ...), (2) SR endpoints and
their slack at nextpnr's 100 ps hold vs prjxray's REMOVAL (max -0.248 ns), (3) endpoints with no capture clock / not
reached from a launch, and what drives the unreached ones (walk back to their sources)."""
import collections, json, os, re, sys
T, sdf, rj = sys.argv[1:4]; label = sys.argv[4] if len(sys.argv) > 4 else sdf
sys.path.insert(0, os.path.join(T, "research/tools/static")); sys.path.insert(0, os.path.join(T, "research/tools/suite"))
import hold_fast as H
arcs, clk_arcs, launch, lpin, hold, cpin, ctypes, has_arc = H.parse(sdf)
carr, roots, missing = H.clock_tree(clk_arcs, ctypes, None)
dist, pred, nolclk = H.earliest(arcs, launch, lpin, carr)
un = lambda s: H.unescape(s)
# endpoints by class
cls = collections.Counter(); unreached = []; srs = []
for n, hv in hold.items():
    c = carr.get(cpin[n]); d = dist.get(n); pin = re.sub(r"\d+$", "", n[1])
    if c is None:
        cls["nocap", pin] += 1; continue
    if d is None:
        cls["unreached", pin] += 1; unreached.append(n); continue
    cls["timed", pin] += 1
    if pin == "SR":
        srs.append((d - (c[0] + hv), d - (c[0] - 248.0), hv, n))
print("ROUTE %s: hold endpoints %d; roots %d; clock pins %d" % (label, len(hold), len(roots), len(carr)))
for k in ("timed", "nocap", "unreached"):
    print("  %-9s %s" % (k, ", ".join("%s %d" % (p, v) for (kk, p), v in sorted(cls.items()) if kk == k) or "-"))
# (2) SR at nextpnr's hold (the SDF's value) vs prjxray REMOVAL max -248 ps, 'same' bound (FAST_MIN clocks both sides)
if srs:
    hv = collections.Counter(x[2] for x in srs)
    print("  SR timed %d, SDF hold values %s; worst slack same-bound at SDF hold %.1f ps (%d < 0), at prjxray REMOVAL -248 ps %.1f ps (%d < 0)" % (
        len(srs), dict(hv), min(x[0] for x in srs), sum(1 for x in srs if x[0] < 0), min(x[1] for x in srs), sum(1 for x in srs if x[1] < 0)))
# (3) the unreached endpoints' sources (reverse walk over the same arcs)
rsucc = collections.defaultdict(list)
for s_, d_, w in arcs:
    rsucc[d_].append(s_)
src_cls = collections.Counter(); ex = {}
for n in unreached:
    seen, st, srcs = {n}, [n], set()
    while st:
        u = st.pop()
        if not rsucc.get(u):
            srcs.add(u); continue
        for v in rsucc[u]:
            if v not in seen:
                seen.add(v); st.append(v)
    kinds = set()
    for s in srcs:
        ct = ctypes.get(s[0], "?"); nm = un(s[0])
        if ct in ("PSEUDO_GND", "PSEUDO_VCC") or "$PACKER_" in nm or "PACKER" in nm:
            kinds.add("const")
        elif ct == "PS7_PS7":
            kinds.add("PS7")
        elif s in launch:
            kinds.add("launch-without-clock?")
        else:
            kinds.add("%s/%s" % (ct, re.sub(r"\d+$", "", s[1])))
    k = "+".join(sorted(kinds)) or "none"
    src_cls[k] += 1; ex.setdefault(k, "%s/%s <- %s" % (un(n[0]), n[1], ", ".join(sorted("%s/%s" % (un(s[0]), s[1]) for s in srcs))[:200]))
print("  unreached endpoints by their sources: " + "; ".join("%s %d" % kv for kv in src_cls.most_common()))
for k, v in src_cls.most_common(6):
    print("    e.g. [%s] %s" % (k, ex[k]))
# (1) clocked cells' connected input pins with no SETUPHOLD in the SDF (from the routed JSON)
top = json.load(open(rj))["modules"]["top"]
chk_pins = collections.defaultdict(set)
for (inst, p) in hold:
    chk_pins[un(inst)].add(p)
drv = {}
for name, c in top["cells"].items():
    for p, b in c["connections"].items():
        if c.get("port_directions", {}).get(p) == "output":
            for x in b:
                if not isinstance(x, str):
                    drv[x] = (name, c["type"])
def const_bit(x):
    if isinstance(x, str):
        return True
    d = drv.get(x)
    return d is None or d[1] in ("PSEUDO_GND", "PSEUDO_VCC") or "$PACKER_" in d[0]
nochk = collections.Counter(); lram = collections.Counter(); exn = {}
for name, c in top["cells"].items():
    t = c["type"]; conn = {p: b for p, b in c["connections"].items() if b and not all(const_bit(x) for x in b)}
    dirs = c.get("port_directions", {})
    clocked = [p for p in conn if re.match(r"^(CLK|CK|CLKARDCLK|CLKBWRCLK|WCLK)", p)]
    if t == "SLICE_LUTX":
        extra = [p for p in conn if not re.match(r"^(A\d|O\d)$", p)]
        if extra:
            lram[",".join(sorted(set(re.sub(r"\d+$", "", p) for p in extra)))] += 1
    if not clocked:
        continue
    ins = [p for p in conn if dirs.get(p) == "input" and p not in clocked]
    for p in ins:
        sdfname = name
        if p not in chk_pins.get(sdfname, set()):
            k = (t, re.sub(r"\d+$", "", p)); nochk[k] += 1; exn.setdefault(k, name + "/" + p)
print("  SLICE_LUTX with ports other than A*/O* (LUT-RAM / SRL): %s" % (dict(lram) or "none"))
print("  clocked cells' input pins driven by a non-constant net, with no SETUPHOLD: %s" % (
    "; ".join("%s.%s %d" % (t, p, v) for (t, p), v in sorted(nochk.items())) or "none"))
