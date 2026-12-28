#!/usr/bin/env python3
"""est_board.py SPECDIR VECDIR: JTAG accesses per route of a board_suite.sh run with BQ_VEC_DIR, counted from
cells/hw/xsdb_bench_vec.tcl's per-call loop (scalar: 2 bench_rst + 1 ILL read + 5 writes + >= 1 BSTATUS poll + 10 result
reads + 1 write = 20; v2 memory adds (words - 2) operand writes, 1 MEMSTAT write + 1 read, per memory 1 select + depth
fill writes, then the dump: 1 + per memory 1 select + 2 x depth (a write and a read per word) + 1 MEMSTAT read).
Prints per kernel and the total, with the time at 1 ms and at 10 ms per access (cells/hw/xsdb_bench_vec.tcl: '~ms';
cells/hw/xsdb_ipow_sweep.tcl: 'about 10 ms'), plus 15 s per route for programming and catching CPU0 (not measured)."""
import os, re, sys, collections
sd, vd = sys.argv[1], sys.argv[2]
routes = collections.Counter(re.sub(r"_s\d+$", "", f[:-5]) for f in os.listdir(sd) if f.endswith(".spec"))
tot = 0; rows = []
for k, nr in sorted(routes.items()):
    p = os.path.join(vd, k + ".hex")
    if not os.path.exists(p):
        rows.append((k, nr, None, None, None)); continue
    L = open(p).read().split("\n")
    m = re.match(r"// benchvec words=(\d+) mems=(\d+)", L[0])
    if m:
        w, nm = int(m.group(1)), int(m.group(2))
        depth = [int(d) for d in re.findall(r"\[(\d+)\]", re.search(r"memories (.*?); seed", L[1]).group(1))]
        # depths of 2-D arrays: [a][b] -> a*b
        dd = re.search(r"memories (.*?); seed", L[1]).group(1)
        depth = []
        for spec in dd.split(","):
            dims = [int(x) for x in re.findall(r"\[(\d+)\]", spec)]
            if dims:
                n = 1
                for x in dims: n *= x
                depth.append(n)
        words = [t for l in L if l and not l.startswith("//") for t in l.split()]
        per = w + sum(depth)
        calls = len(words) // per
        ops = 20 + max(0, w - 2) + 2 + sum(1 + d for d in depth) + 2 + sum(1 + 2 * d for d in depth)
    else:
        calls = sum(1 for l in L if l.strip() and not l.startswith("//")); ops = 20; depth = []
    nrk = open(os.path.join(vd, k + ".nruns")).read().strip() if os.path.exists(os.path.join(vd, k + ".nruns")) else "?"
    a = calls * ops
    tot += a * nr
    rows.append((k, nr, calls, sum(depth), a, nrk))
print("kernel routes calls array_words/call jtag/route nruns")
for r in rows:
    print(" ".join(str(x) for x in r))
n = sum(routes.values())
print("TOTAL %d routes, %d JTAG accesses: %.1f h at 1 ms, %.1f h at 10 ms, + %.1f h programming (15 s per route)"
      % (n, tot, tot * 1e-3 / 3600, tot * 1e-2 / 3600, n * 15 / 3600))
