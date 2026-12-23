#!/bin/bash
# dyn_cmp.sh -- per rebuilt Dynamatic row: farm hold / exact / fasm vs this rebuild's (patched hold_fast), coverage counts
cd /tmp/bot/tmp/rh_tmp/run17
for d in dyn_*; do r=${d#dyn_}; [ -f $d/result.txt ] || continue
  f=$(grep "^$r " ../farm_dyn.txt)
  fh=$(echo "$f" | grep -o 'hold=[A-Z]*' | cut -d= -f2); fe=$(echo "$f" | grep -o 'hold_exact_ps=[-0-9.]*' | cut -d= -f2); ff=$(echo "$f" | grep -o 'fasm_md5=[0-9a-f]*' | cut -d= -f2)
  t=$(head -1 $d/result.txt | tr ' ' '\n'); mh=$(echo "$t" | sed -n 's/^hold=//p'); me=$(echo "$t" | sed -n 's/^hold_exact_ps=//p'); mf=$(echo "$t" | sed -n 's/^fasm_md5=//p')
  k=$(echo "$t" | sed -n 's/^kernel=//p'); s=$(echo "$t" | sed -n 's/^seed=//p'); fo=$(echo "$t" | sed -n 's/^form=//p')
  c=$(grep 'coverage:' $d/hold.txt | sed 's/.*coverage: \([0-9]*\) UNCHECKED.*PS7 -> fabric endpoints \([0-9]*\); constant-fed endpoints \([0-9]*\).*/unchecked=\1 ps7=\2 const=\3/')
  u=$(grep -o '[0-9]* not reached' $d/hold.txt | cut -d' ' -f1)
  echo "row $r $k s$s $fo farm=$fh/$fe mine=$mh/$me fasm_same=$([ "$ff" = "$mf" ] && echo yes || echo NO:$ff/$mf) unreached=$u $c"
done
