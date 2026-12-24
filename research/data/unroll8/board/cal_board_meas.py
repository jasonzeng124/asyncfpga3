#!/usr/bin/env python3
"""cal_board_meas.py PART REQ BOARDDIR SEED -- board per-call latency against the measured-band GLS ship run of the
same route (edge_task.sh's lat_ship: per call latmin x 12 ns, summed; margin_gate.sh at `meas`), per kernel.
PART / REQ: research/data/tripfuse/edge_tasks.txt's part and the farm request that ran it (results on origin/claude/cluster);
BOARDDIR: origin/claude/board results/<dir> (kernels/K_sS/board.log). Only routes whose spec is K_sSEED.spec."""
import re, subprocess, sys, math, statistics
part, req, bdir, seed = sys.argv[1:5]
R = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True).stdout.strip()
def show(ref, path):
    p = subprocess.run(["git", "-C", R, "show", f"{ref}:{path}"], capture_output=True, text=True)
    return p.stdout if p.returncode == 0 else None
rows = [l.split("\t") for l in open(f"{R}/research/data/tripfuse/edge_tasks.txt") if l.strip() and not l.startswith("#")]
rows = [r for r in rows if r[0] == part]
out = []
for i, r in enumerate(rows, 1):
    m = re.search(r"/([^/]+)_s(\d+)\.spec$", r[1])
    if not m or m.group(2) != seed:
        continue
    k = m.group(1)
    res = show("origin/claude/cluster", f"results/{req}/{i}/result.txt") or ""
    d = dict(re.findall(r"(\w+)=(\S+)", res))
    blog = show("origin/claude/board", f"results/{bdir}/kernels/{k}_s{seed}/board.log")
    if not blog or "lat_ship" not in d:
        print(f"{k}_s{seed}\tmissing (gls {'lat_ship' in d}, board {bool(blog)})"); continue
    calls = {}
    for ln in blog.splitlines():
        if "BENCHRES" not in ln: continue
        b = dict(re.findall(r"(\w+)=(\S+)", ln))
        if "batch" in b and "latmin" in b and b.get("completed", "0") != "0":
            calls[int(b["batch"])] = int(b["latmin"]) * 12
    g = int(d["lat_ship"]); bs = sum(calls.values())
    out.append((k, bs / g))
    print(f"{k}_s{seed}\tGLS_meas {g:7d} ns\tboard {bs:7d} ns\tcalls {len(calls):3d}\tboard/GLS {bs/g:.4f}\t({req}/{i}, {d.get('status')})")
if out:
    v = [x for _, x in out]
    gm = math.exp(sum(math.log(x) for x in v) / len(v))
    print(f"# {len(v)} routes: board / measured-band GLS median {statistics.median(v):.4f} geomean {gm:.4f} range {min(v):.4f} .. {max(v):.4f}")
