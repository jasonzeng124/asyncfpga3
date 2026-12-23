#!/bin/bash
# sweep.sh TREE OUTROOT ROUTES... : every config x band x route, 14 at a time
TREE=$1 O=$2; shift 2
declare -A CFG=([k0]="" [cut]="CA_IX_ACKCUT=1" [orC]="CA_IX_ORFACT=C" [orB]="CA_IX_ORFACT=B" [cutC]="CA_IX_ACKCUT=1 CA_IX_ORFACT=C" [cutCf]="CA_IX_ACKCUT=1 CA_IX_ORFACT=C CA_IX_ORFALL=1" [cutB]="CA_IX_ACKCUT=1 CA_IX_ORFACT=B")
for r in "$@"; do for k in "${!CFG[@]}"; do for b in 0.20 0.31; do echo "$r $k $b"; done; done; done | \
  xargs -P 14 -L 1 bash -c 'r=$0 k=$1 b=$2; declare -A CFG=([k0]="" [cut]="CA_IX_ACKCUT=1" [orC]="CA_IX_ORFACT=C" [orB]="CA_IX_ORFACT=B" [cutC]="CA_IX_ACKCUT=1 CA_IX_ORFACT=C" [cutCf]="CA_IX_ACKCUT=1 CA_IX_ORFACT=C CA_IX_ORFALL=1" [cutB]="CA_IX_ACKCUT=1 CA_IX_ORFACT=B"); env ${CFG[$k]} bash /tmp/fa/tools/run_ca.sh '"$TREE"' $r $b '"$O"'/$(basename $r)/${k}_$b --no-size'
echo ALLDONE
