#!/bin/bash
# summarize.sh: bench_sta.py (the deliverable) on every route's smax / min env -> sta/<route>/bs_<corner>.txt + one table
WT=/tmp/bot/tmp/wt_benchclk; S=/tmp/bot/tmp/benchclk/sta
printf "route\tcorner\tsdf\tsetup_fail\tworst_setup_ps\treq_ps\tperiod_ps\thold_fail\tworst_hold_ps\tverdict_regs_worst_setup\tverdict_regs_worst_hold\tfailing_flops_reaching_verdict\tfailing_regs\n"
for d in $S/*/; do
  n=$(basename $d); grep -q '^OK' $d/status.txt 2>/dev/null || continue
  K=$(echo "$n" | sed 's/^[a-z0-9]*_//; s/_s[0-9]*$//'); SD=$(sed -n 's/.*sdf \([0-9a-f]*\),.*/\1/p' $d/status.txt)
  J=/tmp/bot/tmp/benchclk/bq/hw/bq_${K}_${n##*_s}/${K}_bench_gen_routed.json
  for c in smax min; do
    taskset -c 54 python3 $WT/cells/gls/ps/bench_sta.py $d/$c "$J" > $d/bs_$c.txt 2>&1
    B=$(grep '^BENCHSTA' $d/bs_$c.txt); V=$(grep '^VERDICT' $d/bs_$c.txt)
    f() { echo "$B" | sed -n "s/.*\b$1=\([-0-9]*\).*/\1/p"; }
    vs=$(echo "$V" | sed -n 's/.*worst setup slack \([-0-9]*\) ps.*/\1/p'); vh=$(echo "$V" | sed -n 's/.*worst hold slack \([-0-9]*\) ps.*/\1/p')
    vf=$(echo "$V" | sed -n 's/.*failing flops among those \([0-9]*\).*/\1/p')
    regs=$(grep '^SETUP FAIL\|^HOLD FAIL' $d/bs_$c.txt | sed -n 's/.*(\(.*\)) needs.*/\1/p' | sed 's/\[[0-9]*\]//; s/bridge_i\.//' | sort | uniq -c | awk '{printf "%s%s:%d", (NR>1?",":""), $2, $1}')
    printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" "$n" "$c" "$SD" "$(f setup_fail)" "$(f worst_setup_ps)" "$(f req_ps)" "$(f period_ps)" "$(f hold_fail)" "$(f worst_hold_ps)" "$vs" "$vh" "$vf" "${regs:--}"
  done
done
