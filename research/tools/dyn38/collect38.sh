#!/usr/bin/env bash
# collect38.sh SOURCE... > dynedge38.tsv -- one TSV of the Dynamatic GLS edges, a row per (kernel, seed), from either
#   * a farm request's results: REF:results/NAME (e.g. origin/claude/cluster:results/dynedge38_a): every
#     results/NAME/T/result.txt on that ref (git show), or
#   * a local root of research/tools/dyn38/run38.sh runs (ROOT/K_sS/result.txt).
# Columns: kernel seed status sta_ps edge_ps first_fail_ps ratio cycles nextpnr_ps sta_dyncorner_ps negctl flipctl runs
# sim_wall_s (sta_ps = dyn_sta.py at the GLS band on the same route, the ratio's denominator; sta_dyncorner_ps = the
# headline's column method; cycles = the call set's summed estimator cycles). A task with no result.txt (still running,
# lost) is a row with status MISSING. Then, on stderr, per kernel: seeds OK, mean edge / STA and its range.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
printf 'kernel\tseed\tstatus\tsta_ps\tedge_ps\tfirst_fail_ps\tratio\tcycles\tnextpnr_ps\tsta_dyncorner_ps\tnegctl\tflipctl\truns\tsim_wall_s\n'
rows() {
  for src in "$@"; do
    if [[ "$src" == *:results/* ]]; then
      ref=${src%%:*}; p=${src#*:}
      for t in $(git -C "$R" ls-tree --name-only "$ref:$p" 2>/dev/null | grep -E '^[0-9]+$' | sort -n); do
        git -C "$R" show "$ref:$p/$t/result.txt" 2>/dev/null | tail -1 || echo "status=MISSING task=$p/$t"
      done
    else
      for f in "$src"/*_s*/result.txt; do [ -f "$f" ] && tail -1 "$f"; done
    fi
  done
}
rows "$@" | python3 -c '
import sys, re, statistics, collections
by = collections.defaultdict(list)
for ln in sys.stdin:
    d = dict(re.findall(r"(\w+)=(\S+)", ln))
    neg = re.search(r"negctl_(\w+)", ln); fl = re.search(r"flip_(\w+)", ln)
    k, s = d.get("kernel", d.get("task", "?")), d.get("seed", "-")
    print("\t".join([k, s, d.get("status", "?"), d.get("sta_gls_ps", "-"), d.get("edge_ps", "-"), d.get("first_fail_ps", "-"),
                     d.get("ratio", "-"), d.get("cycles", "-"), d.get("nextpnr_ps", "-"), d.get("sta_meas_ps", "-"),
                     neg.group(1) if neg else "-", fl.group(1) if fl else "-", d.get("runs", "-"), d.get("sim_wall_s", "-")]))
    if d.get("status") == "OK":
        by[k].append(float(d["ratio"]))
for k in sorted(by):
    v = by[k]
    sys.stderr.write("%-20s %d OK  edge/STA mean %.3f range %.3f-%.3f\n" % (k, len(v), statistics.mean(v), min(v), max(v)))
allm = [statistics.mean(v) for v in by.values()]
if allm:
    g = 1.0
    for x in allm: g *= x
    sys.stderr.write("geomean over %d kernels of the per-kernel mean edge / STA: %.3f\n" % (len(allm), g ** (1.0 / len(allm))))
'
