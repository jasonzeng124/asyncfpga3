#!/usr/bin/env bash
# predict.sh BUILD_DIR OUT [LO HI] -- the routed GLS (board/gls_build.sh's image) at EXACTLY the FCLK1 frequencies the
# board script will set, near the GLS edge, so the prediction is per board frequency and not only "the edge":
# xsdb_dynedge.tcl's enumeration (PS_CLK 33.333333 MHz x FDIV / (DIVISOR0 x DIVISOR1), 1..63 each, one setting per
# kHz) with this board's PLLs as read on it before (hw-docs/ref/zynq/xsct_knapsack.tcl, xsdb_arm.tcl: IO FDIV 30, ARM
# FDIV 40; DDR assumed FDIV 32 -- the script reads all three at run time and prints them), every frequency whose
# period lies in [LO x EDGE, HI x EDGE] (default 0.85 1.25; EDGE from BUILD_DIR/edge/edge.txt), each at META_SEED
# 0, 1, 2 (board/sweep.sh). Writes OUT/sweep.tsv and OUT/predict.tsv: fnom_mhz period_ps passes_of_3 verdict
# (PASS = 3 / 3, FAIL = 0 / 3, NOISE otherwise) and the failing calls.
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); LO=${3:-0.85}; HI=${4:-1.25}
BD=$(cd "$(dirname "$0")" && pwd)
E=$(tail -1 "$B/edge/edge.txt" | cut -f8)
P=$(python3 - "$E" "$LO" "$HI" <<'PY'
import sys
e, lo, hi = float(sys.argv[1]), float(sys.argv[2]), float(sys.argv[3])
seen, out = set(), []
for fd in (30, 32, 40):                  # IO, DDR, ARM (xsdb_dynedge.tcl's order)
    for n in range(1, 64 * 63):
        f = 33.333333 * fd / n
        k = round(f * 1000)
        if k in seen or not (5 < f < 400):
            continue
        seen.add(k)
        p = round(1e6 / f)
        if lo * e <= p <= hi * e:
            out.append(p)
print(" ".join(str(p) for p in sorted(set(out))))
PY
)
echo "edge $E ps; board periods in [$LO, $HI] x edge: $P"
for ms in 0 1 2; do DYNSIL_META_SEED=$ms "$BD/sweep.sh" "$B" "$O" $P > /dev/null; done
python3 - "$O" <<'PY' | tee "$O/predict.tsv"
import collections, glob, re, sys
o = sys.argv[1]
res = collections.defaultdict(list)
for ln in open(o + "/sweep.tsv"):
    f = ln.rstrip("\n").split("\t")
    res[int(f[0])].append((int(f[1]), f[2] == "PASS" and f[9] == "1"))
print("fnom_mhz\tperiod_ps\tpasses_of_3\tverdict\tfailing_calls")
for p in sorted(res, reverse=True):
    n = sum(ok for _, ok in res[p])
    bad = set()
    for jf in glob.glob("%s/p%d_m*.judge" % (o, p)):
        bad |= set(re.findall(r"^\s+call (\d+)", open(jf).read(), re.M))
    v = "PASS" if n == len(res[p]) else ("FAIL" if n == 0 else "NOISE")
    print("%.3f\t%d\t%d/%d\t%s\t%s" % (1e6 / p, p, n, len(res[p]), v, ",".join(sorted(bad, key=int)) or "-"))
PY
