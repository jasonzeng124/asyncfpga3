#!/bin/bash
# seq.sh ARM:VARIANT:SPEC:WEIGHTS ... -- one fab.sh build per arm, each under the shared arm.lock (one local flow build
# at a time across sessions), in order. WEIGHTS "-" = none. Writes scratch/cyc3/fab_<arm>.txt; DONE at the end.
cd ~/dev2/proj/afpga-npnr
for a in "$@"; do IFS=: read -r arm v spec w <<< "$a"
  ex=(); [ "$w" != - ] && ex=(NEXTPNR_NET_WEIGHTS=$PWD/$w)
  vec=""; case $spec in *collatz_s1*) vec=research/data/eventgraph/gate/col18.hex;; esac
  echo "$arm queued $(date -u +%H:%M)"
  CYC3_VEC=$vec flock scratch/arm.lock nice -n 10 scratch/cyc3/fab.sh $v $spec $arm "${ex[@]}" > scratch/cyc3/fab_$arm.txt 2>&1
  echo "$arm end $(date -u +%H:%M): $(tail -1 scratch/cyc3/fab_$arm.txt | cut -c1-100)"
done
echo DONE
