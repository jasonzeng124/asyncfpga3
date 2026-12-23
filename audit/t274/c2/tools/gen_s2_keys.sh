#!/bin/bash
# gen_s2_keys.sh -- audit T274 C2: prime s2 at the CURRENT pin (the s1 run's pin worktree, ea374ddf62, with vdyn.sh's
# fixture copies), build + gls, then the generator with DYN38_STOP=0 (every call runs) on chosen (period, META) keys, so
# each DYNRES line (result, cycles, status, t=) can be compared with the old pin's vvp log of the same key.
set -uo pipefail
T8=/tmp/bot/t274/c2/run/s1/runs/t8; W=/tmp/bot/t274/c2/gen_s2; mkdir -p $W
cd $T8 && D=research/tools/dyn38
$D/build38.sh $SHARED/dyn38/front_val/prime prime $W 2 > $W/build.log 2>&1 || { echo build failed; exit 1; }
$D/gls38.sh $W $W/gls > $W/gls.log 2>&1 || { echo gls failed; exit 1; }
bash /tmp/bot/t274/c2/rs/research/tools/dyn38c/route_id.sh $W > $W/route_id.txt
DYN38_STOP=0 DYN38_META_SEED=0 DYN38_J=6 $D/sweep38.sh $W $W/sw_m0 5970 6510 6585 6635 6660 6745 > /dev/null 2>&1
DYN38_STOP=0 DYN38_META_SEED=1 DYN38_J=5 $D/sweep38.sh $W $W/sw_m1 6610 6635 6720 6745 6940 > /dev/null 2>&1
DYN38_STOP=0 DYN38_META_SEED=2 DYN38_J=2 $D/sweep38.sh $W $W/sw_m2 6635 6660 > /dev/null 2>&1
echo done > $W/done
