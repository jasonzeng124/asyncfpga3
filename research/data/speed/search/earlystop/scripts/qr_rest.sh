#!/bin/bash
# d6 (vvp PASS) stop + full, then d8 stop; d7 full runs separately (d7_bare.sh, line-buffered).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop; X=/tmp/bot/tmp/earlystop/qr
V=$WD/wt/kernels/quadrec/vec.hex
for a in d6:1:stop d6:0:full d8:1:stop; do IFS=: read r s n <<< "$a"
  echo "$(date -u +%FT%TZ) start $r $n"; $WD/scripts/ours_run.sh $X/$r quadrec $V $X/exp.txt $X/${r}_$n $s 36384; echo "$(date -u +%FT%TZ) end $r $n: $(cat $X/${r}_$n/verdict.txt)"; done
