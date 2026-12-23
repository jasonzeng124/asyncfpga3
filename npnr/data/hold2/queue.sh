#!/usr/bin/env bash
# queue.sh -- hold2's local checks, one after the other (each flow under scratch/arm.lock, nice 10), bulk in runs/hold2:
#  1. h2_off: countloop s1 (a21's lane cl_a) with tc/hold2 and research 08a7630309's UNPATCHED size_step.sh, hold fix off
#  2. h2_fix: the same with NEXTPNR_HOLD_FIX=1 (+ NEXTPNR_HOLD_REPORT)
#  3. hold_fast.py (scratch/hold/ref_hold.sh) on both routes; route_cmp.py h2_off vs h2_fix, and vs the hold helper's
#     replay clA_fix2
#  4. h2_pat: as 1 with research 08a7630309 + npnr/patches/rc/size_step.patch (runs/hold2/resb)
#  5. gate: the farm request's proof run locally: board_rebuild.sh v14_1b/binary_search.spec with TC=tc/hold2 from a
#     claude/npnr checkout (runs/hold2/gate): "sdf 27c6fabb, not 49bac850" expected
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1; Q=$D/runs/hold2; SP=repo/npnr/data/cyc/specs/countloop_s1.spec
H=lane/hw/bq_countloop_1; B=countloop_bench_gen
log() { echo "== $(date -u +%FT%TZ) $*" >> "$Q/queue.log"; }
log start
scratch/hold2/lane_h2.sh $SP h2_off tc/hold2 runs/hold2/res > $Q/h2_off.out 2>&1; log "h2_off rc $?"
scratch/hold2/lane_h2.sh $SP h2_fix tc/hold2 runs/hold2/res NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$Q/h2_fix/hold_report.tsv > $Q/h2_fix.out 2>&1; log "h2_fix rc $?"
for n in off fix; do
  scratch/hold/ref_hold.sh $Q/h2_$n/$H/${B}_routed.untrimmed.json $Q/h2_$n/$H/$B.sdf $Q/ref_$n > $Q/ref_$n.out 2>&1; log "ref_$n: $(tr '\n' ' ' < $Q/ref_$n.out)"
done
. ~/.venvs/afpga/bin/activate
python3 scratch/hold/route_cmp.py $Q/h2_off/$H/${B}_routed.untrimmed.json $Q/h2_fix/$H/${B}_routed.untrimmed.json > $Q/route_cmp_off_fix.txt 2>&1
python3 scratch/hold/route_cmp.py runs/hold/clA_fix2/routed.json $Q/h2_fix/$H/${B}_routed.untrimmed.json > $Q/route_cmp_clA_fix2_fix.txt 2>&1
log "route_cmp: $(head -1 $Q/route_cmp_off_fix.txt) | vs clA_fix2: $(head -1 $Q/route_cmp_clA_fix2_fix.txt)"
scratch/hold2/lane_h2.sh $SP h2_pat tc/hold2 runs/hold2/resb > $Q/h2_pat.out 2>&1; log "h2_pat rc $?"
[ -d $Q/gate_runs/wt/bq ] && git -C $D/repo worktree remove --force $Q/gate_runs/wt/bq
mkdir -p $Q/gate_runs
( cd $Q/gate && export BQ_RUNS=$Q/gate_runs BQ_LANE=bq XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 && . ~/.venvs/afpga/bin/activate &&
  TC=$D/tc/hold2 ALLOW_SLOW=1 flock $D/scratch/arm.lock nice -n 10 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec ) > $Q/gate_repro.txt 2>&1
log "gate rc $?: $(tail -1 $Q/gate_repro.txt); bench $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" $Q/gate_runs/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log 2>/dev/null | tail -1)"
log done
