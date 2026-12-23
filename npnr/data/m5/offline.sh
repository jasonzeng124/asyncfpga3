#!/usr/bin/env bash
# offline.sh SPEC A_SIZER OUT [THREADS] [ROUNDS...] -- M5: rulec_round (the in-process round outside nextpnr) on a finished
# run's rounds, in order, in OUT/r<N> (OUT/race_lines.txt evolves as the sizer dir's would): each round's routed.json and
# arcs.tsv (or ref_arcs.tsv) and xray SDF (ref_xray.sdf: xray_delay.py re-run on that round) from A_SIZER/r<N>, the
# flow's environment from SPEC's ENV line, SZ_R = runs/m5/res (research 08a7630309).  Then cmp_round.py A_SIZER OUT.
# BIN: the rulec_round binary (default the flow one; rulec_round_compat for the Python semantics); OFFLINE_ARGS: extra
# arguments (e.g. --keep-corner).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); A=$(readlink -f "$2"); mkdir -p "$3"; O=$(readlink -f "$3")
TH=${4:-1}; shift 3; [ $# -gt 0 ] && shift
RS=("$@"); [ ${#RS[@]} -eq 0 ] && RS=($(ls -d "$A"/r[0-9]* | sed 's|.*/r||' | sort -n))
B=${BIN:-$D/runs/m5/npnr/xilinx/rulec/rulec_round}   # rulec_round (flow semantics) or rulec_round_compat
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$D/runs/m5/res SZ_START=$D/runs/m5/res/$(get SIZES)
. ~/.venvs/afpga/bin/activate
rm -f "$O/race_lines.txt"
for r in "${RS[@]}"; do
  R=$O/r$r; rm -rf "$R"; mkdir -p "$R"
  ln "$A/r$r/routed.json" "$R/routed.json"
  if [ -f "$A/r$r/arcs.tsv" ]; then ln "$A/r$r/arcs.tsv" "$R/arcs.tsv"; else ln "$A/r$r/ref_arcs.tsv" "$R/arcs.tsv"; fi
  X=$A/r$r/ref_xray.sdf; [ -f "$X" ] || X=$A/r$r/xray.inproc.sdf
  /usr/bin/time -f "round $r: %e s wall, %U s user, %S s sys, %M KB" nice -n 10 "$B" --dir "$R" --round "$r" \
    --json "$R/routed.json" --xray "$X" --threads "$TH" ${OFFLINE_ARGS:-} > "$R/rulec_round.out" 2> "$R/rulec_round.err"
  echo "round $r rc=$? $(tail -1 "$R/rulec_round.err")"; head -1 "$R/rulec_round.out"
done
python3 "$D/scratch/m5/cmp_round.py" "$A" "$O"
