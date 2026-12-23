#!/usr/bin/env bash
# vvp38.sh -- vvp beside the compiled simulator in sweep38.sh (owner 2026-12-22 22:12 UTC, "switch to the compiled
# simulator NOW"; helper genbar, keep/switch_land). Two uses, both vvp exactly as this directory ran it before the switch:
#   vvp38.sh run BUILD_DIR LOG MEMOUT PERIOD META_SEED
#       (a) the FALLBACK: a period the generator refused by name (sweep38.sh), or every period of a route gls38.sh built for
#       vvp. (cd BUILD_DIR/gls && vvp -n run_baked.vvp +FCLK_PS ... +TEND=200000000 > LOG 2>&1), sweep38.sh's pre-switch line
#       (vvp's host has no +STOPEXP: the run is never stopped); run_baked.vvp is compiled first when missing, with gls38.sh's
#       pre-switch command under compile_slot.sh, once per route (flock BUILD_DIR/gls/.vvp38.lock). Exit 1 only when that
#       image cannot be built (sweep38.sh then writes the generator's pre-switch row, never a verdict); vvp's rc is ignored.
#   vvp38.sh shadow BUILD_DIR OUTDIR PERIOD META_SEED GENWORK
#       (c) the standing SHADOW check of the generator's run OUTDIR/pPERIOD_mMETA.{log,judge} + mem_pPERIOD_mMETA/ (GENWORK:
#       the gensim.sh WORK it ran from, BUILD_DIR/gls or a negative control's copy), compared at full level as
#       research/data/speed/gen/suite/dyn/dg_task.sh compares a fresh vvp (cmprun: the log byte for byte, the .judge, the
#       array dumps) plus one net-trace window as dg_task.sh's (iverilog with research/data/speed/gen/suite/zz_dump2.v, the
#       same binary's -trace, research/data/speed/gen/cmp_trace.py; [0, 3 us], or from the start of the first wrong call). A
#       run the host STOPPED (DYN38_STOP) is compared through the same binary and table run again without the stop (its
#       lines before DYNSTOP must be that run's first lines; SHADOW_SEL=1, a hash-chosen period: that rerun must take
#       under SHADOW_MAX_S = 10 s, else skipped(long) before any vvp). vvp is bounded at max(1800 s, 120 x the generator's
#       run (OUTDIR/pP_mM.wall)); cut there, its lines must be the generator's first lines (CUT, never SAME). Evidence in
#       OUTDIR/shadow_pP_mM/; prints ONE word: SAME(...) | DIFFERS(...) | CUT(...) | TOOL-FAILED(...) | skipped(long).
set -uo pipefail
cmd=$1; B=$(cd "$2" && pwd); D=$(cd "$(dirname "$0")" && pwd); R=$(cd "$D/../../.." && pwd); G=$R/cells/gls
GEN=$R/research/data/speed/gen
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
gargs() { echo "+FCLK_PS=$1 +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$2 +META_SEED=$3 +TEND=200000000"; }
image() {   # run_baked.vvp (gls38.sh's command before the switch), once per route
  ( flock 9
    [ -s "$B/gls/run_baked.vvp" ] && exit 0
    cd "$B/gls" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. \
        -o run_baked.vvp.tmp "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v 2>&1 \
        | grep -v 'procedural continuous' > vvp38_build.log
    [ -s run_baked.vvp.tmp ] && mv -f run_baked.vvp.tmp run_baked.vvp ) 9> "$B/gls/.vvp38.lock"
  [ -s "$B/gls/run_baked.vvp" ]
}
logok() { grep -q '\$finish called' "$1" 2>/dev/null && grep -qE '^(DYNSUMMARY |PSSUMMARY TIMEOUT)' "$1"; }   # dg_task.sh's
pfx() { python3 - "$1" "$2" <<'PX'
import sys   # dg_task.sh's pfx: the lines of $1 must be the first lines of $2
g = open(sys.argv[1], errors='replace').read().splitlines(); r = open(sys.argv[2], errors='replace').read().splitlines()
for i, l in enumerate(g):
    if i >= len(r) or r[i] != l:
        print('line %d differs' % (i + 1)); sys.exit()
print('same %d' % len(g))
PX
}
w_() { tr -s ' \t' '__' | cut -c1-"${1:-100}"; }
case $cmd in
run)
  L=$3; MO=$4; P=$5; MS=$6
  image || { echo "vvp38: run_baked.vvp not built: $(tail -1 "$B/gls/vvp38_build.log" 2>/dev/null)" > "$L"; exit 1; }
  # shellcheck disable=SC2046
  ( cd "$B/gls" && vvp -n run_baked.vvp $(gargs "$P" "$MO" "$MS") > "$L" 2>&1 ) || true   # judged as before the switch
  ;;
shadow)
  OD=$(cd "$3" && pwd); P=$4; MS=$5; GW=$(cd "$6" && pwd); N=p${P}_m$MS; L=$OD/$N.log; M=$OD/mem_$N; S=$OD/shadow_$N
  mkdir -p "$S"; export GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v
  dt=""
  # the generator's whole run: this one, or (stopped by DYN38_STOP) the same binary and table again without the stop
  if grep -q '^DYNSUMMARY .* stopped=1' "$L"; then
    rm -rf "$S/mem_gen"; mkdir -p "$S/mem_gen"; g0=$(date +%s%N)
    # shellcheck disable=SC2046
    ( cd "$B/gls" && "$R/research/tools/eventgraph/gensim.sh" run "$GW" $(gargs "$P" "$S/mem_gen" "$MS") > "$S/gen.log" 2> "$S/gen.err" ) \
      || { echo "TOOL-FAILED(gensim_rerun_without_the_stop_rc_$?)"; exit 0; }
    gms=$(( ($(date +%s%N) - g0) / 1000000 ))
    # owner 23:16 UTC: a hash-chosen shadow (SHADOW_SEL=1, sweep38.sh) only when the run vvp repeats took under 10 s
    if [ "${SHADOW_SEL:-2}" = 1 ] && [ "$gms" -ge $((${SHADOW_MAX_S:-10} * 1000)) ]; then
      echo "skipped: the generator's unstopped rerun took $gms ms >= ${SHADOW_MAX_S:-10} s; no vvp run" >> "$S/chosen.txt"
      echo "skipped(long)"; exit 0
    fi
    sed '/^DYNSTOP/,$d' "$L" > "$S/gen_stopped_head.log"; p=$(pfx "$S/gen_stopped_head.log" "$S/gen.log")
    [[ $p == same* ]] || dt=",stopped_run_not_the_whole_run's_prefix_($(echo "$p" | w_))"
  else
    cp "$L" "$S/gen.log"; rm -rf "$S/mem_gen"; cp -r "$M" "$S/mem_gen"
  fi
  logok "$S/gen.log" || { echo "TOOL-FAILED(generator_log_not_complete)"; exit 0; }
  python3 "$D/judge38.py" "$S/gen.log" "$B" "$B/est.txt" --memout "$S/mem_gen" > "$S/gen.judge" 2>&1
  image || { echo "TOOL-FAILED(run_baked.vvp_not_built:_$(tail -1 "$B/gls/vvp38_build.log" 2>/dev/null | w_ 80))"; exit 0; }
  gw=$(cat "$OD/$N.wall" 2>/dev/null || echo 0); lim=$((120 * gw)); [ "$lim" -ge 1800 ] || lim=1800
  rm -rf "$S/mem_vvp"; mkdir -p "$S/mem_vvp"; t0=$(date +%s)
  # shellcheck disable=SC2046
  ( cd "$B/gls" && timeout -k 30 "$lim" vvp -n run_baked.vvp $(gargs "$P" "$S/mem_vvp" "$MS") > "$S/vvp.log" 2>&1 )
  echo "vvp $(( $(date +%s) - t0 )) s (bound $lim s)" > "$S/vvp.wall"
  if ! logok "$S/vvp.log"; then
    p=$(pfx "$S/vvp.log" "$S/gen.log")
    if [[ $p == same* ]]; then echo "CUT(vvp_not_complete_after_${lim}s:_its_${p#same }_lines_=_the_generator's_first${dt:+;_${dt#,}})"
    else echo "DIFFERS(vvp_cut_after_${lim}s,_its_log_$(echo "$p" | w_)${dt:+;_${dt#,}})"; fi
    exit 0
  fi
  python3 "$D/judge38.py" "$S/vvp.log" "$B" "$B/est.txt" --memout "$S/mem_vvp" > "$S/vvp.judge" 2>&1
  cmp -s "$S/gen.log" "$S/vvp.log" || dt="$dt,log_line_$( { cmp "$S/gen.log" "$S/vvp.log" 2>&1 || true; } | head -1 | sed 's/.* //')"
  cmp -s "$S/gen.judge" "$S/vvp.judge" || dt="$dt,judge"
  diff -rq "$S/mem_gen" "$S/mem_vvp" > /dev/null 2>&1 || dt="$dt,mem"
  # the trace window (dg_task.sh's): from the start of the first wrong call (vvp's judge), else [0, 3 us]
  TRPS=3000000; TRMAX=40000000; TR0=0
  c=$(grep -m1 -oP '^  call \K\d+' "$S/vvp.judge" || true)
  if [ -n "$c" ] && [ "$c" -gt 0 ]; then TR0=$(grep -oP "^DYNRES call=$((c - 1)) .* t=\K\d+" "$S/vvp.log" | head -1); fi
  TR0=${TR0:-0}; TR1=$((TR0 + TRPS))
  ( flock 9
    [ -s "$B/gls/dump38.vvp" ] && exit 0
    cd "$B/gls" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. \
        -o dump38.vvp.tmp "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v "$GEN/suite/zz_dump2.v" 2>&1 \
        | grep -v 'procedural continuous' > dump38_build.log
    [ -s dump38.vvp.tmp ] && mv -f dump38.vvp.tmp dump38.vvp ) 9> "$B/gls/.dump38.lock"
  if [ ! -s "$B/gls/dump38.vvp" ]; then
    if [ -n "$dt" ]; then echo "DIFFERS(${dt#,};_trace_not_run:_dump38.vvp_not_built)"; else echo "TOOL-FAILED(trace:_dump38.vvp_not_built)"; fi; exit 0
  fi
  rm -rf "$S/mv" "$S/mg"; mkdir -p "$S/mv" "$S/mg"
  # shellcheck disable=SC2046
  ( cd "$S" && timeout -k 30 "$lim" vvp -n "$B/gls/dump38.vvp" $(gargs "$P" "$S/mv" "$MS") +DUMP_FROM=$TR0 +DUMP_TO=$TR1 > "$S/vvp_trace.log" 2>&1 )
  Bc=$(awk -v b="$TR1" -v mx="$TRMAX" 'd && /^#/ {t = substr($0, 2) + 0; if (t > b) exit; if (n >= mx) {print t - 1; exit}; next}
                                      d && /^[01xzXZ]/ {n++} /^\$enddefinitions/ {d = 1}' "$S/dump2.vcd" 2>/dev/null)
  [ -n "$Bc" ] && [ "$Bc" -gt "$TR0" ] && TR1=$Bc
  # shellcheck disable=SC2046
  ( cd "$B/gls" && "$(cat "$GW/gensim.bin")" -d "$GW/delays.bin" -trace "$S/gs.trace" -trace-from "$TR0" -trace-end "$TR1" \
      $(gargs "$P" "$S/mg" "$MS") > "$S/gs_trace.log" 2> "$S/gs_trace.err" )
  python3 "$GEN/cmp_trace.py" "$S/dump2.vcd" "$S/gs.trace" "$TR1" 10 > "$S/cmp_trace.txt" 2>&1
  t1=$(tail -1 "$S/cmp_trace.txt")
  case "$t1" in
    IDENTICAL) ;;
    DIFFERENT) dt="$dt,trace[$TR0,$TR1]:$(sed -n 's/.*nets differing \([0-9]*\).*/\1/p' "$S/cmp_trace.txt")_nets_differ,first_$(sed -n '2s/^ *first diff t=\([0-9]*\) \([^ ]*\) .*/t=\1_\2/p' "$S/cmp_trace.txt" | cut -c1-60)";;
    *) [ -n "$dt" ] || { echo "TOOL-FAILED(trace[$TR0,$TR1]:_cmp_trace.py:_$(echo "$t1" | w_ 60))"; exit 0; }; dt="$dt,trace:TOOL-FAILED";;
  esac
  if [ -z "$dt" ]; then echo "SAME(log,judge,mem,trace[$TR0,$TR1]:IDENTICAL)"; else echo "DIFFERS(${dt#,})"; fi
  ;;
*) echo "usage: vvp38.sh run BUILD_DIR LOG MEMOUT PERIOD META_SEED | shadow BUILD_DIR OUTDIR PERIOD META_SEED GENWORK" >&2; exit 2;;
esac
