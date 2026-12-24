#!/usr/bin/env bash
# post_build.sh -- (m13 copy of scratch/m12/post_build.sh) after runs/m13/builds.done: TC=<dir> cells/verify/toolchain.sh on
# tc/m13, tc/m13c, tc/m13t from claude/npnr's tree (repo/) and from the patched research tree (runs/rw/res),
# BD_TOOLCHAIN_LOG into runs/m13; the literals table (literals_m13.sh); the farm source path (srcchk_m13.sh); the build
# warnings outside upstream files.  CPUs 6-7, nice 10.  Log runs/m13/post_build.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13; S=$D/scratch/m13
while [ ! -e $O/builds.done ]; do sleep 20; done
for v in m13 m13c m13t; do for t in repo:$D/repo res:$D/runs/rw/res; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c 6,7 cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)"
done; done
for v in m13 m13c m13t; do echo "build/$v warnings: $(grep -c 'warning:' $D/build/$v/make.log) lines, in xilinx/: $(grep 'warning:' $D/build/$v/make.log | grep -c '/xilinx/'), files: $(grep -o '[^ /]*\.[ch][ch]*:[0-9]*:[0-9]*: warning' $D/build/$v/make.log | cut -d: -f1 | sort | uniq -c | tr '\n' ' ')"; done
echo "drivers warnings: $(grep -c 'warning:' $O/build_drivers.out)"
nice -n 10 taskset -c 6,7 bash $S/literals_m13.sh > $O/literals.txt 2>&1; echo "literals rc $?"
nice -n 10 taskset -c 6,7 bash $S/srcchk_m13.sh > $O/srcchk.txt 2>&1; echo "srcchk rc $?: $(cat $O/srcchk.txt)"
touch $O/post_build.done
