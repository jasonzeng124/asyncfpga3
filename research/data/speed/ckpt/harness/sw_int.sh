#!/bin/bash
# sw_int.sh -- the real research/tools/dyn38/sweep38.sh (unchanged) + gensim.sh run, on prime s2's route, periods P1 P2:
# U_A uninterrupted with the unpatched simulator, U_B uninterrupted with the patched one (CK_PERIOD_S=30), K_B patched,
# SIGKILLed (whole session) once both runs hold a checkpoint, then sweep38.sh again on the periods without a row (what
# edge38.sh's untested() asks for). Rows compared: columns 1-12 and 15 (13 = wall seconds, 14 = the simulator stamp).
H=/tmp/bot/tmp/ck; R=/tmp/bot/tmp/wt_ckpt; SW=$R/research/tools/dyn38/sweep38.sh; O=$H/swint; P="15180 14100"
rm -rf $O; mkdir -p $O
cols() { sort -n -k1,1 "$1/sweep.tsv" | cut -f"$2"; }
export DYN38_J=2 DYN38_META_SEED=0
$SW $H/fx/pA $O/U_A $P > $O/U_A.out 2>&1
$SW $H/fx/pB $O/U_B $P > $O/U_B.out 2>&1
setsid $SW $H/fx/pB $O/K_B $P > $O/K_B1.out 2>&1 < /dev/null & pid=$!
until [ -e $O/K_B/mem_p15180_m0.ckpt ] && [ -e $O/K_B/mem_p14100_m0.ckpt ]; do sleep 0.5; kill -0 $pid 2>/dev/null || break; done
sleep 3; sid=$(ps -o sid= -p $pid | tr -d ' ')
echo "kill at $(date -u +%T): $(ls -la $O/K_B/*.ckpt 2>/dev/null | awk '{print $5, $9}' | tr '\n' ' ') rows $(wc -l < $O/K_B/sweep.tsv)" > $O/kill.txt
[ -n "$sid" ] && kill -9 $(ps -o pid= -s $sid) 2>/dev/null; wait $pid 2>/dev/null
miss=$(for p in $P; do awk -v p=$p '$1 == p && $2 == 0 {f = 1} END {exit !f}' $O/K_B/sweep.tsv || echo $p; done)
echo "rerun periods: $miss" >> $O/kill.txt
$SW $H/fx/pB $O/K_B $miss > $O/K_B2.out 2>&1
for p in $P; do echo "p$p .err: $(grep -h 'gensim: \(resumed\|checkpoint\)' $O/K_B/p${p}_m0.err | tr '\n' ' ')" >> $O/kill.txt; done
cat $O/kill.txt
echo "U_A vs U_B cols 1-12,15: $(cmp -s <(cols $O/U_A 1-12,15) <(cols $O/U_B 1-12,15) && echo SAME || echo DIFF)"
echo "U_B vs K_B cols 1-12,14,15: $(cmp -s <(cols $O/U_B 1-12,14,15) <(cols $O/K_B 1-12,14,15) && echo SAME || echo DIFF)"
echo "U_A vs K_B cols 1-12,15: $(cmp -s <(cols $O/U_A 1-12,15) <(cols $O/K_B 1-12,15) && echo SAME || echo DIFF)"
for p in $P; do for x in log judge; do
  echo "p$p .$x: A/B $(cmp -s $O/U_A/p${p}_m0.$x $O/U_B/p${p}_m0.$x && echo SAME || echo DIFF), B/K $(cmp -s $O/U_B/p${p}_m0.$x $O/K_B/p${p}_m0.$x && echo SAME || echo DIFF)"
done; done
echo "stamps: A $(cut -f14 $O/U_A/sweep.tsv | sort -u | tr '\n' ' ') B $(cut -f14 $O/U_B/sweep.tsv | sort -u | tr '\n' ' ')"
echo "walls (col 13): A $(cut -f1,13 $O/U_A/sweep.tsv | tr '\t\n' ': ') B $(cut -f1,13 $O/U_B/sweep.tsv | tr '\t\n' ': ') K $(cut -f1,13 $O/K_B/sweep.tsv | tr '\t\n' ': ')"
echo "ckpt files left: $(ls $O/*/*.ckpt* 2>/dev/null | wc -l)"
cut -f1-15 $O/K_B/sweep.tsv
