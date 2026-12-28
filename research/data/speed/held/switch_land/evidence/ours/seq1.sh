#!/bin/bash
cd /tmp/bot/tmp/genbar/sw/t
./run1.sh neg GENSIM_SHADOW=force GENSIM_SHADOW_NEG=1
awk 'NR == 1 {$0 = "deadbeef"} {print}' /tmp/bot/tmp/genbar/wts/kernels/lfsrfind/vec.exp > /tmp/bot/tmp/genbar/sw/t/exp_bad.txt
EXPF=/tmp/bot/tmp/genbar/sw/t/exp_bad.txt ./run1.sh stopbad GENSIM_SHADOW=force
./run1.sh plain
