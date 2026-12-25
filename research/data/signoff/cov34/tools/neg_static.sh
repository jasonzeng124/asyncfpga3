#!/usr/bin/env bash
# neg_static.sh NAME HWJSON XRAY LINKSPEC ADD_PS CORNER SUBSTR... -- cov34's route NEG of the static check: the patched tree's
# sign-off base run (cens_run.py, wt_cov34q = the final code) on the route's prjxray SDF and on a copy with ADD_PS on LINKSPEC's
# data pins (sdf_neg.py: the SAME defect file the GLS NEG reuses), then neg_cmp.py on the rows / gaps matching SUBSTR.
# Out: /tmp/bot/tmp/cov34/neg/NAME/
set -uo pipefail
NM=$1; J=$2; X=$3; LS=$4; ADD=$5; C=$6; shift 6
S=/tmp/bot/tmp/cov34/scripts; O=/tmp/bot/tmp/cov34/neg/$NM; mkdir -p $O
export TMPDIR=/tmp/bot/tmp/cov34_t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_FAST=1
[ -s $O/neg.sdf ] || python3 $S/sdf_neg.py $X $O/neg.sdf $J "$LS" $ADD > $O/sdf_neg.txt || exit 2
for t in clean:$X neg:$O/neg.sdf; do
  [ -s $O/${C}_${t%%:*}/result.json ] && continue
  taskset -c 21-23 python3 $S/cens_run.py /tmp/bot/tmp/wt_cov34q ${t#*:} $J $C $O/${C}_${t%%:*} > $O/${C}_${t%%:*}.out 2>&1
  rm -f $O/${C}_${t%%:*}/*.sdf
done
{ cat $O/sdf_neg.txt; python3 $S/neg_cmp.py $O/${C}_clean/result.json $O/${C}_neg/result.json "$@"; } > $O/$C.cmp.txt 2>&1
echo "$(date -u +%FT%TZ) neg_static $NM $C +$ADD $LS"; cat $O/$C.cmp.txt
