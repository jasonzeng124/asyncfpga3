#!/usr/bin/env python3
"""scale.py XRAY_IN XRAY_OUT FACTOR [REGEX] -- the NEG's SDF: every IOPATH of a cell whose instance matches REGEX and
every INTERCONNECT into such a cell has all four values (FAST_MIN:SLOW_MIN:SLOW_MAX triple(s) and the "/* FAST_MAX n */"
comment) multiplied by FACTOR (rounded to the ps). Default REGEX: the port-A uco chain elements
'\\.umem[0-9]+\\.uco\\.chain\\.g\\[\\d+\\]\\.u$' (escapes in SDF names removed before matching). Everything else copied.
Prints the arc counts and the sums (per corner value) before / after, per RAM (umem<k> of <controller>)."""
import collections, re, sys
src, out, f = sys.argv[1], sys.argv[2], float(sys.argv[3])
rx = re.compile(sys.argv[4] if len(sys.argv) > 4 else r'\.umem[0-9]+\.uco\.chain\.g\[\d+\]\.u$')
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")
RE_INST = re.compile(r"\(INSTANCE\s+([^)]*)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)")
inst = None; n = collections.Counter(); s0 = collections.defaultdict(lambda: [0, 0, 0, 0]); s1 = collections.defaultdict(lambda: [0, 0, 0, 0])
def key(name):
    m = re.search(r'([A-Za-z0-9_]+)\.(umem[0-9]+)\.', name); return "%s.%s" % (m.group(1), m.group(2)) if m else "?"
def sc(ln, k):
    tris = RE_TRI.findall(ln)
    fm = RE_FMAX.search(ln)
    v0 = [int(x) for x in tris[0]] + [int(fm.group(1)) if fm else int(tris[0][0])]
    ln = RE_TRI.sub(lambda m: "(%d:%d:%d)" % tuple(round(int(x) * f) for x in m.groups()), ln)
    if fm:
        ln = RE_FMAX.sub(lambda m: "/* FAST_MAX %d */" % round(int(m.group(1)) * f), ln)
    v1 = [round(x * f) for x in v0]
    for i in range(4):
        s0[k][i] += v0[i]; s1[k][i] += v1[i]
    return ln
with open(out, "w") as fo:
    for ln in open(src):
        mi = RE_INST.search(ln)
        if mi:
            inst = mi.group(1).strip().replace("\\", "")
        if "(IOPATH" in ln and inst and rx.search(inst) and RE_TRI.search(ln):
            ln = sc(ln, key(inst)); n["IOPATH"] += 1
        else:
            mc = RE_IC.search(ln)
            if mc and RE_TRI.search(ln):
                dst = mc.group(2).replace("\\", "").rsplit("/", 1)[0]
                if rx.search(dst):
                    ln = sc(ln, key(dst)); n["INTERCONNECT"] += 1
        fo.write(ln)
print("scale.py: factor %.4f: %d IOPATH, %d INTERCONNECT arcs scaled" % (f, n["IOPATH"], n["INTERCONNECT"]))
print("  per RAM: sum of the scaled arcs FAST_MIN / SLOW_MIN / SLOW_MAX / FAST_MAX, before -> after (ps)")
for k in sorted(s0):
    print("  %-32s %s -> %s" % (k, "/".join(map(str, s0[k])), "/".join(map(str, s1[k]))))
if not n["IOPATH"] or not n["INTERCONNECT"]:
    sys.exit("scale.py: nothing matched")
