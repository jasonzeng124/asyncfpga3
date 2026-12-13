#!/usr/bin/env bash
# T262: the random campaign. fuzz_run.sh SEED0 COUNT: fuzz2.py kernels -> oracle (gen.py) -> frontend x2 (fe.sh) ->
# BASE / TF plain on every fixture -> TF jitter 1 where TF emitted -> NEG on every 3rd fixture where TF emitted.
T=$(dirname $(readlink -f $0)); W=${W:-/tmp/bot/t262}; RS=${RS:-/tmp/bot/rs}; P=${P:-14}
cd $T && python3 fuzz2.py $1 $2 0.5 > fuzz2_kernels.py
python3 $T/gen.py $RS $W 2 > $W/gen.log 2>&1 || { echo GEN-FAILED; tail -3 $W/gen.log; }
ks=$(python3 -c "import sys; sys.path.insert(0,'$T'); from fuzz2_kernels import KF; print(' '.join(KF))")
for k in $ks; do echo $k; done | xargs -P $P -I{} bash $T/fe.sh {} x2 > $W/fe_fuzz.txt 2>&1
for k in $ks; do for f in $W/fx/${k}_x2_*.mlir; do [ -f $f ] || continue; t=$(basename $f .mlir); t=${t#${k}_}
  echo "$k $t BASE plain"; echo "$k $t TF plain"; done; done > $W/jobs_fuzz.txt
xargs -P $P -L1 bash $T/run1.sh < $W/jobs_fuzz.txt > /dev/null 2>&1
grep -E "^tf[0-9]+ .* TF plain \| OWN" $W/results.txt | awk '{print $1, $2, "TF j1"}' > $W/jobs_fuzz2.txt
grep -E "^tf[0-9]+ .* TF plain \| OWN" $W/results.txt | awk 'NR % 3 == 0 {print $1, $2, "NEG plain"}' >> $W/jobs_fuzz2.txt
xargs -P $P -L1 bash $T/run1.sh < $W/jobs_fuzz2.txt > /dev/null 2>&1
echo FUZZDONE >> $W/results.txt
