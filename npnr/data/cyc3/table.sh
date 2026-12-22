#!/bin/bash
# table.sh: the results table (markdown) from runs/cyc3/fx/* and the countloop base at runs/cyc/fx/base_ip
cd ~/dev2/proj/afpga-npnr
row() { # NAME K BASE RUNS NETS LINE
  local n=$1 k=$2 b=$3 ru=$4 nets=$5 line=$6
  local f=$ru/$n/pc_worst.txt; [ -f $f ] || return
  local P=$(grep -o 'P=[0-9]*' $f | head -1 | cut -d= -f2) V=$(grep -o 'VERDICT: [A-Z]*' $f | head -1 | cut -d' ' -f2)
  local lat=$(grep -o "fclk_ps=[0-9]* .*latmax=[0-9]*" $f | awk '{split($1,f,"="); for(i=1;i<=NF;i++) if($i ~ /^latmax=/){split($i,l,"="); s+=l[2]*f[2]/1000}} END{printf "%.0f", s}')
  local sdf=$(md5sum < $ru/$n/hw/bq_${k}_1/${k}_bench_gen.sdf | cut -c1-8)
  local d=$ru/$n/sizer/bq_${k}_1; local r=$(ls -d $d/r[0-9]* | sort -V | tail -1)
  local sz=$(grep -h "^bridge_i.udut.$line.udly	" $d/chains_final.tsv | cut -f2)
  local dt=$(grep -h "$line [0-9]* links joined" $r/ca/rule_0.31/report.txt | grep -o 'data [0-9]*' | head -1 | cut -d' ' -f2)
  local cyc=$(sed -n 's/^delay lines on the cycle: [0-9]*, \([0-9]*\) ps = \([0-9.]*\) %.*/\1 (\2 %)/p' scratch/cyc3/dp_$n.txt 2>/dev/null)
  local ls=$(grep -E "^  BD_SZ_" scratch/cyc3/dp_$n.txt 2>/dev/null | grep -v "not on this cycle" | awk '{m=$1; sub("BD_SZ_BRIDGE_I_UDUT_","",m); printf "%s %s, ", tolower(m), $(NF-4)}' | sed 's/, $//')
  echo "| $k | $n | $nets | $sdf | $P | $(awk -v a=$P -v b=$(cut -d' ' -f1 <<< $BP) 'BEGIN{printf "%+.1f", 100*(a-b)/b}') | $lat | $(awk -v a=$lat -v b=$BL 'BEGIN{printf "%+.1f", 100*(a-b)/b}') | $V | $line $sz, data $dt | $cyc | $ls |"
}
echo "| kernel | arm | weighted nets | sdf | P ps | dP % | latency ns | dlat % | bits | main line: elements, binding data @0.31 ps | lines on cycle ps (% of P) | cycle lines: elements |"
echo "|---|---|---|---|---|---|---|---|---|---|---|---|"
BP=16166; BL=2460
row base_ip countloop 0 runs/cyc/fx "- (tc/x34)" uxori3
row cw8_ip countloop 0 runs/cyc/fx "cycle 14 (cyc lever)" uxori3
row cl_dp8 countloop 0 runs/cyc3/fx "dp 19" uxori3
row cl_co8 countloop 0 runs/cyc3/fx "cone5 89" uxori3
BP=24114; BL=10860
row col_base collatz 0 runs/cyc3/fx "- (tc/x34)" uori2
for a in "col_dp8:dp 23" "col_cw8:cycle 21" "col_un8:dp+cycle 44" "col_co8:cone5 49" "col_cu8:cone5+cycle 70"; do row ${a%%:*} collatz 0 runs/cyc3/fx "${a#*:}" uori2; done
