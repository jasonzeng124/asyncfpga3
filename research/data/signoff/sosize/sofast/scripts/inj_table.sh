#!/usr/bin/env bash
# inj_table.sh NAME STAGE -- one row per injection tag of inj/NAME: verdict, cycles, the uco arcs' delay vs the corner's
# control (sum of the changed SDF arcs, tools/fr2.py), the named stage's monitor numbers, CAP stages if any
I=/tmp/bot/tmp/sof/inj/$1; ST=$2
ctl() { case $1 in min*) echo min0;; worst*) echo worstctl;; max*) echo max1;; esac; }
for t in min0 mininj min00 worstctl worstinj worst00 max1 maxinj max00; do o=$I/$t/out.txt; [ -f $o ] || continue
  v=$(tail -1 $I/$t/run/gate_env.txt | cut -d'|' -f1-2 | sed 's/ VERDICT: EQUIVALENT *//; s/ *| *annotate.*//')
  an=$(tail -1 $I/$t/run/gate_env.txt | grep -o 'annotate [A-Z]* sdf-warn/err [0-9]*' | awk '{print $2"/"$4}')
  c=$(ctl $t); fr=ctl; [ $t != $c ] && fr=$(python3 -I /tmp/bot/tmp/sof/tools/fr2.py $I/$c/run/env/env/annot.sdf $I/$t/run/env/env/annot.sdf | sed -n 's/.*ratio \([0-9.]*\).*/\1/p')
  s=$(grep "^env $ST " $o | sed 's/^env [^ ]* [A-Z]* //; s/rises=[0-9]* //; s/ first-[a-z]*=[0-9]*//g; s/enmin=[0-9]* //')
  echo "$t | uco arcs x$fr | $v | annot $an | $ST: $s"
  grep -E '^env \S+_ucap CAP ' $o | sed 's/^env /      /; s/ rises=[0-9]*//; s/ enmin=[0-9]*//; s/ openmax=[0-9]*//; s/ first-[a-z]*=[0-9]*//g; s/ open=[0-9]*//'
done
exit 0
