#!/usr/bin/env bash
# worker.sh JOBS W -- a generic worker over JOBS (read top to bottom every time; edit it with tmp + mv only):
#   "front K FIXDIR ALGO CP"  -> sweep_cp.sh's single run: front_milp.sh into runs/K/ALGO_CP (skipped if line.txt exists)
#   "route K ARM SEED"        -> route_arm.sh into runs/K/ARM/route (skipped if sS/row.tsv exists)
# A job is claimed by mkdir runs/claims/<job>. Stops when runs/STOP exists, or at 04:30 UTC (nothing new starts).
export R=/tmp/bot/tmp/dynbuf/wt TMPDIR=/tmp/bot/tmp/dynbuf TC=$SHARED/research_tc/npnr_a18 MILP_TIMEOUT=300
J=$1; W=$2; RU=/tmp/bot/tmp/dynbuf/runs; SC=$SHARED/helpers/dynbuf/keep/scripts; F=$R/cloud/fixtures
mkdir -p $RU/claims
stop_at=$(date -u -d "2026-12-23 04:30:00" +%s)
while [ ! -e $RU/STOP ] && [ $(date +%s) -lt $stop_at ]; do
  got=""
  while read -r T K X Y Z; do
    [ -n "$K" ] || continue
    key=$(echo "$T $K $X $Y $Z" | tr ' /' '__')
    case $T in
      front) D=$RU/$K/${Y}_$Z; [ -s $D/line.txt ] && continue;;
      route) [ -s $RU/$K/$X/route/s$Y/row.tsv ] && continue; grep -q "| ok |" $RU/$K/$X/line.txt 2>/dev/null || [ "$X" = om ] || continue
             # later seeds reuse a FINISHED seed's synthesis; while an arm's first seed is still building, its other seeds wait
             # (01:05 fir om: a second job re-ran build38 for s1 in the same directory as the first; three runs collided)
             first=""; for r in $(ls $RU/$K/$X/route/s*/row.tsv 2>/dev/null); do
               d=$(dirname $r); [ -s $d/route/dynsil_top.json ] && { first=${d##*/s}; break; }; done
             if [ -z "$first" ] && ls -d $RU/claims/route_${K}_${X}_* > /dev/null 2>&1; then continue; fi
             # an arm whose exported circuit (hw md5) equals an arm already routed / claimed at this seed is not routed again
             # (table.py groups arms by hw md5)
             if [ "$X" != om ]; then hw=$(grep -oP '(?<=\| hw )\w+' $RU/$K/$X/line.txt); dup=""
               for l in $RU/$K/*/line.txt; do A=$(basename $(dirname $l)); [ "$A" = "$X" ] && continue
                 grep -q "| hw $hw" $l && ls -d $RU/claims/route_${K}_${A}_${Y}* > /dev/null 2>&1 && dup=$A; done
               [ -n "$dup" ] && continue; fi;;
      *) continue;;
    esac
    mkdir $RU/claims/$key 2>/dev/null || continue
    got=1; T0=$(date +%s)
    if [ $T = front ]; then
      mkdir -p $D; bash $SC/front_milp.sh $K $F/$X $D $Y $Z $RU/$K/freq_vec.csv > $D/line.txt 2>&1
      echo "$(date -u +%T) w$W front $K $Y $Z $(( $(date +%s) - T0 ))s: $(cut -d'|' -f3- $D/line.txt | cut -c1-170)"
      cat $D/line.txt >> $RU/$K/sweep.txt
    else
      D=$RU/$K/$X/route; mkdir -p $D
      if [ -n "$first" ] && [ "$first" != "$Y" ]; then bash $SC/route_arm.sh $RU/$K/$X $K $D $first $Y > $D/s$Y.lane.log 2>&1
      else bash $SC/route_arm.sh $RU/$K/$X $K $D $Y > $D/s$Y.lane.log 2>&1; fi
      echo "$(date -u +%T) w$W route $K $X s$Y $(( $(date +%s) - T0 ))s: $(grep -P "^$K\t$Y\t" $D/s$Y.lane.log | cut -f3-5,11 | tr '\t' ' ') $(grep -v -P "^$K\t" $D/s$Y.lane.log | tail -1 | cut -c1-120)"
    fi
    break
  done < $J
  [ -n "$got" ] || sleep 15
done
echo "w$W stopped $(date -u +%T)"
