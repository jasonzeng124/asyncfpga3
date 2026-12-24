"""Kleene (ternary) masking check of a yosys-synthesized bdc_muxn: z_data[b] with s = k held and only in_k_data[b] held
(every other input X) must equal in_k_data[b]; the decode feeding each join must be 0 with s = k' != k and ctl_req X,
and 0 with ctl_req = 0 and s X; the request OR: one leg X, the others 0 -> z_req X (no stuck), and each leg's cone into
z_req must be fanout-free (single path: no dynamic hazard on a single-input change)."""
import json, sys, itertools
X = 'X'
def kl_lut(init, ins):
    vals = set()
    xs = [i for i, v in enumerate(ins) if v == X]
    base = sum((1 << i) for i, v in enumerate(ins) if v == 1)
    for combo in itertools.product((0, 1), repeat=len(xs)):
        a = base + sum((1 << xs[j]) for j, c in enumerate(combo) if c)
        vals.add((init >> a) & 1)
        if len(vals) > 1:
            return X
    return vals.pop()
def kl_mux(s, i0, i1):
    if s == 0: return i0
    if s == 1: return i1
    return i0 if (i0 == i1 and i0 != X) else X
def load(path):
    d = json.load(open(path))
    (name, m), = [(k, v) for k, v in d["modules"].items() if k.startswith("bdc_muxn")]
    return name, m
def evaluate(m, fixed):
    val = dict(fixed)
    def g(b):
        if b in ("0", "1"): return int(b)
        return val.get(b, X)
    cells = list(m["cells"].items())
    for _ in range(200):
        ch = False
        for cn, c in cells:
            t, con, p = c["type"], c["connections"], c.get("parameters", {})
            if t.startswith("LUT") and t != "LUT6_2":
                k = int(t[3:]); init = int(p["INIT"], 2)
                o = kl_lut(init, [g(con["I%d" % i][0]) for i in range(k)]); ob = con["O"][0]
            elif t in ("MUXF7", "MUXF8"):
                o = kl_mux(g(con["S"][0]), g(con["I0"][0]), g(con["I1"][0])); ob = con["O"][0]
            elif t.startswith("$scopeinfo"):
                continue
            elif t in ("IBUF", "OBUF", "BUFG"):
                o = g(con["I"][0]); ob = con["O"][0]
            else:
                raise SystemExit("unhandled cell type %s (%s)" % (t, cn))
            if ob in fixed: continue
            if val.get(ob, X) != o:
                val[ob] = o; ch = True
        if not ch: break
    return val
def main(path):
    name, m = load(path)
    ports = m["ports"]
    n = max(int(p[2:p.index("_")]) for p in ports if p.startswith("in") and p.endswith("_req")) + 1
    sb = ports["s"]["bits"]; zb = ports["z_data"]["bits"]
    allin = [b for p, v in ports.items() if v["direction"] == "input" for b in v["bits"]]
    fails = 0; checks = 0
    for k in range(n):
        sv = {b: (k >> i) & 1 for i, b in enumerate(sb)}
        for bi, zbit in enumerate(zb):
            for v in (0, 1):
                fx = {b: X for b in allin}; fx.update(sv); fx[ports["in%d_data" % k]["bits"][bi]] = v
                fx[ports["rst"]["bits"][0]] = 0
                out = evaluate(m, fx).get(zbit, X)
                checks += 1
                if out != v:
                    fails += 1
                    if fails <= 5: print("  FAIL data k=%d bit=%d v=%d -> %s" % (k, bi, v, out))
    # decode: the net on each join's b input. Joins are bd_c2 LUT6s named uj<k>.u (flattened: 'uj<k>.u' or similar)
    import re
    jcells = {cn: c for cn, c in m["cells"].items() if re.match(r"uj\d+\.u$", cn)}
    dec_fail = 0
    for cn, c in sorted(jcells.items()):
        k = int(cn.split(".")[0][2:])
        con = c["connections"]
        # bd_c2 pin map: find the pin not driven by a port req / not feedback / not rst: the decode net
        ins = {pn: con[pn][0] for pn in con if pn.startswith("I")}
        reqb = ports["in%d_req" % k]["bits"][0]; rstb = ports["rst"]["bits"][0]; ob = con["O"][0]
        dnets = [con["I1"][0]]   # bd_c2: I0 a = in_k_req, I1 b = sel[k], I2 q, I3 rst
        for kp in range(2 ** len(sb)):
            for ctl in ((X, kp != k), (0, True)):
                fx = {b: X for b in allin}; fx[rstb] = 0
                cb = ports["ctl_req"]["bits"][0]; fx[cb] = ctl[0]
                if ctl[0] == X:
                    if kp == k: continue
                    fx.update({b: (kp >> i) & 1 for i, b in enumerate(sb)})
                vals = evaluate(m, fx)
                for dn in dnets:
                    if vals.get(dn, X) != 0:
                        dec_fail += 1
                        if dec_fail <= 5: print("  FAIL decode k=%d s=%s ctl=%s net %s -> %s" % (k, kp if ctl[0] == X else 'X', ctl[0], dn, vals.get(dn, X)))
                if ctl[0] == 0: break
    print("%s: N=%d W=%d data checks %d fails %d; decode joins %d fails %d; cells %s" % (
        name, n, len(zb), checks, fails, len(jcells), dec_fail,
        sorted(set(c["type"] for c in m["cells"].values()))))
    return fails, dec_fail

def or_check(path):
    """z_req = |r: the leg tails' cone into z_req. Kleene: all 0 -> 0, one leg 1 -> 1, one leg X -> X; and each tail has
    exactly one path to z_req (fanout-free: a single-input change cannot reconverge)."""
    import re, collections
    name, m = load(path)
    ports = m["ports"]
    zr = ports["z_req"]["bits"][0]
    tails = {}
    for cn, c in m["cells"].items():
        mm = re.match(r"uleg(\d+)\.udly\.chain\.g\[(\d+)\]\.u$", cn)
        if mm:
            k, i = int(mm.group(1)), int(mm.group(2))
            if k not in tails or i > tails[k][0]:
                tails[k] = (i, c["connections"]["O"][0])
    drv = collections.defaultdict(list)          # net -> cells reading it
    for cn, c in m["cells"].items():
        if c["type"].startswith("$scopeinfo"): continue
        for pn, bits in c["connections"].items():
            if pn.startswith("I") or pn == "S":
                for b in bits: drv[b].append(c["connections"].get("O", [None])[0])
    def paths(net, seen=()):
        if net == zr: return 1
        tot = 0
        for o in drv.get(net, ()):
            if o is not None and o not in seen:
                tot += paths(o, seen + (net,))
        return tot
    bad = 0
    tl = {k: v[1] for k, v in tails.items()}
    for k, t in sorted(tl.items()):
        np_ = paths(t)
        res = []
        for v in (0, 1, X):
            fx = {b: X for p, vv in ports.items() if vv["direction"] == "input" for b in vv["bits"]}
            fx.update({tt: 0 for tt in tl.values()}); fx[t] = v
            res.append(evaluate(m, fx).get(zr, X))
        ok = (np_ == 1 and res == [0, 1, X])
        bad += not ok
        if not ok: print("  FAIL or leg %d: paths %d kleene %s" % (k, np_, res))
    print("%s: request OR over %d legs: %d bad" % (name, len(tl), bad))


def make_negs(path, outdir):
    """Two negative controls on a W=1 bdc_muxn3: NEG1 one INIT bit flipped (s = 0 then reads in1); NEG2 the same mux
    function with a reconvergent XOR decomposition (t = in0 ^ in1, z = s==0 ? t ^ in1 : ...): a function-level check
    passes it, the ternary check must not."""
    import copy, os
    d = json.load(open(path))
    (mn, m), = [(k, v) for k, v in d['modules'].items() if k.startswith('bdc_muxn')]
    zb = m['ports']['z_data']['bits'][0]
    ob = [c for c in m['cells'].values() if c['type'] == 'OBUF' and c['connections']['O'][0] == zb][0]
    zin = ob['connections']['I'][0]
    (dn, dc), = [(cn, c) for cn, c in m['cells'].items() if c['type'].startswith('LUT') and c['connections']['O'][0] == zin]
    con = dc['connections']
    ib = {c['connections']['O'][0]: c['connections']['I'][0] for c in m['cells'].values() if c['type'] == 'IBUF'}
    portof = {b: (p, i) for p, v in m['ports'].items() for i, b in enumerate(v['bits'])}
    role_of = {portof.get(ib.get(con[pn][0], con[pn][0])): pn for pn in con if pn.startswith('I')}
    d1 = copy.deepcopy(d); c1 = [v for k, v in d1['modules'].items() if k.startswith('bdc_muxn')][0]['cells'][dn]
    init = list(c1['parameters']['INIT']); L = len(init)
    addr = 1 << int(role_of[('in1_data', 0)][1:])
    init[L - 1 - addr] = '1' if init[L - 1 - addr] == '0' else '0'
    c1['parameters']['INIT'] = ''.join(init)
    json.dump(d1, open(os.path.join(outdir, 'neg1_flip.json'), 'w'))
    d2 = copy.deepcopy(d); m2 = [v for k, v in d2['modules'].items() if k.startswith('bdc_muxn')][0]
    I = {r: con[pn][0] for r, pn in role_of.items()}
    tnet = 999999
    m2['cells']['neg_xor'] = {'type': 'LUT2', 'parameters': {'INIT': '0110'},
                              'connections': {'I0': [I[('in0_data', 0)]], 'I1': [I[('in1_data', 0)]], 'O': [tnet]}}
    bits = []
    for a in range(32):
        t, i1, i2, s0, s1 = [(a >> j) & 1 for j in range(5)]
        sv = s0 | (s1 << 1)
        bits.append((t ^ i1) if sv in (0, 3) else (i1 if sv == 1 else i2))
    m2['cells'][dn]['parameters']['INIT'] = ''.join(str(b) for b in reversed(bits))
    m2['cells'][dn]['connections'] = {'I0': [tnet], 'I1': [I[('in1_data', 0)]], 'I2': [I[('in2_data', 0)]],
                                      'I3': [I[('s', 0)]], 'I4': [I[('s', 1)]], 'O': [zin]}
    json.dump(d2, open(os.path.join(outdir, 'neg2_xor.json'), 'w'))
    return [os.path.join(outdir, 'neg1_flip.json'), os.path.join(outdir, 'neg2_xor.json')]

if __name__ == "__main__":
    if sys.argv[1] == "--or":
        for p in sys.argv[2:]:
            or_check(p)
    elif sys.argv[1] == "--neg":
        for p in make_negs(sys.argv[2], sys.argv[3]):
            f, _ = main(p)
            print("NEG %s: %s" % (p.split("/")[-1], "caught" if f else "MISSED"))
    else:
        for p in sys.argv[1:]:
            main(p)
