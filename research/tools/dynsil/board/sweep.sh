#!/usr/bin/env bash
# board/sweep.sh BUILD_DIR OUTDIR PERIOD_PS... -- a COPY of research/tools/dynsil/sweep.sh for the BOARD design
# (board/build.sh + board/gls_build.sh): runs BUILD_DIR/gls/run_baked.vvp once per FCLK1 period (+FCLK_PS; FCLK0 stays
# at 10 ns; the host switches FCLK1 from 20 ns to the period with the kernel domain in reset, as the board does) and
# judges each run with research/tools/dynsil/judge.py (unchanged) against BUILD_DIR/vec.exp (the C) and
# BUILD_DIR/est_all.txt (the estimator's cycles + the C + 2 law). Changes from the original: expected cycles from
# est_all.txt; one more column, freq_ok (the in-PL frequency counter's DYNFREQ line: count within 2 of
# FWIN x 10 ns / period). DYNSIL_J parallel runs (default 6), DYNSIL_META_SEED (default 0), DYNSIL_TCALL (default 1600
# FCLK1 cycles). Appends to OUTDIR/sweep.tsv: period_ps meta_seed verdict calls right wrong_result wrong_cycles hang
# echo_bad freq_ok; keeps OUTDIR/p<ps>_m<seed>.log and .judge.
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; OD=$(cd "$2" && pwd); shift 2
D=$(cd "$(dirname "$0")/.." && pwd)
J=${DYNSIL_J:-6}; MS=${DYNSIL_META_SEED:-0}; TC_=${DYNSIL_TCALL:-1600}
NW=$(cat "$B/nwords")
[ $# -gt 0 ] || exit 0
[ -s "$B/gls/run_baked.vvp" ] || { echo "no $B/gls/run_baked.vvp: run board/gls_build.sh first"; exit 1; }
one() {
  local p=$1 L=$OD/p$1_m$MS.log
  ( cd "$B/gls" && vvp -n run_baked.vvp +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCALL="$TC_" \
        +META_SEED="$MS" +TEND=4000000 > "$L" 2>&1 )
  python3 "$D/judge.py" "$L" "$B/vec.exp" "$B/est_all.txt" > "${L%.log}.judge"
  local h; h=$(head -1 "${L%.log}.judge")
  local fq; fq=$(grep -oP 'DYNFREQ .* ok=\K\d' "$L" || echo NA)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$MS" \
    "$(grep -oP 'VERDICT \K\w+' <<< "$h")" "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" \
    "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" "$fq" >> "$OD/sweep.tsv"
  echo "$h | freq_ok $fq"
}
export -f one; export B OD D MS TC_ NW
printf '%s\n' "$@" | xargs -P "$J" -I{} bash -c 'one {}'
