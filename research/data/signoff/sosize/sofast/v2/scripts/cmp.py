#!/usr/bin/env python3
"""cmp.py SO_DIR VTX_DIR CORNER [TAG] [STATIC3_OUT] -- rule S (and C) static rows vs the vertex GLS's monitor, one route, one corner.
SO_DIR = so.sh's OUT (CORNER/CORNER.tsv: a, b; CORNER/CORNER/twin/result.json: the S row's terms and legs);
VTX_DIR/TAG/out.txt = capmon.sh's per-stage lines of vtx.sh's run (TAG default v1_CORNER).
Per S row (station st -> link L): static cap / L-open / L-close (binding RAM's terms; a term another RAM may bind lower is
marked '<=' = only an upper bound on the min over RAMs) against GLS CAP CLMIN at st.ucap, ENMIN (or -openmax if OPEN > 0)
at L, CLMIN at L; gap = GLS - static (a) (must be >= 0 for (a) to be a lower bound), and the same with (b) = (a) + credit."""
import csv, json, re, sys
so, vd, c = sys.argv[1], sys.argv[2], sys.argv[3]; tag = sys.argv[4] if len(sys.argv) > 4 and sys.argv[4] else "v1_" + c
s3 = []                                           # (station, clmin, latch-true) per RAM from cap_static3.py's output
if len(sys.argv) > 5:
    for ln in open(sys.argv[5]):
        m = re.search(r"margin (-?\d+) at (\S+)\.ucap\.\S+ \| latch-true (-?\d+)", ln)
        if m: s3.append((m.group(2), int(m.group(1)), int(m.group(3))))
rows = {r["key"]: r for r in csv.DictReader(open("%s/%s/%s.tsv" % (so, c, c)), delimiter="\t")}
cons = json.load(open("%s/%s/%s/twin/result.json" % (so, c, c)))["r"]["cons"]
mon = {}
for ln in open("%s/%s/out.txt" % (vd, tag)):
    m = re.match(r"^\S+ (\S+) (CAP|PLAIN|REGION) (.*)$", ln.strip())
    if m:
        kv = dict(x.split("=", 1) for x in m.group(3).split() if "=" in x)
        mon[m.group(1)] = kv
verd = open("%s/%s/run/gate_env.txt" % (vd, tag)).read().strip().splitlines()[-1][:90]
def num(x):
    if x in (None, "-", ""): return None
    return int(x.split("@")[0])
print("%s %s | GLS %s" % (so.rstrip("/").split("/")[-1], tag, verd))
for k, r in sorted(rows.items()):
    if r["rule"] != "C": continue
    print("  C  %-58s a %6s b %6s (credit %s)" % (k[2:].replace("bridge_i.udut.", ""), r["a_nocrpr"], r["b_crpr"], r["crpr_credit"]))
for k, r in sorted(rows.items()):
    if r["rule"] != "S": continue
    e = cons[k]; a, b = int(r["a_nocrpr"]), int(r["b_crpr"]); cred = b - a
    L = re.search(r"\.(ulink_[A-Za-z0-9_]+)\.", k).group(1)
    st = re.search(r" from bridge_i\.udut\.(\S+) ", e["text"]).group(1)
    parts = {p[0].split(".")[-2]: p[1] for p in e["parts"]}
    bind = min(e["parts"], key=lambda p: p[1])[0].split(".")[-2]
    others = [v for kk, v in parts.items() if kk != bind]
    t = e["terms"]; pt = e.get("parts_terms")
    def term(name):
        if pt:                                    # station_row's per-RAM terms (sofast v2 report field): exact min over RAMs
            vs = [x[1][name] for x in pt if name in x[1]]
            return (min(vs) if vs else None), ""
        v = t.get(name)
        if v is None: return None, ""
        exact = all(o >= v for o in others)       # another RAM's whole row >= this term: this term is the min over RAMs
        return v, "" if exact else "<="
    cm, lm = mon.get(st + "_ucap", {}), mon.get(L, {})
    g_cap = num(cm.get("clmin"))
    lt = [x for x in s3 if x[0] == st]
    ltxt = ("     static vertex model (cap_static3, = GLS CAP CLMIN when exact): clmin %s, latch-true (- D->O - loop + EN->O) %s" % (
        min(x[1] for x in lt), min(x[2] for x in lt))) if lt else None
    g_open = (-num(lm.get("openmax")) if num(lm.get("open")) else num(lm.get("enmin"))) if lm else None
    g_close = num(lm.get("clmin"))
    print("  S  %s -> %s  (a) %d  (b) %d  credit %d  parts %s  binding %s" % (st, L, a, b, cred,
          " ".join("%s:%d" % kv for kv in sorted(parts.items())), bind))
    if ltxt: print(ltxt)
    g_lt = min(x[2] for x in lt) if lt else None   # cap_static3's latch-true at the vertex: S cap's own condition
    for name, g in (("cap", g_cap), ("cap/lt", g_lt), ("L-open", g_open), ("L-close", g_close)):
        v, mark = term("cap" if name == "cap/lt" else name)
        if v is None and g is None: continue
        leg = e["legs"].get("cap" if name == "cap/lt" else name)
        gap_a = None if v is None or g is None else g - v
        gap_b = None if v is None or g is None else g - (v + cred)
        print("     %-7s static(a) %s%-6s (b) %s%-6s  GLS %-6s  GLS-(a) %-6s GLS-(b) %-6s %s legs later/earlier %s" % (
              name, mark, v, mark, None if v is None else v + cred, g, gap_a, gap_b,
              "" if gap_a is None else ("OK" if gap_a >= 0 else "STATIC ABOVE GLS (a)") +
              ("" if gap_b is None or gap_b >= 0 else "; (b) above GLS"), leg))
    if cm: print("     GLS CAP %s_ucap: %s" % (st, " ".join("%s=%s" % (x, cm.get(x)) for x in ("min", "enmin", "clmin", "holdmin", "late", "latemax", "open"))))
    if lm: print("     GLS L %s: %s" % (L, " ".join("%s=%s" % (x, lm.get(x)) for x in ("min", "enmin", "clmin", "holdmin", "late", "latemax", "open", "openmax"))))
