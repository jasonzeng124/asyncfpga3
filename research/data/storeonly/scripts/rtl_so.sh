#!/bin/bash
# rtl_so.sh OUT [P] -- storeonly's zero-wire RTL checks (research/tools/suite/rtl_bench.sh's bench + C oracle, via the
# helper's copy rtl_bench_so.sh = rtl_bench.sh + an RTL_POST_EMIT hook + RTL_EXTRA_V), flow v30's bdc ENV, the four
# kernels whose emission changes; base = $SO_BASE (HEAD), patched = $SO_PATCHED (HEAD + storeonly.patch).
# Every run carries so_tools.py's monitor (entered vs landed at every memEnd of the store-only controller).
# Variants: base / so (patched) at nr 2 ps 0 and nr 1 ps 500 on the RTL vectors (K_rtl.hex, 4-5 calls); on the FARM
# vectors (K.hex, the calls the flow's gate runs: smaller, so the slowed runs finish): base_f / so_f, so_slow = the
# store's two new links slowed to 400 elements each (the store lags the loop by the links' depth); NEGATIVE CONTROLS
# (patched, WRONG ON PURPOSE): mut_end (uslt_join no longer waits for the store's completion) plain and slowed,
# mut_order (the station's address taken from the link's input) plain and with the DATA link slowed.
# (r2, 11:00-11:23 UTC, ran every variant on the RTL vectors: the 400-element runs took > 20 min each on the loaded node.)
# r3 (11:24-11:55 UTC): loop_path's 10 jobs and single_loop's first 5 at SLOWEL=400; r4: the rest at SLOWEL=200 (the
# 400-element runs of single_loop's 1002 stores would take ~15 min each on the loaded node).
# PREDICTION (written before the run): base / so / so_slow PASS with 0 FAIL somon lines; mut_end: FAIL somon (entered >
# landed at memEnd) at least when slowed -- the bench itself may still PASS (its array readback comes long after the
# end); mut_order: bench FAIL (wrong words) at least with the data link slowed.
# $3 (optional): a jobs file to run instead of the full list; SLOWEL: the slowed links' length (default 400 elements)
O=$(mkdir -p "$1" && cd "$1" && pwd); P=${2:-1}; JOBS=${3:-}; SLOWEL=${SLOWEL:-400}; X=/tmp/bot/tmp/storeonly/rtl/exp; S=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/storeonly/keep/scripts/so_tools.py
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 RTL_OPTIN=1"
declare -A LA=( [loop_path]=N7 [single_loop]=N7 [nested_loop]=N44 [if_convert]=N23 ) LD=( [loop_path]=N21__0 [single_loop]=N17__0 [nested_loop]=N43__0 [if_convert]=N15__0 )
run() { local k=$1 tag=$2 tree=$3 mode=$4 nr=$5 ps=$6 defs=$7 vs=$8; local t0=$(date +%s) line R
  R=$SO_PATCHED; [ $tree = base ] && R=$SO_BASE
  line=$(cd $R && env $FLOWENV TMPDIR=/tmp/bot/tmp/storeonly RTL_POST_EMIT="python3 $S post $mode" RTL_EXTRA_V=build/gen/so_mon.v ${defs:+RTL_DEFS="$defs"} \
    GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench_so.sh $k research/data/suite/vec/${k}$vs.hex $X/${k}${vs}_r$nr.exp $O/w/${k}_$tag $X/${k}${vs}_r$nr.mem 2>$O/w/${k}_$tag.err | tail -1)
  local f=$O/w/${k}_$tag/run.log
  echo "$k $tag tree=$tree mut=$mode nr=$nr ps=$ps defs=[${defs}] $(( $(date +%s) - t0 ))s so-links=$(grep -c 'emit: store-only controller' $O/w/${k}_$tag/emit.log 2>/dev/null) somon-FAIL=$(grep -c 'FAIL somon' $f 2>/dev/null) port-FAIL=$(grep -c 'FAIL bdc_memport' $f 2>/dev/null) :: $line :: $(grep -h 'SOMON-FINAL' $f 2>/dev/null | sed 's/^ *//')"; }
export -f run; export O X S FLOWENV
mkdir -p $O/w
{ for k in loop_path single_loop nested_loop if_convert; do
    SL="-DBD_SZ_BRIDGE_I_UDUT_ULINK_${LA[$k]}=$SLOWEL -DBD_SZ_BRIDGE_I_UDUT_ULINK_${LD[$k]}=$SLOWEL"; SD="-DBD_SZ_BRIDGE_I_UDUT_ULINK_${LD[$k]}=$SLOWEL"
    echo "$k base base none 2 0 - _rtl"
    echo "$k so so none 2 0 - _rtl"
    echo "$k so500 so none 1 500 - _rtl"
    echo "$k base_f base none 2 0 - _f"
    echo "$k so_f so none 2 0 - _f"
    echo "$k so_slow so none 2 0 ${SL// /@} _f"
    echo "$k mut_end so end 2 0 - _f"
    echo "$k mut_end_slow so end 2 0 ${SL// /@} _f"
    echo "$k mut_order so order 2 0 - _f"
    echo "$k mut_order_slowd so order 2 0 ${SD// /@} _f"
  done; } > $O/jobs_all.txt
if [ -n "$JOBS" ]; then cp "$JOBS" $O/jobs.txt; else cp $O/jobs_all.txt $O/jobs.txt; fi
run2() { local d=$7 v=$8; [ "$d" = - ] && d=""; [ "$v" = _f ] && v=""; run "$1" "$2" "$3" "$4" "$5" "$6" "${d//@/ }" "$v"; }
export -f run2
cat $O/jobs.txt | xargs -P $P -L 1 bash -c 'run2 "$@"' _ > $O/results_unsorted.txt
sort $O/results_unsorted.txt > $O/results.txt; echo DONE >> $O/results.txt
