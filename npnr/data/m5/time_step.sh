#!/usr/bin/env bash
# time_step.sh SPEC A_SIZER ROUND OUT -- M5 timing: research's size_step.sh (runs/m5/res, 08a7630309) re-run on round
# ROUND of a finished Python-step run A_SIZER (its routed.json and nextpnr.sdf; race_lines.txt as it stood before that
# round is not reconstructed, so use it for rounds 1-2 or for time only) under /usr/bin/time: the step's wall and CPU
# (its children: xray_delay.py, size_io.py, corner_audit.py x2 and their forks, merge_rules.py, the races).  Then
# cmp_round.py on that round.  Output OUT/rROUND, OUT/time_rROUND.txt.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); A=$(readlink -f "$2"); r=$3; mkdir -p "$4"; O=$(readlink -f "$4")
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$D/runs/m5/res SZ_START=$D/runs/m5/res/$(get SIZES)
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
R=$O/r$r; rm -rf "$R"; mkdir -p "$R"; rm -f "$O/race_lines.txt"
ln "$A/r$r/routed.json" "$R/routed.json"; ln "$A/r$r/nextpnr.sdf" "$R/nextpnr.sdf"
/usr/bin/time -o "$O/time_r$r.txt" -f "size_step round $r: %e s wall, %U s user, %S s sys (with children), max RSS %M KB" \
  nice -n 10 "$SZ_R/research/tools/inplace/size_step.sh" "$R" "$r" > "$R/sizer.log" 2>&1
echo "rc=$? $(cat "$O/time_r$r.txt")"
python3 "$D/scratch/m5/cmp_round.py" "$A" "$O" | grep "^r$r:"
