#!/usr/bin/env bash
# T269: copy scripts + data (not the GLS work dirs / SDFs) into audit/t269/esplit/
E=/tmp/bot/t269/esplit; A=/tmp/bot/repo/audit/t269/esplit
mkdir -p $A/scripts $A/rows $A/ca $A/g $A/oracle $A/build
cp $E/scripts/*.sh $E/scripts/*.py $A/scripts/ 2>/dev/null
cp $E/rows/* $A/rows/
for d in p_g1 p_g772; do mkdir -p $A/ca/$d; cp $E/ca/$d/fastmin.txt $A/ca/$d/; cp $E/ca/$d/out/report.txt $A/ca/$d/ 2>/dev/null; done
cp $E/ca/paths_g1.* $A/ca/paths_g1.txt; cp $E/ca/paths_g772.* $A/ca/paths_g772.txt
cp $E/g/*.judge $E/g/points.txt $E/g/queue.txt $A/g/ 2>/dev/null
for f in $E/g/*.log; do b=$(basename $f .log); case $b in queue) continue;; esac
  # the GLS log minus the periodic monitor dumps, plus each monitor's LAST dump line per gate
  { grep -vE '^(STEERMON|PAIRMON|LATCHMON|LAUNCHMON) t=' $f
    grep -E '^(STEERMON|PAIRMON|LATCHMON|LAUNCHMON) t=' $f | awk '{k=$1" "$3; v[k]=$0} END{for (k in v) print v[k]}' | sort; } > $A/g/$b.log.txt
done
cp $E/oracle/*.c $E/oracle/*.h $E/oracle/*.hex $E/oracle/*exp_oracle $A/oracle/ 2>/dev/null
cp $E/build.log $E/toolchain.txt $E/sizer/summary.txt $A/build/ 2>/dev/null; cp $E/out/trim.log $A/build/ 2>/dev/null
cp $E/hw/md5.txt $A/build/hw_md5.txt; cp $E/test_r1/pathsum_br11.txt $A/build/r1_intermediate_route_br11_pathsum.txt 2>/dev/null
cp $E/patched/cells/verify/skew.py $A/scripts/skew_patched_copy.py
diff $E/src/cells/verify/skew.py $E/patched/cells/verify/skew.py > $A/scripts/skew_patch.diff
