#!/bin/bash
# lat.sh NAME...: P and call latency (sum over bench batches of latmax x fclk, ns) of runs/cyc3/fx/NAME/pc_worst.txt
cd ~/dev2/proj/afpga-npnr
for n in "$@"; do f=runs/cyc3/fx/$n/pc_worst.txt; [ -f $f ] || continue
  grep -o "fclk_ps=[0-9]* .*latmax=[0-9]*" $f | awk -v n=$n -v P=$(grep -o 'P=[0-9]*' $f | head -1 | cut -d= -f2) \
    '{split($1,f,"="); for(i=1;i<=NF;i++) if($i ~ /^latmax=/){split($i,l,"="); s+=l[2]*f[2]/1000}} END{printf "%s P %d lat %.0f\n", n, P, s}'
done
