#!/bin/bash
# seq_ip.sh: the sized what-if pair, one arm at a time, each started only when MemAvailable >= 12 GB (the board agent's
# sizer rebuilds come first). Writes scratch/cyc/fab_<arm>.txt; DONE at the end of scratch/cyc/seq_ip.txt.
cd ~/dev2/proj/afpga-npnr; S=$PWD/scratch/cyc/countloop_s1.spec
for arm in base_ip cw8_ip; do
  while [ "$(awk '/MemAvailable/{print int($2/1048576)}' /proc/meminfo)" -lt 12 ]; do sleep 60; done
  echo "$arm start $(date -u)"
  if [ $arm = base_ip ]; then scratch/cyc/fab.sh x34 $S $arm > scratch/cyc/fab_$arm.txt 2>&1
  else scratch/cyc/fab.sh cw $S $arm NEXTPNR_NET_WEIGHTS=$PWD/scratch/cyc/cw8.txt > scratch/cyc/fab_$arm.txt 2>&1; fi
  echo "$arm end $(date -u): $(tail -1 scratch/cyc/fab_$arm.txt | cut -c1-120)"
done
echo DONE
