#!/usr/bin/env bash
# chk_m15b.sh ID... -- m15b checks a-c on m15pre's reference rounds runs/m15/ref/ID (research's Python at the combined
# test tree runs/m15/res), with npnr-m15's rebuilt drivers (NEW, runs/m15/npnr/xilinx/rulec) and m15pre's own drivers
# kept before the rebuild (OLD, runs/m15b/old: elem_arc on LUT hops only, F' no-path vacuous):
#   a   regression, F' / elem_arc off: scratch/m15pre/cmp15.sh p1 (--no-fprime --no-elem-arc; rows with how text, families
#       E A B J C Ch S W F, verdict, signoff.txt, sizes, negative_sized, merge, dip gate against the Python) and
#       round15.sh p1 (rulec_round_compat, hash check ON); each output against m15pre's (runs/m15/cmp_ID_p1.txt,
#       round_ID_p1.txt), times masked
#   b   F' and elem_arc ON (the defaults), compat name orders, every audit run dumped: NEW (every through-cell hop) and
#       OLD (LUT hops only); cmp_cx.py: every run's F and F' rows, old against new; verdict / sizes / negative_sized;
#       census_nonlut.py on the route
#   c   NEW full: base-run F' rows (measured), verdict.tsv's F'-nopath (COVERED) / F'-unmeasured (GATE) lines; frdiag.py
#       (research's P3 diagnostic) at runs/m15/res on the same route and corner: its NA lines against the nopath list
# Out runs/m15b/cx/ID (base.tsv, verdict etc. kept, dumps deleted), runs/m15b/fr; log runs/m15b/chk.log.
# CPUS (default 6-7), nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m15b; S=$N/scratch/m15b; S15=$N/scratch/m15pre; C=${CPUS:-6-7}
NEW=$N/runs/m15/npnr/xilinx/rulec/rulec_size; OLD=$O/old/rulec_size; RES=$N/runs/m15/res
FRD=$RES/research/data/signoff/polf/tools/frdiag.py
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1 CPUS=$C
log() { echo "$(date -u +%T) $*" >> $O/chk.log; }
mt() { sed -E -e 's/ rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/ rc=\1/' -e 's/^(== .* round rc=[0-9]+) .*: /\1: /' \
  -e 's#runs/m15b/#runs/m15/#g' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/T/' "$1"; }
runfull() { # BIN TAG CORNER
  local B=$1 tag=$2 c=$3 R=$N/runs/m15/ref/$id T=$O/cx/$id P PD="" I=${id#*_r}
  P=$R/rule_$c; [ -s $P/signoff_rows.tsv ] || P=$R/base_$c
  case $id in pr_r*) [ "$I" -gt 1 ] && [ -s $N/runs/m15/ref/pr_r$((I-1))/rule/dip.tsv ] && PD=$N/runs/m15/ref/pr_r$((I-1))/rule/dip.tsv ;; esac
  local D=$T/${tag}_$c; rm -rf $D; mkdir -p $D
  /usr/bin/time -f "%e s" -o $D.time nice -n 10 taskset -c $C $B --signoff $c --xray $R/route/pnr/soak_xray.sdf \
    --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh --out $D --netsplit $P/netsplit.json --so-dump $D/dump \
    --py-round --line-order canonical --set-order canonical --route $R/route --prefix bridge_i.udut. --pad-stall 10 \
    ${PD:+--dip $PD} > $D.err 2>&1
  echo $?
}
for id in "$@"; do
  t0=$(date +%s); R=$N/runs/m15/ref/$id; T=$O/cx/$id; mkdir -p $T $O/fr
  [ -s $R/status.txt ] || { log "$id: no reference"; continue; }
  # --- a: regression with F' / elem_arc off
  CXD=$O/cx bash $S15/cmp15.sh $id "slow fast" p1 --no-fprime --no-elem-arc > $O/cmp_${id}_p1.txt 2>&1
  log "$id a p1: $(grep -c 'RESULT SAME' $O/cmp_${id}_p1.txt)/2 RESULT SAME, $(grep -c DIFFER $O/cmp_${id}_p1.txt) DIFFER lines; F rows: $(grep -E '^F +checked' $O/cmp_${id}_p1.txt | awk '{printf "%s/%s ", $7, $4}'); vs m15pre's cmp file (times masked): $(diff <(mt $N/runs/m15/cmp_${id}_p1.txt) <(mt $O/cmp_${id}_p1.txt) > $O/cmp_${id}_p1.vs15 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/cmp_${id}_p1.vs15) lines)")"
  if [ $id != if3_r1 ]; then
    RND=$O/rnd bash $S15/round15.sh $id p1 --no-fprime --no-elem-arc > $O/round_${id}_p1.txt 2>&1
    log "$id a round: $(head -1 $O/round_${id}_p1.txt | sed -E 's/ [0-9.]+ s wall.*KB//' | cut -c1-120); $(grep -c SAME $O/round_${id}_p1.txt) SAME / $(grep -c DIFFER $O/round_${id}_p1.txt) DIFFER; vs m15pre's round file (times masked): $(diff <(mt $N/runs/m15/round_${id}_p1.txt) <(mt $O/round_${id}_p1.txt) > $O/round_${id}_p1.vs15 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/round_${id}_p1.vs15) lines)")"
    find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
  fi
  # --- b / c: F' and elem_arc on, NEW against OLD
  for c in slow fast; do
    rn=$(runfull $NEW full $c); ro=$(runfull $OLD oldfull $c)
    cp $T/full_$c/dump/base.tsv $T/full_$c.base.tsv 2>/dev/null; cp $T/oldfull_$c/dump/base.tsv $T/oldfull_$c.base.tsv 2>/dev/null
    python3 $S/cmp_cx.py $T/oldfull_$c/dump $T/full_$c/dump "F,F'" > $T/cmpx_$c.txt 2>&1
    log "$id b $c: rc new $rn old $ro ($(cat $T/full_$c.time) / $(cat $T/oldfull_$c.time)); $(grep -E '^(runs|F |F. )' $T/cmpx_$c.txt | tr '\n' ';' | tr -s ' ') $(tail -1 $T/cmpx_$c.txt)"
    grep '^MOVED' $T/cmpx_$c.txt | head -8 | while read -r l; do log "    $l"; done
    for f in sizes.vh negative_sized.tsv verdict.tsv signoff.txt; do
      line="$f new vs old: $(cmp -s $T/oldfull_$c/$f $T/full_$c/$f && echo SAME || echo "DIFFER (-$(diff $T/oldfull_$c/$f $T/full_$c/$f | grep -c '^<') +$(diff $T/oldfull_$c/$f $T/full_$c/$f | grep -c '^>'))")"
      line+="; old vs m15pre's full: $(cmp -s $N/runs/m15/cx/$id/full_$c/$f $T/oldfull_$c/$f && echo SAME || echo DIFFER)"
      log "    $line"
    done
    diff $T/oldfull_$c/verdict.tsv $T/full_$c/verdict.tsv | grep '^[<>]' | grep -v "F'-nopath" | cut -c1-220 | head -4 | while read -r l; do log "    verdict diff not F'-nopath: $l"; done
    # c: counts
    nm=$(awk -F'\t' '$2=="F'"'"'" && $3=="ok"' $T/full_$c.base.tsv | wc -l)
    nmo=$(awk -F'\t' '$2=="F'"'"'" && $3=="ok"' $T/oldfull_$c.base.tsv | wc -l)
    np=$(grep -c "G F'-nopath" $T/full_$c/verdict.tsv); nu=$(grep -c "G F'-unmeasured" $T/full_$c/verdict.tsv)
    grep "G F'-nopath" $T/full_$c/verdict.tsv | awk -F'\t' '{split($4, a, " "); print a[3]}' | sort > $T/nopath_$c.txt
    grep "G F'-unmeasured" $T/full_$c/verdict.tsv | awk -F'\t' '{split($4, a, " "); print a[3]}' | sort > $T/unmeas_$c.txt
    nfp=$(awk -F'\t' '$1=="GATE" && $2=="F'"'"'"' $T/full_$c/verdict.tsv | wc -l)
    # frdiag (research's P3 diagnostic) on the same route and corner
    W=$O/fr/wd_${id}_$c; rm -rf $W; mkdir -p $W
    nice -n 10 taskset -c $C python3 $FRD $RES $R/route/pnr/soak_xray.sdf $R/route/pnr/soak_routed.json $c $W > $O/fr/${id}_$c.tsv 2> $O/fr/${id}_$c.err
    rm -rf $W
    awk -F'\t' '!/^#/ && NF >= 9 && $8 == "NA" {print $2}' $O/fr/${id}_$c.tsv | sort > $O/fr/${id}_$c.na.txt
    nb=$(awk -F'\t' '!/^#/ && NF >= 9 && $8 == "NA" && $7 == "NA"' $O/fr/${id}_$c.tsv | wc -l)
    nfr=$(awk -F'\t' '!/^#/ && NF >= 9 && $8 != "NA"' $O/fr/${id}_$c.tsv | wc -l); nfo=$(awk -F'\t' '!/^#/ && NF < 9' $O/fr/${id}_$c.tsv | wc -l)
    log "  $id c $c: F' measured $nm (old $nmo), F'-nopath $np, F'-unmeasured $nu, F' gating rows $nfp; frdiag: lines $((nfr + $(wc -l < $O/fr/${id}_$c.na.txt) + nfo)), measured $nfr, NA $(wc -l < $O/fr/${id}_$c.na.txt) (blind NA too: $nb), other $nfo; nopath list = frdiag NA list: $(cmp -s <(sed 's/^bridge_i\.udut\.//' $T/nopath_$c.txt | sort) <(sed 's/^bridge_i\.udut\.//' $O/fr/${id}_$c.na.txt | sort) && echo YES || echo NO); nopath: $(sed 's/^bridge_i\.udut\.//' $T/nopath_$c.txt | tr '\n' ' ')"
    rm -rf $T/full_$c/dump $T/oldfull_$c/dump
  done
  log "  $id census: $(python3 $S/census_nonlut.py $R/route/pnr/soak_xray.sdf | cut -c1-500)"
  find $O/cx/$id $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
  log "  $id done in $(( $(date +%s) - t0 )) s"
done
log "#### chk_m15b $* done"
