#!/usr/bin/env bash
# sweep.sh BUILD_DIR OUTDIR PERIOD_PS... -- run gls_build.sh's run_baked.vvp (BUILD_DIR/gls) once per clock period and
# judge each run (research/tools/dynsil/judge.py: every call's result against the C, every cycle count against the
# estimator's). DYNSIL_J parallel runs (default 6); DYNSIL_META_SEED (default 0) is the fid flop model's +META_SEED
# (the noise that decides a flop whose input moved inside its setup/hold aperture); DYNSIL_TCALL (default 1600 FCLK0
# cycles, above 4x the longest call + 200) bounds a call before it is a HANG. Appends one row per period to
# OUTDIR/sweep.tsv: period_ps meta_seed verdict calls right wrong_result wrong_cycles hang echo_bad, and keeps each
# run's log (OUTDIR/p<ps>_m<seed>.log) and judge output (.judge). Expected cycles: BUILD_DIR/est.txt, or
# BUILD_DIR/est_law if vecset.sh wrote one (DYNSIL_CYCLES_LAW).
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; OD=$(cd "$2" && pwd); shift 2
D=$(cd "$(dirname "$0")" && pwd)
J=${DYNSIL_J:-6}; MS=${DYNSIL_META_SEED:-0}; TC_=${DYNSIL_TCALL:-1600}
NW=$(cat "$B/nwords")
[ $# -gt 0 ] || exit 0
[ -s "$B/gls/run_baked.vvp" ] || { echo "no $B/gls/run_baked.vvp: run gls_build.sh first"; exit 1; }
one() {
  local p=$1 L=$OD/p$1_m$MS.log
  ( cd "$B/gls" && vvp -n run_baked.vvp +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCALL="$TC_" \
        +META_SEED="$MS" +TEND=2000000 > "$L" 2>&1 )
  local est=$B/est.txt; [ -f "$B/est_law" ] && est=$(cat "$B/est_law")
  python3 "$D/judge.py" "$L" "$B/vec.exp" "$est" > "${L%.log}.judge"
  local h; h=$(head -1 "${L%.log}.judge")
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$MS" \
    "$(grep -oP 'VERDICT \K\w+' <<< "$h")" "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" \
    "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" >> "$OD/sweep.tsv"
  echo "$h"
}
export -f one; export B OD D MS TC_ NW
printf '%s\n' "$@" | xargs -P "$J" -I{} bash -c 'one {}'
