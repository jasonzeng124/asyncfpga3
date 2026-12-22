#!/bin/bash
# an.sh NAME K S RUNSDIR [BASE_LINES]: one arm's numbers -- sdf / P / verdict (fab_NAME.txt or pc_worst.txt), latency
# (lat.sh), its own critical cycle's lines and their data paths (dpnets.py, + BASE_LINES: another route's cycle lines,
# comma-separated macros), sizer summary, chain lengths. Writes scratch/cyc3/dp_NAME.txt / .json; prints a summary.
cd ~/dev2/proj/afpga-npnr; . ~/.venvs/afpga/bin/activate
N=$1; K=$2; S=$3; RU=${4:-runs/cyc3/fx}; BL=${5:-}
B=$RU/$N; RD=$(ls -d $B/sizer/bq_${K}_$S/r[0-9]* | sort -V | tail -1)
echo "== $N ($RD)"
grep -o 'P=[0-9]*\|VERDICT: [A-Z]*' $B/pc_worst.txt | tr '\n' ' '; echo " sdf $(md5sum < $B/hw/bq_${K}_$S/${K}_bench_gen.sdf | cut -c1-8)"
awk -v n=$N '{split($0,a,"/"); }' /dev/null
f=$B/pc_worst.txt; grep -o "fclk_ps=[0-9]* .*latmax=[0-9]*" $f | awk '{split($1,f,"="); for(i=1;i<=NF;i++) if($i ~ /^latmax=/){split($i,l,"="); s+=l[2]*f[2]/1000}} END{printf "latency %.0f ns\n", s}'
tail -1 $B/sizer/bq_${K}_$S/summary.txt
python3 scratch/cyc3/dpnets.py $RD $B/pc_worst/eventgraph 8 --lines "$BL" --report scratch/cyc3/dp_$N.txt --pairs scratch/cyc3/dp_$N.json > scratch/cyc3/dpn_$N.txt 2>/dev/null
sed -n '2,/^$/p' scratch/cyc3/dp_$N.txt | cut -c1-200
grep -h "^BD_SZ\|walked" scratch/cyc3/dp_$N.txt | sed 's/walked: launch \S* -> \(\S*\) level/-> \1 L/' | cut -c1-230
