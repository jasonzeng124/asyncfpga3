#!/usr/bin/env bash
# sweep38.sh BUILD_DIR OUTDIR PERIOD_PS... -- research/tools/dynsil/sweep.sh for build38.sh / gls38.sh images: run
# BUILD_DIR/gls/run_baked.vvp once per clock period and judge each run with research/tools/dyn38/judge38.py (results,
# cycles, arrays, collisions). DYN38_J parallel runs (default 4); DYN38_META_SEED (default 0) is the fid flop model's
# +META_SEED. Each call's HANG bound is BUILD_DIR/tcall.hex (exp38.py), and the host ends a run at its first HANG.
# Appends one row per period to OUTDIR/sweep.tsv: period_ps meta_seed verdict calls right wrong_result wrong_cycles hang
# echo_bad collision wrong_array ran wall_s; keeps each run's log (OUTDIR/p<ps>_m<seed>.log) and judge output (.judge);
# array dumps (OUTDIR/mem_p<ps>_m<seed>/) are kept for passing runs only.
# The run is the compiled simulator gls38.sh built (research/tools/eventgraph/gensim.sh run, BUILD_DIR/gls/{gensim.bin,
# delays.bin}), with vvp's plusargs; vvp is not run (owner 2026-12-21 22:37 UTC). A run the generator refuses (exit 4)
# or a simulator failure is not judged: its row's verdict is GENSIM-REFUSED / GENSIM-FAILED and its .judge says why.
# DYN38_STOP (default 1, 2026-12-22, research/data/speed/search/earlystop; DYN38_STOP=0: every run, log, .judge and row
# byte-identical to before, e.g. dg_task.sh's comparison with full-run references): a run ends after its first call
# judge38.py calls wrong. The default is set here, not in edge38.sh, so that edge38.sh and the patches applied to it
# (dyn38c/edge38_cache_gensim.patch, edge38_scan.patch: result sha256 checked) are unchanged. The host
# (research/data/speed/gen/bench_dyn.c +STOPEXP) checks each call against OD/stop38.txt (judge38.py --stoptab: this judge's
# own expected results, estimator cycles and memgeo) and, at the first wrong one, ends the run as it ends one at a HANG
# ("DYNSTOP ..." and "DYNSUMMARY ... aborted=1 ran=R stopped=1"). judge38.py then judges it as an aborted run (its line ends
# "| stopped at call J, its first wrong call") and refuses it (GENSIM-FAILED) if that last call is not wrong. A passing run
# is never stopped. A stopped row keeps its verdict and calls; right .. ran count the calls run; wall_s is shorter.
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; OD=$(cd "$2" && pwd); shift 2
D=$(cd "$(dirname "$0")" && pwd)
J=${DG_PAR:-${DYN38_J:-4}}; MS=${DYN38_META_SEED:-0}
NW=$(cat "$B/nwords")
TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
[ $# -gt 0 ] || exit 0
[ -s "$B/gls/gensim.bin" ] && [ -s "$B/gls/delays.bin" ] || { echo "no $B/gls/gensim.bin: run gls38.sh first"; exit 1; }
G=$(cd "$D/../../../cells/gls" && pwd)
STOPA=""
if [ "${DYN38_STOP:-1}" = 1 ]; then
  python3 "$D/judge38.py" --stoptab "$OD/.stop38.$$" - "$B" "$B/est.txt" && mv -f "$OD/.stop38.$$" "$OD/stop38.txt" \
    || { echo "DYN38_STOP: judge38.py --stoptab failed"; exit 1; }
  STOPA="+STOPEXP=$OD/stop38.txt"
fi
one() {
  local p=$1 L=$OD/p$1_m$MS.log M=$OD/mem_p$1_m$MS t0
  rm -rf "$M"; mkdir -p "$M"; t0=$(date +%s)
  local rc=0
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$D/../eventgraph/gensim.sh" run . \
        +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" \
        +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$M" +META_SEED="$MS" +TEND=200000000 $STOPA > "$L" 2> "${L%.log}.err" ) || rc=$?
  case $rc in
    0) python3 "$D/judge38.py" "$L" "$B" "$B/est.txt" --memout "$M" > "${L%.log}.judge";;
    4) echo "VERDICT GENSIM-REFUSED run: $(grep -v '^\s*$' "${L%.log}.err" | tail -1 | cut -c1-200)" > "${L%.log}.judge";;
    *) echo "VERDICT GENSIM-FAILED rc $rc: $(grep -v '^\s*$' "${L%.log}.err" | tail -1 | cut -c1-200)" > "${L%.log}.judge";;
  esac
  local h; h=$(head -1 "${L%.log}.judge")
  grep -q "VERDICT PASS" <<< "$h" || rm -rf "$M"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$MS" \
    "$(grep -oP 'VERDICT \K[\w-]+' <<< "$h")" "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" \
    "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" "$(grep -oP 'collision=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_array=\K\d+' <<< "$h")" "$(grep -oP 'ran=\K\d+' <<< "$h")" "$(( $(date +%s) - t0 ))" >> "$OD/sweep.tsv"
  echo "$h"
}
export -f one; export B OD D G MS NW TCM STOPA
printf '%s\n' "$@" | xargs -P "$J" -I{} bash -c 'one {}'
