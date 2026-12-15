#!/usr/bin/env bash
# T265: cells/verify/skew.py -v on one routed SDF: old (29295c8753) with BD_SKEW_GATE_LAPS_OFF=1, new (c42537904d) with
# nothing, and old without it (the control: must differ wherever a bd_steer's lap matters).  The renamed line
# ("--gate-laps-off:" -> "lap cut:") is normalised.  usage: skew_cmp.sh SDF OUT
SDF=$1; O=$2; mkdir -p $O
(cd /tmp/bot/w_old/cells && env -i PATH=$PATH HOME=$HOME BD_SKEW_GATE_LAPS_OFF=1 python3 verify/skew.py $SDF -v > $O/old_cut.txt 2>&1; echo "exit $?" >> $O/old_cut.txt) &
(cd /tmp/bot/w_new/cells && env -i PATH=$PATH HOME=$HOME python3 verify/skew.py $SDF -v > $O/new.txt 2>&1; echo "exit $?" >> $O/new.txt) &
(cd /tmp/bot/w_old/cells && env -i PATH=$PATH HOME=$HOME python3 verify/skew.py $SDF -v > $O/old_nocut.txt 2>&1; echo "exit $?" >> $O/old_nocut.txt) &
wait
n() { sed -e 's/--gate-laps-off: no request walk/lap cut: no request walk/' -e 's#/tmp/bot/w_old/#W/#g; s#/tmp/bot/w_new/#W/#g' $1; }
echo "$(basename $(dirname $SDF)) lines $(wc -l < $O/new.txt) | old_cut=new: $(cmp -s <(n $O/old_cut.txt) <(n $O/new.txt) && echo SAME || echo DIFF) | old_nocut=new: $(cmp -s <(n $O/old_nocut.txt) <(n $O/new.txt) && echo SAME || echo "DIFF ($(diff <(n $O/old_nocut.txt) <(n $O/new.txt) | grep -c '^[<>]') lines)") | $(grep -m1 'lap cut:' $O/new.txt | sed 's/^ *//' | cut -c1-110)"
