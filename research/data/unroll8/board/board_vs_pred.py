#!/usr/bin/env python3
"""board_vs_pred.py PREDICTED.tsv BQ_OUT -- the x8 board item's latency readout (not its pass criterion: that is
board_suite.sh's last line). Per route of PREDICTED.tsv: the board's latency summed over its calls (BQ_OUT/K_sS/board.log,
every BENCHRES batch with completed != 0, latmin x 12 ns: research/tools/suite/board_vs_gls_suite.py's reading), against
the measured-band GLS sum and the predicted range written before the run. Prints one row per route, then the geomean of
board / GLS. A route whose board.log is missing or has fewer completed calls than predicted is reported, not compared.
The board's figure includes the PS bench (its handshake and the 12 ns round-up), like the GLS sum it is compared with.
Since 2026-12-22 (owner 22:34 UTC, research/data/kwin/README.md): a 7th column of PREDICTED.tsv, the same route's GLS
KERNEL WINDOW summed over the calls (ps, kwin= of the measured-band GLS run), adds the bench's own share beside
the board figure -- bench = GLS sum - GLS kernel window -- and the board's kernel-only estimate, board - bench (the bench's
share taken from GLS, not measured on silicon). Without it the row is as before."""
import math, os, re, sys
pred, out = sys.argv[1], sys.argv[2]
rat = []
for ln in open(pred):
    if ln.startswith("#") or not ln.strip():
        continue
    cols = ln.rstrip("\n").split("\t")
    k, n, g, lo, mid, hi = cols[:6]
    n, g, lo, mid, hi = int(n), int(g), int(lo), int(mid), int(hi)
    kw = float(cols[6]) / 1000.0 if len(cols) > 6 and re.match(r"^\d+(\.\d+)?$", cols[6]) else None
    f = os.path.join(out, k, "board.log")
    if not os.path.exists(f):
        print(f"{k:18s} NO board.log"); continue
    calls = {}
    for l in open(f, errors="replace"):
        if "BENCHRES" not in l:
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "batch" in d and "latmin" in d and d.get("completed", "0") != "0":
            calls[int(d["batch"])] = int(d["latmin"]) * 12
    if len(calls) != n:
        print(f"{k:18s} {len(calls)} completed calls, {n} predicted: not compared"); continue
    b = sum(calls.values()); r = b / g; rat.append(r)
    v = "inside" if lo <= b <= hi else ("FASTER than predicted" if b < lo else "SLOWER than predicted")
    bs = f"  bench share (GLS) {g - kw:7.1f} ns ({100.0 * (g - kw) / g:4.1f} %), board kernel-only est {b - (g - kw):7.1f}" if kw else ""
    print(f"{k:18s} board {b:6d} ns ({b / n:6.1f} / call)  GLS_meas {g:6d}  board/GLS {r:.4f}  predicted {mid} ({lo}-{hi}): {v}{bs}")
if rat:
    gm = math.exp(sum(map(math.log, rat)) / len(rat))
    print(f"# {len(rat)} routes: board / measured-band GLS geomean {gm:.4f}, range {min(rat):.4f} .. {max(rat):.4f} (predicted 0.983, 0.956 .. 1.000)")
