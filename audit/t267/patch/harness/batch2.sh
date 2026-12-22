#!/bin/bash
# batch2.sh -- the rest of the kill-point sweeps after batch1's t01 / t03 (results/*.tsv); P=2 parallel cases.
# args of kills2.sh: TAG TABLE J MODE VAR N_MULTI STEP
H=$(cd "$(dirname "$0")" && pwd); T=$H/../tables; S1="1300.0 1290.0 1700.0 990.0 1000.0"; export P=${P:-2}
L=$H/../results/batch2.log; mkdir -p $H/../results
k() { $H/kills2.sh "$@" >> $L 2>&1; }
k t02_nonmono_j4_w_p $T/t02_nonmono.py 4 wrapper patched 20 1
k t04_meta2above_j4_w_p $T/t04_meta2above.py 4 wrapper patched 20 1
STAS="$S1" k t06_nometa_j4_w_p $T/t06_nometa.py 4 wrapper patched 20 1
k t08_random_j4_w_p $T/t08_random.py 4 wrapper patched 20 1
k t03_meta12_j4_w_orig $T/t03_meta12.py 4 wrapper orig 10 3
k t08_random_j4_w_orig $T/t08_random.py 4 wrapper orig 10 3
JS2=8 k t03_meta12_j4to8_w_p $T/t03_meta12.py 4 wrapper patched 20 2
JS2=8 k t02_nonmono_j4to8_w_p $T/t02_nonmono.py 4 wrapper patched 10 2
k t03_meta12_j4_i_p $T/t03_meta12.py 4 inplace patched 20 2
STAS="$S1" k t05_ladder20_j4_w_p $T/t05_ladder20.py 4 wrapper patched 10 3
STAS="$S1" k t05b_ladder30_j4_w_p $T/t05b_ladder30.py 4 wrapper patched 10 3
STAS="$S1" k t05c_noladder_j4_w_p $T/t05c_noladder.py 4 wrapper patched 10 1
k t07_negpass_j4_w_p $T/t07_negpass.py 4 wrapper patched 10 3
k t04_meta2above_j4_w_orig $T/t04_meta2above.py 4 wrapper orig 10 3
STAS="$S1" k t06_nometa_j4_i_p $T/t06_nometa.py 4 inplace patched 10 3
for s in 1 2 3 4; do HK_RSEED=$s k t08_random_r${s}_j8_w_p $T/t08_random.py 8 wrapper patched 30 4; done
k t08_random_j4_i_p $T/t08_random.py 4 inplace patched 20 3
echo "batch2 done $(date -u)" >> $L
