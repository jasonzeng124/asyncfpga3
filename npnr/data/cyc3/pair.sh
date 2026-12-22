#!/bin/bash
# pair.sh: col_cw8 then col_cu8 under ONE hold of scratch/arm.lock (still one build at a time; two short collatz
# builds, ~15 min each, so another session's hour-long build does not split them).
cd ~/dev2/proj/afpga-npnr; V=research/data/eventgraph/gate/col18.hex
for a in col_cw8:cw8_collatz.txt col_cu8:cu8_collatz.txt; do arm=${a%%:*}; w=${a#*:}
  echo "$arm start $(date -u +%H:%M)"
  CYC3_VEC=$V nice -n 10 scratch/cyc3/fab.sh cw repo/npnr/data/cyc/specs/collatz_s1.spec $arm NEXTPNR_NET_WEIGHTS=$PWD/scratch/cyc3/$w > scratch/cyc3/fab_$arm.txt 2>&1
  echo "$arm end $(date -u +%H:%M): $(tail -1 scratch/cyc3/fab_$arm.txt | cut -c1-100)"
done; echo DONE
