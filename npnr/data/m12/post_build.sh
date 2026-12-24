#!/usr/bin/env bash
# post_build.sh -- after runs/m12/builds.done: TC=<dir> cells/verify/toolchain.sh on tc/m12, tc/m12c, tc/m12t from
# claude/npnr's tree (repo/) and from research c2d4f478bc3's (runs/v341b/res), BD_TOOLCHAIN_LOG into runs/m12; the
# literals table (literals_m12.sh); the farm source path (srcchk_m12.sh).  CPUs 4-5, nice 10.  Log runs/m12/post_build.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m12; S=$D/scratch/m12
while [ ! -e $O/builds.done ]; do sleep 20; done
for v in m12 m12c m12t; do for t in repo:$D/repo res:$D/runs/v341b/res; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c 4,5 cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)"
done; done
nice -n 10 taskset -c 4,5 bash $S/literals_m12.sh > $O/literals.txt 2>&1; echo "literals rc $?"
nice -n 10 taskset -c 4,5 bash $S/srcchk_m12.sh > $O/srcchk.txt 2>&1; echo "srcchk rc $?: $(cat $O/srcchk.txt)"
touch $O/post_build.done
