#!/bin/bash
# seq5.sh: seed 5's weighted arm, alone (afpga 12-21 18:04: keep this session to ~4 cores). Waits until no fab.sh of
# mine runs (matched by its path in ps args: the scripts run as "bash", so pgrep -x fab.sh never matches) and 12 GB are
# available, then cw8_s5 with base_s5's own cycle nets (scratch/cyc/cw8_s5.txt).
cd ~/dev2/proj/afpga-npnr; C=scratch/cyc; k=5; S=$PWD/$C/countloop_seed$k.spec
while ps -eo args | grep -q "[s]cratch/cyc/fab.sh" || [ "$(awk '/MemAvailable/{print int($2/1048576)}' /proc/meminfo)" -lt 12 ]; do sleep 60; done
echo "cw8_s$k start $(date -u +%H:%M)"
$C/fab.sh cw $S cw8_s$k NEXTPNR_NET_WEIGHTS=$PWD/$C/cw8_s$k.txt > $C/fab_cw8_s$k.txt 2>&1
echo "cw8_s$k $(date -u +%H:%M): $(tail -1 $C/fab_cw8_s$k.txt | cut -c1-90) [$(cat $C/cw8_s$k.log)]"
echo DONE
