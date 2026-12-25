#!/usr/bin/env bash
# builds_m15b.sh -- m15b: rebuild build/m15prec, build/m15pre, build/m15pret IN PLACE (incremental; scratch/m15pre/build_m15pre.sh
# with FORCE=1: same configuration, same RULEC_ROUND_DEFS test-tree define) from runs/m15/npnr at npnr-m15's head, each
# refreshing tc/V's binary; then toolchain.sh on each from repo/ and from runs/m15/res, warnings, version.
# CPUS (default 4-5), J (default 2), nice 10.  Log runs/m15b/builds.log; done marker runs/m15b/builds.done.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15b; S=$D/scratch/m15pre; L=$O/builds.log
export CPUS=${CPUS:-4-5} J=${J:-2}
for v in m15prec m15pre m15pret; do
  if ls -l /proc/*/exe 2>/dev/null | grep -q "tc/$v/"; then echo "$v: a process uses tc/$v: skipped" >> $L; continue; fi
  n0=$(wc -l < $D/build/$v/make.log)
  t0=$(date +%s); echo "$v start $(date -u +%T)" >> $L
  FORCE=1 bash $S/build_m15pre.sh $v > $O/build_$v.out 2>&1; rc=$?
  echo "$v rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 $O/build_$v.out)" >> $L
  tail -n +$((n0 + 1)) $D/build/$v/make.log > $O/make_$v.log
  echo "  this build's make output: $(wc -l < $O/make_$v.log) lines, $(grep -c 'warning:' $O/make_$v.log) warning lines, in xilinx/: $(grep 'warning:' $O/make_$v.log | grep -c '/xilinx/'); compiled: $(grep -c 'Building CXX' $O/make_$v.log) files" >> $L
done
for v in m15pre m15prec m15pret; do for t in repo:$D/repo res:$D/runs/m15/res; do
  n=${t%%:*}; w=${t#*:}
  (cd $w && TC=$D/tc/$v BD_TOOLCHAIN_LOG=$O/toolchain_${v}_$n.log nice -n 10 taskset -c $CPUS cells/verify/toolchain.sh > $O/toolchain_${v}_$n.txt 2>&1); rc=$?
  echo "toolchain $v from $n: rc $rc, $(grep -c '^  ok' $O/toolchain_${v}_$n.txt) ok, $(grep -c -i 'missing\|fail' $O/toolchain_${v}_$n.txt) missing/fail, $(grep sha256 $O/toolchain_${v}_$n.txt)" >> $L
done; done
for v in m15pre m15prec m15pret; do echo "$v version: $($D/tc/$v/openxc7/bin/nextpnr-xilinx --version 2>&1 | head -1); sha256 $(sha256sum $D/tc/$v/openxc7/bin/nextpnr-xilinx | cut -d' ' -f1); build/ == tc/: $(cmp -s $D/build/$v/nextpnr-xilinx $D/tc/$v/openxc7/bin/nextpnr-xilinx && echo yes || echo NO)" >> $L; done
touch $O/builds.done
