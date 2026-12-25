#!/bin/bash
# eval_trial.sh LABEL BASEKERNEL_SEED (e.g. cl1_cnen countloop_s1): pull.py on a trial's route + graph, timed against
# the base route's binding loop; one summary line per trial
. ~/.venvs/afpga/bin/activate
P=${P13:-~/dev2/proj/afpga-npnr/runs/place13}; L=$1; B=$2
cd $P/rs
J=$(ls $P/trials/$L/*_routed.json)
python3 ../../../scratch/place13/pull.py --json $J --graph $P/trials/$L/graph --ref-graph research/data/h13b/loops/graphs/${B}_max --out $P/out/trial_$L --quiet > /dev/null 2>&1 || { echo "$L pull FAILED"; exit 1; }
S=$P/out/trial_$L.summary.txt
per=$(grep -o "period [0-9]* ps" $S | head -1 | awk '{print $2}')
hs=$(grep -o "handshake wire [0-9]* ps ([0-9.]* % of P)" $S | head -1)
fr=$(grep -o "of which free[^0-9]*[0-9]* ps" $S | grep -o "[0-9]* ps")
ref=$(grep "reference route" $S | grep -o "[0-9]* handshake arcs.*like for like)")
allc=$(grep "^all channels" $S | grep -o "handshake wire [0-9]* ps" | grep -o "[0-9]*")
ench=$(grep "^all channels" $S | grep -o "SA [0-9]* ps ([0-9]* %), HeAP [0-9]* ps ([0-9]* %)")
ncy=$(($(wc -l < $P/out/trial_$L.channels.tsv)-1))
md5=$(cat $P/trials/$L/md5.txt 2>/dev/null | head -1 | cut -c1-8)
stages=$(awk -F'\t' 'NR==2{print $9" via "$10}' $P/out/trial_$L.channels.tsv | cut -c1-120)
echo "$L P=$per | own loop $hs, free $fr | base loop's arcs: $ref | all $ncy cycles hs wire $allc ($ench) | binding stages $stages | sdf $md5"
