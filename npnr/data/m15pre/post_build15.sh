#!/usr/bin/env bash
# post_build15.sh -- (m15pre copy of scratch/m14/post_build.sh) after runs/m15/builds.done: TC=<dir> cells/verify/toolchain.sh
# on tc/m15pre, tc/m15prec, tc/m15pret from claude/npnr's tree (repo/) and from the combined tree (runs/m15/res),
# BD_TOOLCHAIN_LOG into runs/m15; the build warnings; the literals table (literals_m15.sh); the farm source path
# (srcchk_m15.sh).  CPUs (CPUS, default 6,7), nice 10.  Log runs/m15/post_build.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15; S=$D/scratch/m15pre; C=${CPUS:-6,7}
while [ ! -e $O/builds.done ]; do sleep 20; done
for v in m15pre m15prec m15pret; do for t in repo:$D/repo res:$D/runs/m15/res; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c $C cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)"
done; done
for v in m15pre m15prec m15pret; do echo "build/$v warnings: $(grep -c 'warning:' $D/build/$v/make.log) lines, in xilinx/: $(grep 'warning:' $D/build/$v/make.log | grep -c '/xilinx/'), files: $(grep -o '[^ /]*\.[ch][ch]*:[0-9]*:[0-9]*: warning' $D/build/$v/make.log | cut -d: -f1 | sort | uniq -c | tr '\n' ' ')"; done
echo "drivers warnings: $(grep -c 'warning:' $O/build_drivers.out)"
for v in m15pre m15prec m15pret; do echo "$v version: $($D/tc/$v/openxc7/bin/nextpnr-xilinx --version 2>&1 | head -1)"; done
nice -n 10 taskset -c $C bash $S/literals_m15.sh > $O/literals.txt 2>&1; echo "literals rc $?"
nice -n 10 taskset -c $C bash $S/srcchk_m15.sh > $O/srcchk.txt 2>&1; echo "srcchk rc $?: $(cat $O/srcchk.txt)"
touch $O/post_build.done
