#!/usr/bin/env python3
"""sdfu_diff.py ROUTE A_DIR B_DIR -- land341b (sdf_unescape part, check d): A's and B's xray.sdf and f2n/fasm.sdf (test_sdf_unescape.py
outputs) differ only on arcs of / into cells whose nextpnr name holds a backslash (by name in xray.sdf, by BEL in fasm.sdf)."""
import difflib, glob, json, os, re, sys
RT, A, B = sys.argv[1:4]
unesc = lambda s: re.sub(r"\\(.)", r"\1", s)
J = glob.glob(RT + "/hw/*_bench_gen_routed.json")[0]
cells = {cn: c for m in json.load(open(J))["modules"].values() for cn, c in m["cells"].items()}
BS = {cn for cn in cells if "\\" in cn}
BEL = {cells[c].get("attributes", {}).get("NEXTPNR_BEL", "") for c in BS} - {""}
SITES_BEL = BEL
def blocks(f, key):
    """(instance key, line) for every arc line, instance = the enclosing CELL's INSTANCE."""
    out, inst = [], None
    for ln in open(f):
        m = re.search(r"\(INSTANCE\s+(\S*?)\)", ln)
        if m: inst = key(m.group(1)); continue
        if "(IOPATH" in ln or "(INTERCONNECT" in ln or "(SETUP" in ln or "(HOLD" in ln or "(WIDTH" in ln:
            out.append((inst, ln.strip()))
    return out
def touches_x(inst, ln):
    if inst in BS: return True
    if ln.startswith("(INTERCONNECT"):
        t = ln.split()
        return unesc(t[1].rsplit("/", 1)[0]) in BS or unesc(t[2].rsplit("/", 1)[0]) in BS
    return False
def touches_f(inst, ln):
    if inst in SITES_BEL: return True
    if ln.startswith("(INTERCONNECT"):
        t = ln.split()
        return any(x.rsplit("/", 1)[0] in SITES_BEL for x in (t[1], t[2]))
    return False
ok = True
for name, key, touch in (("xray.sdf", unesc, touches_x), ("f2n/fasm.sdf", lambda s: s, touches_f)):
    a, b = blocks(os.path.join(A, name), key), blocks(os.path.join(B, name), key)
    sa, sb = set(a), set(b)
    only = [x for x in a if x not in sb] + [x for x in b if x not in sa]
    bad = [x for x in only if not touch(*x)]
    print("%-13s lines A %d B %d, differing %d, of them NOT on a backslash cell %d" % (name, len(a), len(b), len(only), len(bad)))
    for x in bad[:5]: print("   ", x[0], x[1][:160])
    ok &= not bad
print("DIFF-ONLY-ON-BACKSLASH-CELLS" if ok else "OTHER LINES DIFFER"); sys.exit(0 if ok else 1)
