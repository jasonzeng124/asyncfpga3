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
# Since 2026-12-22 (owner 22:12 UTC, "switch to the compiled simulator NOW"; helper genbar, keep/switch_land), each row has
# two more columns, 14 sim and 15 shadow (columns 1-13 as before; research/tools/eventgraph/simagg.sh reads them):
#   (a) vvp FALLBACK, coverage and not a knob: a period the generator refuses BY NAME (exit 4; exit 5 with its "not
#       covered" / "overflows" line) runs vvp instead (research/tools/dyn38/vvp38.sh run: this script's pre-switch vvp line,
#       never stopped), and so does every period of a route gls38.sh built for vvp (its vvp_fallback.txt); the generator's
#       partial log stays as pP_mM.gensim_refused.log. Column 14 = vvp/fallback(<the refusal, blanks as _>). No vvp image
#       (or no vvp38.sh beside this script, as in dg_task.sh's copy): the pre-switch row (GENSIM-REFUSED run / GENSIM-FAILED,
#       the generator's log back in place; edge38.sh stops there), column 14 vvp/fallback-FAILED(...).
#   (b) STAMP: column 14 = `gensim.sh stamp` (gensim@<gen_md5>/<mode>/<commit>) for the generator's rows.
#   (c) SHADOW: a period chosen beforehand by its identity (md5 of netlist_baked.v, dyn38_mem.v, vec.hex, tcall.hex, the
#       arrays in mem/, NWORDS / TCALL, the period and META_SEED; chosen when its first 8 hex digits are 0 mod 20, about 1
#       in 20; GENSIM_SHADOW=force: every period, for controls) is also run by vvp and compared at full level -- a
#       hash-chosen period only when the generator's run took under SHADOW_MAX_S = 10 s of wall (a stopped run: its
#       unstopped rerun in vvp38.sh), else column 15 = skipped(long) and no vvp runs (owner 2026-12-22 23:16 UTC: "Draw
#       shadows only from runs under ~10 s on the generator"); a forced period always
#       (vvp38.sh shadow: log, .judge and array dumps byte for byte as dg_task.sh's cmprun, plus one net-trace window).
#       Column 15 = - (not chosen) | SAME(...) | DIFFERS(...) | CUT(...) | TOOL-FAILED(...) | skipped(long). DIFFERS: the row, its .log,
#       .judge and array dumps become vvp's, column 14 says vvp/shadow(<gensim stamp>), and OUTDIR/shadow_pP_mM/ keeps both
#       sides; edge38.sh's search then reads vvp's verdict. Wall_s (column 13) is the run's own, without the shadow.
#       GENSIM_SHADOW_NEG=1 (negative control only, needs GENSIM_SHADOW=force): +1 ps on the ICBUF driving the busiest net
#       of [0, 3 us] (research/data/speed/gen/perturb.py) in a copy of the table (OUTDIR/shadow_pP_mM/negwork) that the
#       period's run uses; column 14 says NEGCTL; the shadow must say DIFFERS.
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; OD=$(cd "$2" && pwd); shift 2
D=$(cd "$(dirname "$0")" && pwd)
J=${DYN38_J:-4}; MS=${DYN38_META_SEED:-0}
NW=$(cat "$B/nwords")
TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
[ $# -gt 0 ] || exit 0
VF=$(cat "$B/gls/vvp_fallback.txt" 2>/dev/null)
if [ -z "$VF" ]; then [ -s "$B/gls/gensim.bin" ] && [ -s "$B/gls/delays.bin" ] || { echo "no $B/gls/gensim.bin: run gls38.sh first"; exit 1; }
else [ -s "$B/gls/run_baked.vvp" ] || { echo "no $B/gls/run_baked.vvp (gls38.sh's vvp fallback): run gls38.sh first"; exit 1; }; fi
G=$(cd "$D/../../../cells/gls" && pwd)
case ${GENSIM_SHADOW:-} in ""|force) ;; *) echo "GENSIM_SHADOW=$GENSIM_SHADOW: 'force' is the only setting (the 1-in-20 shadow check cannot be turned off)"; exit 2;; esac
[ "${GENSIM_SHADOW_NEG:-0}" = 0 ] || [ "${GENSIM_SHADOW:-}" = force ] || { echo "GENSIM_SHADOW_NEG=1 needs GENSIM_SHADOW=force"; exit 2; }
GSTAMP=$("$D/../eventgraph/gensim.sh" stamp)
RID=$( { md5sum < "$B/gls/netlist_baked.v"; md5sum < "$B/gls/dyn38_mem.v"; md5sum < "$B/vec.hex"; md5sum < "$B/tcall.hex"
         cat "$B"/mem/* 2>/dev/null | md5sum; echo "$NW $TCM"; } | md5sum | cut -c1-16)
STOPA=""
if [ "${DYN38_STOP:-1}" = 1 ]; then
  python3 "$D/judge38.py" --stoptab "$OD/.stop38.$$" - "$B" "$B/est.txt" && mv -f "$OD/.stop38.$$" "$OD/stop38.txt" \
    || { echo "DYN38_STOP: judge38.py --stoptab failed"; exit 1; }
  STOPA="+STOPEXP=$OD/stop38.txt"
fi
one() {
  local p=$1 L=$OD/p$1_m$MS.log M=$OD/mem_p$1_m$MS t0 wall g0 gms=0
  local S=$OD/shadow_p$1_m$MS rc=0 sim=$GSTAMP sh=- why="" GW=$B/gls id sel=0 n
  rm -rf "$M" "$S"; rm -f "${L%.log}.gensim_refused.log"; mkdir -p "$M"; t0=$(date +%s)
  if [ -n "$VF" ]; then why=$VF
  else
    id=$(echo "$RID $p $MS" | md5sum | cut -c1-8); [ $((16#$id % 20)) = 0 ] && sel=1; [ "${GENSIM_SHADOW:-}" = force ] && sel=2
    [ $sel = 0 ] || { mkdir -p "$S"; echo "id $id ($( [ $sel = 1 ] && echo "0 mod 20: chosen" || echo "GENSIM_SHADOW=force"))" > "$S/chosen.txt"; }
    if [ "${GENSIM_SHADOW_NEG:-0}" = 1 ]; then   # negative control only: the run uses a copy of the table, +1 ps
      mkdir -p "$S/negwork"; cp "$B/gls/gensim.bin" "$S/negwork/"
      ( cd "$B/gls" && "$(cat gensim.bin)" -d delays.bin +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" \
          +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$S/negwork" +META_SEED="$MS" +TEND=3002 -trace "$S/negwork/pick.trace" -trace-end 3000000 > /dev/null 2>&1 )
      for n in $(awk '{c[$2]++} END {for (k in c) print c[k], k}' "$S/negwork/pick.trace" 2>/dev/null | sort -rn | awk '{print $2}' | head -50); do
        python3 "$D/../../data/speed/gen/perturb.py" "$B/gls/netlist_baked.v" "$B/gls/delays.bin" "$S/negwork/delays.bin" "$n" 1 > "$S/negwork/perturb.txt" 2>&1 && break
      done
      [ -s "$S/negwork/delays.bin" ] && { GW=$S/negwork; sim="$sim/NEGCTL($(tr -s ' \t' '__' < "$S/negwork/perturb.txt" | cut -c1-80))"; }
    fi
    g0=$(date +%s%N)
    ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$D/../eventgraph/gensim.sh" run "$GW" \
          +FCLK_PS="$p" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" \
          +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$M" +META_SEED="$MS" +TEND=200000000 $STOPA > "$L" 2> "${L%.log}.err" ) || rc=$?
    gms=$(( ($(date +%s%N) - g0) / 1000000 ))   # the generator run's own wall (ms): the shadow's eligibility below
    case $rc in
      0) ;;
      4) why="GENSIM-REFUSED run: $(grep -v '^\s*$' "${L%.log}.err" | tail -1 | cut -c1-200)";;
      5) if grep -v '^\s*$' "${L%.log}.err" | grep -v '^gensim: ' | tail -1 | grep -qE '(not covered\)?|overflows)$'; then
           why="GENSIM-REFUSED run: $(grep -v '^\s*$' "${L%.log}.err" | grep -v '^gensim: ' | tail -1 | cut -c1-200)"; fi;;
    esac
    [ -n "$why" ] && { why="vvp/fallback($(echo "$why" | tr -s ' \t' '__' | cut -c1-160))"; mv -f "$L" "${L%.log}.gensim_refused.log"; rm -rf "$S"; sel=0; }
  fi
  if [ -n "$why" ]; then   # (a) the vvp fallback
    rm -rf "$M"; mkdir -p "$M"; sim=$why
    if [ -x "$D/vvp38.sh" ] && "$D/vvp38.sh" run "$B" "$L" "$M" "$p" "$MS"; then rc=0   # vvp ran: judged as before the switch
    else   # no fallback (a copy of this script without vvp38.sh, as dg_task.sh's; or no vvp image): never a verdict, the
           # pre-switch row (GENSIM-REFUSED run / GENSIM-FAILED rc 5 from the generator's own log; edge38.sh stops there)
      sim="vvp/fallback-FAILED${sim#vvp/fallback}"
      if [ -f "${L%.log}.gensim_refused.log" ]; then mv -f "${L%.log}.gensim_refused.log" "$L"
      else rc=3; echo "vvp fallback failed: $( { [ -x "$D/vvp38.sh" ] && tail -1 "$L"; } 2>/dev/null || echo "no $D/vvp38.sh") ($VF)" > "${L%.log}.err"; fi
    fi
  fi
  case $rc in
    0) python3 "$D/judge38.py" "$L" "$B" "$B/est.txt" --memout "$M" > "${L%.log}.judge";;
    4) echo "VERDICT GENSIM-REFUSED run: $(grep -v '^\s*$' "${L%.log}.err" | tail -1 | cut -c1-200)" > "${L%.log}.judge";;
    *) echo "VERDICT GENSIM-FAILED rc $rc: $(grep -v '^\s*$' "${L%.log}.err" | tail -1 | cut -c1-200)" > "${L%.log}.judge";;
  esac
  wall=$(( $(date +%s) - t0 )); echo "$wall" > "${L%.log}.wall"
  if [ $sel != 0 ] && [ $rc = 0 ]; then   # (c) the shadow check
    if [ $sel = 1 ] && [ "$gms" -ge $((SHADOW_MAX_S * 1000)) ]; then   # owner 23:16 UTC: shadows only from runs under ~10 s
      sh="skipped(long)"; echo "skipped: the generator's run took $gms ms >= $SHADOW_MAX_S s; no vvp run" >> "$S/chosen.txt"
    elif [ -x "$D/vvp38.sh" ]; then sh=$(SHADOW_SEL=$sel "$D/vvp38.sh" shadow "$B" "$OD" "$p" "$MS" "$GW" 2> "$S/shadow.err"); sh=${sh:-TOOL-FAILED(vvp38.sh_printed_nothing)}
    else sh="TOOL-FAILED(no_vvp38.sh_beside_this_sweep38.sh)"; fi
    echo "$sh" > "$S/result.txt"
    case "$sh" in
      DIFFERS*) if [ -s "$S/vvp.judge" ] && [ -d "$S/mem_vvp" ]; then
                  cp "$L" "$S/gen_run.log"; cp "${L%.log}.judge" "$S/gen_run.judge"; rm -rf "$S/gen_run_mem"; cp -r "$M" "$S/gen_run_mem"
                  cp "$S/vvp.log" "$L"; cp "$S/vvp.judge" "${L%.log}.judge"; rm -rf "$M"; cp -r "$S/mem_vvp" "$M"; sim="vvp/shadow($sim)"
                fi;;
      SAME*) rm -rf "$S/dump2.vcd" "$S/gs.trace" "$S/gen.log" "$S/vvp.log" "$S/mem_gen" "$S/mem_vvp" "$S/mv" "$S/mg" "$S/gen_stopped_head.log";;
    esac
  fi
  local h; h=$(head -1 "${L%.log}.judge")
  grep -q "VERDICT PASS" <<< "$h" || rm -rf "$M"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$MS" \
    "$(grep -oP 'VERDICT \K[\w-]+' <<< "$h")" "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" \
    "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" "$(grep -oP 'collision=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_array=\K\d+' <<< "$h")" "$(grep -oP 'ran=\K\d+' <<< "$h")" "$wall" "$sim" "$sh" >> "$OD/sweep.tsv"
  echo "$h"
}
SHADOW_MAX_S=10   # a hash-chosen shadow only for a generator run under this wall (owner 23:16 UTC); not a knob
export -f one; export B OD D G MS NW TCM STOPA VF GSTAMP RID SHADOW_MAX_S
printf '%s\n' "$@" | xargs -P "$J" -I{} bash -c 'one {}'
