#!/usr/bin/env bash
# builds_m15.sh -- build/m15, build/m15c, build/m15t (build_m15.sh, -j4 on CPUs 2-5), each timed; then toolchain.sh on each
# from claude/npnr's tree (repo/) and from research's landed tree (runs/m15/res2); warnings; versions.  Log runs/m15/v2/builds.log
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; S=$D/scratch/m15; mkdir -p $O
for v in m15c m15 m15t; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $S/build_m15.sh $v > $O/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $O/build_$v.out | tr '\n' ' ')"
done
for v in m15 m15c m15t; do for t in repo:$D/repo res2:$D/runs/m15/res2; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c 2-5 cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)"
done; done
for v in m15 m15c m15t; do echo "build/$v warnings: $(grep -c 'warning:' $D/build/$v/make.log) lines, in xilinx/: $(grep 'warning:' $D/build/$v/make.log | grep -c '/xilinx/'); version: $($D/tc/$v/openxc7/bin/nextpnr-xilinx --version 2>&1 | head -1); build==tc: $(cmp -s $D/build/$v/nextpnr-xilinx $D/tc/$v/openxc7/bin/nextpnr-xilinx && echo yes || echo NO)"; done
touch $O/builds.done
