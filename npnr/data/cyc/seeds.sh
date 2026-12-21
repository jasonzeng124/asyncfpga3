#!/bin/bash
# seeds.sh SEED...: the paired cycle-weight what-if at other placer seeds, one arm at a time per call: for each seed,
# research's v29 countloop_s1 spec with SEED=k (same start sizes, links, MLIR, ENV; nextpnr's sizer), built with tc/x34
# (base_sK), then the nets of ITS OWN critical cycle outside delay chains (cwnets.py) at weight 8, built with tc/cw
# (cw8_sK). Each arm starts only when MemAvailable >= 12 GB. One line per arm to stdout.
cd ~/dev2/proj/afpga-npnr; . ~/.venvs/afpga/bin/activate; C=scratch/cyc
gate() { while [ "$(awk '/MemAvailable/{print int($2/1048576)}' /proc/meminfo)" -lt 12 ]; do sleep 60; done; }
for k in "$@"; do
  S=$PWD/$C/countloop_seed$k.spec; sed "s/^SEED=.*/SEED=$k/" $C/countloop_s1.spec > $S
  gate; $C/fab.sh x34 $S base_s$k > $C/fab_base_s$k.txt 2>&1; echo "base_s$k $(date -u +%H:%M): $(tail -1 $C/fab_base_s$k.txt | cut -c1-90)"
  G=runs/cyc/fx/base_s$k/pc_worst/eventgraph; J=runs/cyc/fx/base_s$k/hw/bq_countloop_$k/countloop_bench_gen_routed.json
  python3 $C/cwnets.py $G $J 8 > $C/cw8_s$k.txt 2> $C/cw8_s$k.log || { echo "cwnets s$k FAILED"; continue; }
  gate; $C/fab.sh cw $S cw8_s$k NEXTPNR_NET_WEIGHTS=$PWD/$C/cw8_s$k.txt > $C/fab_cw8_s$k.txt 2>&1
  echo "cw8_s$k $(date -u +%H:%M): $(tail -1 $C/fab_cw8_s$k.txt | cut -c1-90) [$(cat $C/cw8_s$k.log)]"
done
echo DONE
