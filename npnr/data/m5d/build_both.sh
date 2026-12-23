#!/usr/bin/env bash
# build_both.sh -- M5d: build_m5d.sh m5d, then m5dc (sequential, -j2 each), then toolchain.sh on each (claude/npnr's and the pin's)
D=$HOME/dev2/proj/afpga-npnr; L=$D/runs/m5d/build.log
for v in m5d m5dc; do
  echo "$(date -u +%FT%TZ) build $v start" >> $L
  if bash $D/scratch/m5d/build_m5d.sh $v >> $L 2>&1; then echo "$(date -u +%FT%TZ) build $v done" >> $L; else echo "$(date -u +%FT%TZ) build $v FAILED" >> $L; exit 1; fi
  for r in repo pin; do
    case $r in repo) V=$D/repo/cells/verify/toolchain.sh;; pin) V=$D/runs/r34/res/cells/verify/toolchain.sh;; esac
    TC=$D/tc/$v bash $V > $D/runs/m5d/toolchain_${v}_$r.txt 2>&1; echo "$(date -u +%FT%TZ) toolchain.sh ($r) on tc/$v: rc $?" >> $L
  done
done
echo "$(date -u +%FT%TZ) all done" >> $L
