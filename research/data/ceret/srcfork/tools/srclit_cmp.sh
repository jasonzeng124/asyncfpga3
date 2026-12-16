#!/bin/bash
# srclit_cmp.sh -- srclit_u4r task vs its v24u4r control (CT array in the request), from origin/claude/cluster
cd /tmp/bot/repo && git fetch -q origin claude/cluster
eval "$(grep -E '^(KS|SS|AS|CT)=\(' research/cluster/requests/srclit_u4r.sh)"
g() { git show origin/claude/cluster:results/$1/$2/result.txt 2>/dev/null | head -1; }
f() { echo "$1" | grep -o "$2=[^ ]*" | head -1 | cut -d= -f2; }
for t in $(seq 1 36); do r=$(g srclit_u4r $t); [ -n "$r" ] || continue; c=$(g suite13t_s5a_v24u4r ${CT[$((t-1))]})
  rn=$(git show origin/claude/cluster:results/srclit_u4r/$t/draws.txt 2>/dev/null | grep -o "runts <150/500/1000 ps [0-9]*/[0-9]*/[0-9]*" | awk '{split($4,a,"/"); s+=a[3]} END {print s+0}')
  lit=$(git show origin/claude/cluster:results/srclit_u4r/$t/ceret_low.txt 2>/dev/null | awk -F'\t' '$1=="fast_min" && $13 ~ /usource/ && $2 ~ /ulink/' | wc -l)
  printf "%2d %-9s %s s%s %-4s %s luts %5s->%5s (%+5d) lat %6s->%6s (%+5.1f%%) P %5s->%5s ceret %s srclinks<500 %s runts %s\n" $t ${KS[$((t-1))]} ${AS[$((t-1))]} ${SS[$((t-1))]} \
    "$(f "$r" status)" "$(f "$r" rule)" "$(f "$c" luts)" "$(f "$r" luts)" $(( $(f "$r" luts) - $(f "$c" luts) )) "$(f "$c" lat_call_sum_ns)" "$(f "$r" lat_call_sum_ns)" \
    "$(echo "$(f "$r" lat_call_sum_ns) $(f "$c" lat_call_sum_ns)" | awk '{print ($1/$2-1)*100}')" "$(f "$c" P)" "$(f "$r" P)" "$(f "$r" ceret_int_ps)" "$lit" "$rn"
done
