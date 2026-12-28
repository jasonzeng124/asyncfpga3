#!/usr/bin/env python3
"""runfloors.py LIST [JOBS] -- run floor.py on every route of LIST (ours and dyn rows), 1 CPU each (24-29).
LIST rows: side kernel seed dir mlir freq [extra args...]; writes out/<side>_<kernel>_s<seed>[_tag].json/.txt"""
import sys, os, subprocess, concurrent.futures as cf
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get("FLOOR_OUT", os.path.join(HERE, "..", "out"))
CPUS = [24, 25, 26, 27, 28, 29]
rows = [l.split() for l in open(sys.argv[1]) if l.strip() and not l.startswith("#")]
J = int(sys.argv[2]) if len(sys.argv) > 2 else 6


def one(i, r):
    side, k, s, d, mlir, freq = r[:6]
    extra = r[6:]
    tag = os.environ.get("FLOOR_TAG", "")
    base = os.path.join(OUT, "%s_%s_s%s%s" % (side, k, s, tag))
    if side == "ours":
        a = ["--sdf", d + "/r/xray.sdf", "--json", "%s/hw/%s_bench_gen_routed.json" % (d, k)]
        if os.path.exists(d + "/cyc.txt") and open(d + "/cyc.txt").read(3) == "== ":
            a += ["--cyc", d + "/cyc.txt"]
    else:
        a = ["--sdf", d + "/gls/xray_sta.sdf", "--json", d + "/route/dynsil_top_routed.json", "--yjson",
             d + "/route/dynsil_top.json", "--vtop", "%s/v/%s.v" % (d, k)]
    a += ["--mlir", mlir, "--freq", freq, "--out", base + ".json"] + extra + os.environ.get("FLOOR_ARGS", "").split()
    cpu = CPUS[i % len(CPUS)]
    with open(base + ".txt", "w") as f:
        rc = subprocess.call(["taskset", "-c", str(cpu), sys.executable, os.path.join(HERE, "floor.py"), side] + a,
                             stdout=f, stderr=subprocess.STDOUT)
    return base, rc


with cf.ThreadPoolExecutor(J) as ex:
    for base, rc in ex.map(lambda x: one(*x), enumerate(rows)):
        print("rc=%d %s" % (rc, base), flush=True)
