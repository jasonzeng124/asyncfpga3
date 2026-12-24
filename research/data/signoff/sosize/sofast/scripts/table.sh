#!/usr/bin/env bash
# table.sh [NAMES...] -- one row per route x arm x corner from res/NAME/<corner>/ (same files as collect.sh)
S=/tmp/bot/tmp/sof/res
NAMES=${*:-h_lfsrfind_1 p_lfsrfind_1 h_collatz_1 p_collatz_1 h_mul_example_1 p_mul_example_1 h_gather_4 p_gather_4}
printf '%-16s %-5s %-10s %-6s %-5s %-6s %-9s %-26s %-16s %-14s %-34s %s\n' route corner verdict cycles hf RAMB18 annot "stage clmin/holdmin" "stage late(max)" "stage open" "CAP min/clmin/holdmin/late(max)" kwin_ps
for n in $NAMES; do d=$S/$n
  for c in min worst max; do g=$d/$c/gate_$c.txt; [ -f $g ] || { echo "$n $c NOT RUN"; continue; }
    v=$(tail -1 $g); ver=$(echo "$v" | awk '{print $1, $2}'); cyc=$(echo "$v" | grep -o 'cycles [0-9]*' | cut -d' ' -f2)
    hf=$(echo "$v" | grep -q hold_fallback && echo YES || echo no)
    rb=$(echo "$v" | grep -o 'RAMB18 timing events [0-9]*' | awk '{print $4}'); rb=${rb:-0}
    an=$(echo "$v" | grep -o 'annotate [A-Z]* sdf-warn/err [0-9]*' | awk '{print $2"/"$4}')
    L=$(grep ' latch: ' $d/$c/sum_$c.txt); T=$(grep ' stages: ' $d/$c/sum_$c.txt)
    cl=$(echo "$L" | sed -n 's/.*least clmin \([0-9]*\) .*least holdmin \([0-9]*\) .*/\1\/\2/p')
    nl=$(echo "$T" | sed -n 's/.*late>0 on \([0-9]*\).*/\1/p'); ll=$(echo "$L" | sed -n 's/.*latest late \([0-9]*\).*/\1/p')
    no=$(echo "$T" | sed -n 's/.*open>0 on \([0-9]*\).*/\1/p'); lo=$(echo "$L" | sed -n 's/.*latest open \([0-9]*\).*/\1/p')
    C=$(sed 's/^[a-z]* cap: //' $d/$c/cap_$c.txt 2>/dev/null); cap=-
    [ -n "$C" ] && cap=$(echo "$C" | sed -n 's/.*least min \([0-9]*\) .*least clmin \([0-9]*\) .*least holdmin \([0-9]*\) *at.*late>0 on \([0-9]*\).*latest late \([0-9]*\).*/\1\/\2\/\3\/\4(\5)/p'); [ -n "$C" ] && echo "$C" | grep -q 'least holdmin  at' && cap=$(echo "$C" | sed -n 's/.*least min \([0-9]*\) .*least clmin \([0-9]*\) .*late>0 on \([0-9]*\).*latest late \([0-9]*\).*/\1\/\2\/-\/\3(\4)/p')
    kw=$(grep -o 'kwin_call_sum_ps=[0-9]*' $d/$c/env/$c/kwin.txt 2>/dev/null | cut -d= -f2)
    printf '%-16s %-5s %-10s %-6s %-5s %-6s %-9s %-26s %-16s %-14s %-34s %s\n' $n $c "$ver" "${cyc:-0}" $hf $rb "$an" "$cl" "$nl stage(s)($ll)" "$no($lo)" "$cap" "$kw"
  done
done
exit 0
