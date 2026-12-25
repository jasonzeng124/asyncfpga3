#!/usr/bin/env python3
"""neg_route_fprime.py IN_SDF IN_JSON OUT_DIR -- the planted F' violation on a real route (polf's if_loop_3 s1 r1 route,
evidence/if3_r1, xray.sdf md5 14e12a9b): +20000 ps on the FASTRISE line ulink_n10.many.stage[1].u.uack's chain wire
g[0]/O6 -> g[1]/A6 (every corner).  g[1]'s chain input then rises ~20 ns after its tap fires: the line is NOT filled when
its input can fall again, so rule F' must FAIL that line at both corners (HEAD has no such rule and nothing else sees it)."""
import sys, re, os
isdf, ijson, out = sys.argv[1:4]
os.makedirs(out, exist_ok=True)
pat = re.compile(r"\(INTERCONNECT bridge_i\.udut\.ulink_n10\.many\.stage\\\[1\\\]\.u\.uack\.chain\.g\\\[0\\\]\.u/O6 "
                 r"bridge_i\.udut\.ulink_n10\.many\.stage\\\[1\\\]\.u\.uack\.chain\.g\\\[1\\\]\.u/A\d ")
n = 0
with open(os.path.join(out, "xray.sdf"), "w") as f:
    for ln in open(isdf):
        if pat.search(ln):
            ln = re.sub(r"\((-?\d+):(-?\d+):(-?\d+)\)", lambda m: "(%d:%d:%d)" % tuple(int(x) + 20000 for x in m.groups()), ln)
            ln = re.sub(r"/\* FAST_MAX (-?\d+) \*/", lambda m: "/* FAST_MAX %d */" % (int(m.group(1)) + 20000), ln)
            n += 1
        f.write(ln)
if not os.path.exists(os.path.join(out, "routed.json")):
    os.symlink(os.path.abspath(ijson), os.path.join(out, "routed.json"))
print("edited lines", n)
sys.exit(0 if n == 1 else 1)
