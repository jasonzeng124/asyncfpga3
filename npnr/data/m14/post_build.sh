#!/usr/bin/env bash
# post_build.sh -- (m14 copy of scratch/m13/post_build.sh) after runs/m14/builds.done: TC=<dir> cells/verify/toolchain.sh on
# tc/m14, tc/m14c, tc/m14t from claude/npnr's tree (repo/) and from the patched research tree (runs/m14/res),
# BD_TOOLCHAIN_LOG into runs/m14; the literals table (literals_m14.sh); the farm source path (srcchk_m14.sh); the build
# warnings outside upstream files.  CPUs 4,5, nice 10.  Log runs/m14/post_build.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14; S=$D/scratch/m14
while [ ! -e $O/builds.done ]; do sleep 20; done
for v in m14 m14c m14t; do for t in repo:$D/repo res:$D/runs/m14/res; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c 4,5 cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)"
done; done
for v in m14 m14c m14t; do echo "build/$v warnings: $(grep -c 'warning:' $D/build/$v/make.log) lines, in xilinx/: $(grep 'warning:' $D/build/$v/make.log | grep -c '/xilinx/'), files: $(grep -o '[^ /]*\.[ch][ch]*:[0-9]*:[0-9]*: warning' $D/build/$v/make.log | cut -d: -f1 | sort | uniq -c | tr '\n' ' ')"; done
echo "drivers warnings: $(grep -c 'warning:' $O/build_drivers.out)"
nice -n 10 taskset -c 4,5 bash $S/literals_m14.sh > $O/literals.txt 2>&1; echo "literals rc $?"
nice -n 10 taskset -c 4,5 bash $S/srcchk_m14.sh > $O/srcchk.txt 2>&1; echo "srcchk rc $?: $(cat $O/srcchk.txt)"
touch $O/post_build.done
