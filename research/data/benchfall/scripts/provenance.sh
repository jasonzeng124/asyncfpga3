#!/bin/bash
# provenance.sh -- helper benchfall: per rebuilt route, the farm task, nextpnr, the rebuild's sdf / trimmed fasm against
# the farm's (spec), and the base GLS run's kwin against the farm's kwin_<corner>.tsv (run-1 sum), at each corner run
B=/tmp/bot/tmp/bf
echo "| route | farm task | nextpnr | rebuild sdf / fasm (farm's) | smax base kwin = farm | meas base kwin = farm |"
echo "|---|---|---|---|---|---|"
for f in $B/wt/bfspec/*.spec; do
  n=$(basename $f .spec); q=$(head -1 $f | sed -n 's/.*results\/\([^ ]*\) (it.*/\1/p')
  ok=$(grep -o "OK -- sdf [0-9a-f]*, trimmed fasm [0-9a-f]*" $B/log/rb_$n.log 2>/dev/null | tail -1 | sed 's/OK -- sdf //; s/, trimmed fasm / \/ /')
  np=$(grep -o "nextpnr [0-9a-f]*" $B/log/rb_$n.log 2>/dev/null | tail -1 | cut -d' ' -f2)
  want="$(sed -n 's/^SDF=//p' $f) / $(sed -n 's/^FASM=//p' $f)"
  m=""; for c in smax meas; do
    g=$(grep -o 'kwin_call_sum_ps=[0-9]*' $B/gls/$n/${c}_base/log.txt 2>/dev/null | head -1 | cut -d= -f2)
    r=$(awk -F'\t' '!/^#/ {s += $4} END {print s}' $B/res/$n/kwin_$c.tsv 2>/dev/null)
    [ -z "$r" ] && r=$(git -C $B/wt show origin/claude/cluster:results/$q/kwin_$c.tsv 2>/dev/null | awk -F'\t' '!/^#/ {s += $4} END {print s}')
    if [ -z "$g" ]; then m="$m | not run"; elif [ "$g" = "$r" ]; then m="$m | $g = $r"; else m="$m | $g != $r MISMATCH"; fi
  done
  [ -n "$ok" ] && { [ "$ok" = "$want" ] && s="$ok (=)" || s="$ok != $want"; } || s="not rebuilt"
  echo "| $n | $q | ${np:--} | $s$m |"
done
