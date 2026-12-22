#!/bin/bash
# batch1.sh -- the kill-point sweeps (results/*.tsv); P=2 parallel cases
H=$(cd "$(dirname "$0")" && pwd); T=$H/../tables; S1="1300.0 1290.0 1700.0 990.0 1000.0"; export P=${P:-2}
L=$H/../results/batch1.log; mkdir -p $H/../results
for t in t03_meta12 t02_nonmono t04_meta2above t05_ladder20 t05b_ladder30 t05c_noladder t06_nometa t07_negpass t08_random; do
  st=; case $t in t05*|t06*) st=$S1;; esac
  STAS="$st" $H/kills.sh ${t}_j4_w_p $T/$t.py 4 wrapper patched 20 >> $L 2>&1
done
for t in t03_meta12 t06_nometa t08_random; do STAS=$( [ $t = t06_nometa ] && echo "$S1" ) $H/kills.sh ${t}_j4_i_p $T/$t.py 4 inplace patched 20 >> $L 2>&1; done
for t in t03_meta12 t02_nonmono t08_random t05_ladder20; do st=; [ $t = t05_ladder20 ] && st=$S1; STAS="$st" JS2=8 $H/kills.sh ${t}_j4to8_w_p $T/$t.py 4 wrapper patched 20 >> $L 2>&1; done
for t in t03_meta12 t04_meta2above t08_random t06_nometa; do st=; [ $t = t06_nometa ] && st=$S1; STAS="$st" $H/kills.sh ${t}_j4_w_orig $T/$t.py 4 wrapper orig 20 >> $L 2>&1; done
for s in 1 2 3 4 5 6; do HK_RSEED=$s $H/kills.sh t08_random_r${s}_j8_w_p $T/t08_random.py 8 wrapper patched 30 >> $L 2>&1; done
echo "batch1 done $(date -u)" >> $L
