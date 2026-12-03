#!/bin/bash
# screen_part.sh PART TAG "EXPORTS"  -- a farm part, end to end, as A78 / A83 / A84:
#   1. its finished tasks from origin/claude/cluster (git archive) -> /tmp/a-work/cl_TAG
#   2. specs (B's mk_specs_all.py --mem --stagefix --cache cache_v11) -> /tmp/a-work/spec_TAG; memory specs get ABSOLUTE
#      SIZES / TRIMS paths (A83's process note: memtask resolves them against the cwd)
#   3. screen_one.sh per spec (board_rebuild / memtask, which run cells/verify/toolchain.sh; decode; draws; bandscreen),
#      4 at a time, the part's global exports set, from a directory two levels below /tmp
#   4. the table (mktable.py) and A82's arbiter report on every arbitrated port
set -uo pipefail
PART=$1; TAG=$2; EXPORTS=${3:-}
A=/tmp/a-work; CL=$A/cl_$TAG; SP=$A/spec_$TAG; OUT=$A/out_$TAG
mkdir -p $CL $SP $OUT $A/run_$TAG
( flock /tmp/a-work/.git_fetch.lock bash -c "cd /tmp/bot/repo && git fetch -q origin claude/cluster && git archive origin/claude/cluster results/$PART | tar -x -C $CL" )
python3 /tmp/bot/repo/formal/tools-B/auto/suite/mk_specs_all.py $A/rs14 $SP --mem --stagefix --cache research/data/autorw/cache_v11.tsv $CL/results/$PART > $A/run_$TAG/specs.log 2>&1
for s in $(grep -l '^MEM=1' $SP/*.spec 2>/dev/null); do
  sed -i -e "s#^SIZES=\.\./\.\./a-work/#SIZES=$A/#" -e "s#^TRIMS=\.\./\.\./a-work/#TRIMS=$A/#" $s
  for k in SIZES TRIMS; do v=$(sed -n "s/^$k=//p" $s); [ "$v" = - ] || [ -f "$v" ] || echo "MISSING $s $k $v" >> $A/run_$TAG/specs.log; done
done
echo "$(ls $SP/*.spec 2>/dev/null | wc -l) specs" >> $A/run_$TAG/specs.log
cd $A/run_$TAG
export RS=$A/rs14 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_AUTO_REWRITES=0 MUX=1
for e in $EXPORTS; do export "$e"; done
for s in $SP/*.spec; do [ -f "$s" ] || continue
  bash /tmp/bot/repo/formal/tools-A/race/screen_one.sh $s $OUT &
  while [ $(jobs -r | wc -l) -ge 4 ]; do sleep 10; done
done
wait
python3 /tmp/bot/repo/formal/tools-A/race/mktable.py $OUT $SP > $A/run_$TAG/table.tsv
for r in $OUT/*; do f=$r/bs/band/ramsafe.txt; [ -f $f ] && grep -q 'launch .*uarb' $f || continue
  sites=$(grep -o '^RAMB18_X[0-9]*Y[0-9]* .*launch [^ ]*uarb' $f | awk '{print $1}' | sort -u | tr '\n' ' ')
  python3 /tmp/bot/repo/formal/tools-A/race/lean_ramarb.py $r/bs/band/m $sites --kappa 1/20 --slices 4 --report-only > $A/run_$TAG/arb_$(basename $r).txt 2>&1
done
echo ALLDONE > $A/run_$TAG/done
