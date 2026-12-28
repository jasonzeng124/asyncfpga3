#!/usr/bin/env bash
# collect.sh ROOT OUTDIR KERNEL -- copy the small records of run_seed.sh's runs under ROOT/KERNEL_s*/ into OUTDIR
# (research/data/dynsil/KERNEL/): per seed and vector set the edge row (edge.txt), the sorted sweep (period, META_SEED,
# verdict, calls, right, wrong results, wrong cycles, hangs, echo errors), dyn_sta.py's critical path at the GLS band
# (sta.txt), the route summary and the GLS provenance, settle.sh's sta_vs_seen.txt and replay.py's check; and one table OUTDIR/edges.tsv with a header. No bitstreams,
# SDFs or logs (they stay in ROOT).
set -euo pipefail
RT=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); K=$3
printf 'kernel\tseed\tvecset\tnextpnr_ps\tsta_nextpnr_sdf_ps\tsta_slowmax_ps\tsta_meas_dyncorner_ps\tsta_meas_gls_ps\tgls_edge_ps\tgls_first_fail_ps\tedge_over_sta_meas_gls\tcalls\tpasses_below_first_fail\n' > "$O/edges.tsv"
for W in "$RT/${K}"_s*/; do
  W=${W%/}; s=${W##*_s}; [ -d "$W/route" ] || continue
  mkdir -p "$O/s$s"
  cp "$W/route/route.txt" "$O/s$s/route.txt"; cp "$W/gls/provenance.txt" "$O/s$s/gls_provenance.txt"
  [ -f "$W/settle/sta_vs_seen.txt" ] && cp "$W/settle/sta_vs_seen.txt" "$O/s$s/sta_vs_seen.txt"
  [ -f "$W/edge_suite/sta_meas_gls.json" ] && python3 "$(dirname "$0")/replay.py" "$W" > "$O/s$s/replay.txt" 2>&1
  for E in edge_suite edge_wide; do
    [ -f "$W/$E/edge.txt" ] || continue
    cp "$W/$E/edge.txt" "$O/s$s/$E.txt"; cp "$W/$E/sweep/sweep_sorted.tsv" "$O/s$s/${E}_sweep.tsv"
    sed 's/\\//g' "$W/$E/sta.txt" > "$O/s$s/${E}_sta.txt"
    tail -1 "$W/$E/edge.txt" | sed "s/\t${K}_s$s\t/\tsuite\t/; s/\twide\t/\twide\t/" >> "$O/edges.tsv"
  done
done
python3 - "$O/edges.tsv" <<'PY'
import statistics, sys, collections
rows = [l.rstrip("\n").split("\t") for l in open(sys.argv[1])][1:]
by = collections.defaultdict(list)
for r in rows:
    by[r[2]].append(r)
for vs, rr in sorted(by.items()):
    def col(i): return [float(r[i]) for r in rr if r[i] not in ("NA", "")]
    for name, i in (("nextpnr", 3), ("sta_meas_dyncorner", 6), ("sta_meas_gls", 7), ("gls_edge", 8),
                    ("gls_first_fail", 9), ("edge/sta", 10)):
        v = col(i)
        if v:
            print("%-6s %-20s n=%d mean %.3f range %.3f-%.3f" % (vs, name, len(v), statistics.mean(v), min(v), max(v)))
PY
