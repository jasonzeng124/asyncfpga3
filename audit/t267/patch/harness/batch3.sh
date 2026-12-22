#!/bin/bash
# batch3.sh -- kill-point sweeps with kills3.sh (kill points up to the event count of a RESUMED first start, so the negctl /
# flip / sort events of start 1 are covered); t01 / t03 only get the late events batch1 missed (K0 = reference count + 1).
# args of kills3.sh: TAG TABLE J MODE VAR N_MULTI STEP
H=$(cd "$(dirname "$0")" && pwd); T=$H/../tables; S1="1300.0 1290.0 1700.0 990.0 1000.0"; export P=${P:-2}
L=$H/../results/batch3.log; mkdir -p $H/../results
k() { $H/kills3.sh "$@" >> $L 2>&1; }
K0=135 k t01_late_j4_w_p $T/t01_mono.py 4 wrapper patched 0 1
K0=234 k t03_meta12_late_j4_w_p $T/t03_meta12.py 4 wrapper patched 0 1
k t02_nonmono_j4_w_p $T/t02_nonmono.py 4 wrapper patched 20 1
k t04_meta2above_j4_w_p $T/t04_meta2above.py 4 wrapper patched 20 2
STAS="$S1" k t06_nometa_j4_w_p $T/t06_nometa.py 4 wrapper patched 20 2
k t08_random_j4_w_p $T/t08_random.py 4 wrapper patched 20 2
k t03_meta12_j4_w_orig $T/t03_meta12.py 4 wrapper orig 10 3
k t08_random_j4_w_orig $T/t08_random.py 4 wrapper orig 10 3
JS2=8 k t03_meta12_j4to8_w_p $T/t03_meta12.py 4 wrapper patched 20 3
JS2=8 k t02_nonmono_j4to8_w_p $T/t02_nonmono.py 4 wrapper patched 10 3
k t03_meta12_j4_i_p $T/t03_meta12.py 4 inplace patched 20 3
STAS="$S1" k t05_ladder20_j4_w_p $T/t05_ladder20.py 4 wrapper patched 10 4
STAS="$S1" k t05b_ladder30_j4_w_p $T/t05b_ladder30.py 4 wrapper patched 10 5
STAS="$S1" k t05c_noladder_j4_w_p $T/t05c_noladder.py 4 wrapper patched 10 1
k t07_negpass_j4_w_p $T/t07_negpass.py 4 wrapper patched 10 3
k t04_meta2above_j4_w_orig $T/t04_meta2above.py 4 wrapper orig 10 3
STAS="$S1" k t06_nometa_j4_i_p $T/t06_nometa.py 4 inplace patched 10 4
for s in 1 2 3; do HK_RSEED=$s k t08_random_r${s}_j8_w_p $T/t08_random.py 8 wrapper patched 30 5; done
echo "batch3 done $(date -u)" >> $L
