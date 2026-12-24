#!/usr/bin/env bash
# chk1_14.sh ID... -- m14 check 1: per reference round, research's Python at runs/m14/res (refm14.sh: so_dump.py at SLOW
# and FAST with every audit run dumped, merge_rules.py, the join dip gate, size_step.sh's R! tail, status), then
#   refvsrw: the m14 reference against rw's (runs/rw/ref/ID, the Python at 203da2033c2 + v34.1c parts = ea5c9fd7c4c's rule
#            files before the patch): status, per-corner verdict / sizes / negative_sized / signoff.txt, merged sizes /
#            negative_sized / dip.tsv, joindip.tsv, and every audit run's dump (scratch/m13/cmp_pydumps.py);
#   cmp14.sh (rulec_size --signoff compat, both corners, every run's rows with the how text, family W; verdict, sizes,
#            negative_sized, merge, dip gate) and round14.sh (rulec_round_compat, the whole round, hash check on);
#   for a1_r1 (the backslash fixture) also the negative control: m13's rulec_size (BIN=, CXD=runs/m14/cx13) and m13's
#            rulec_round_compat with --no-rev-check (RBIN=, RND=runs/m14/rnd13) against the same patched reference;
#   for tm_r1 / cl_r1 / a1_r1 the flow round (rulec_round, a1F) against the compat round.
# The cx dumps are deleted by cmp14.sh after their comparison.  Log runs/m14/chk1.log.  CPUs 4,5, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m14; S=$N/scratch/m14; RW=$N/runs/rw; M13=$N/runs/m13/npnr/xilinx/rulec
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/chk1.log; }
same() { cmp -s "$1" "$2" && echo SAME || echo DIFFER; }
for id in "$@"; do
  t0=$(date +%s)
  bash $S/refm14.sh $id >> $O/ref.log 2>&1
  R=$O/ref/$id
  [ -s $R/status.txt ] || { log "$id: NO REFERENCE status ($(tail -1 $O/ref.log))"; continue; }
  log "$id ref: $(cat $R/status.txt) in $(( $(date +%s) - t0 )) s; $(tr '\n' ';' < $R/time.txt | cut -c1-200); $(tr '\n' ' ' < $R/xray.log)"
  if [ -d $RW/ref/$id ]; then
    line=""; for f in status.txt rule_slow/verdict.tsv rule_fast/verdict.tsv rule_slow/sizes.vh rule_fast/sizes.vh rule_slow/negative_sized.tsv \
        rule_fast/negative_sized.tsv rule_slow/signoff.txt rule_fast/signoff.txt rule/sizes.vh rule/negative_sized.tsv rule/dip.tsv jd/joindip.tsv; do
      [ -e $RW/ref/$id/$f ] || [ -e $R/$f ] || continue; line+=" $f $(same $RW/ref/$id/$f $R/$f);"; done
    log "  vs rw's reference:$line"
    for c in slow fast; do
      python3 $N/scratch/m13/cmp_pydumps.py $RW/ref/$id/dump_$c $R/dump_$c > $O/pyd_${id}_$c.txt 2>&1
      log "  dumps $c (rw vs m14 Python): rc=$? $(tail -1 $O/pyd_${id}_$c.txt | cut -c1-200)"
    done
  fi
  bash $S/cmp14.sh $id "slow fast" a1 > $O/cmp_$id.txt 2>&1
  bash $S/round14.sh $id a1 > $O/round_$id.txt 2>&1
  log "  cmp: $(grep -c DIFFER $O/cmp_$id.txt) DIFFER / $(grep -c 'SAME' $O/cmp_$id.txt) SAME lines, $(grep -c 'RESULT SAME' $O/cmp_$id.txt) RESULT SAME; W rows $(grep '^W ' $O/cmp_$id.txt | awk '{s=s" "$4"/"$7} END{print s}')"
  log "  round: $(grep -c DIFFER $O/round_$id.txt) DIFFER / $(grep -c SAME $O/round_$id.txt) SAME; $(grep 'status.txt' $O/round_$id.txt | sed 's/^ *//'); $(head -1 $O/round_$id.txt | cut -c1-120)"
  grep DIFFER $O/cmp_$id.txt $O/round_$id.txt | head -8 | while read -r l; do log "    $l"; done
  if [ -s $N/runs/m13/cmp_$id.txt ]; then
    mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
      -e 's/[0-9.]+ s (wall|cpu)//g' -e 's/rc=([0-9]+) [0-9.]+ s:/rc=\1 <t>:/' -e 's#runs/(rw|m13|m14)/#runs/X/#g' -e 's/stage ([a-z]+) +[0-9.]+ s/stage \1 <t>/' "$1"; }
    log "  vs m13's cmp / round files (times, paths masked): cmp $(diff <(mask $N/runs/m13/cmp_$id.txt) <(mask $O/cmp_$id.txt) > $O/cmp_$id.vs13 2>&1 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/cmp_$id.vs13) lines)"), round $(diff <(mask $N/runs/m13/round_$id.txt | grep -v 'stage ') <(mask $O/round_$id.txt | grep -v 'stage ') > $O/round_$id.vs13 2>&1 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/round_$id.vs13) lines)")"
  fi
  if [ $id = a1_r1 ]; then
    BIN=$M13/rulec_size CXD=$O/cx13 bash $S/cmp14.sh $id "slow fast" a1 > $O/cmp13_$id.txt 2>&1
    log "  NEG m13 rulec_size: $(grep -c DIFFER $O/cmp13_$id.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp13_$id.txt) RESULT SAME; W rows $(grep '^W ' $O/cmp13_$id.txt | awk '{s=s" "$4"/"$7} END{print s}')"
    RBIN=$M13/rulec_round_compat RND=$O/rnd13 bash $S/round14.sh $id a1 --no-rev-check > $O/round13_$id.txt 2>&1
    log "  NEG m13 rulec_round_compat --no-rev-check: $(grep -c DIFFER $O/round13_$id.txt) DIFFER / $(grep -c SAME $O/round13_$id.txt) SAME; $(grep 'status.txt' $O/round13_$id.txt | sed 's/^ *//')"
    RBIN=$M13/rulec_round_compat RND=$O/rnd13h bash $S/round14.sh $id a1 > $O/round13h_$id.txt 2>&1
    log "  m13 rulec_round_compat, hash check on: $(head -1 $O/round13h_$id.txt | cut -c1-400)"
  fi
  case $id in tm_r1|cl_r1|a1_r1)
    bash $S/round14.sh $id a1F > $O/round_${id}F.txt 2>&1
    log "  flow round: $(head -1 $O/round_${id}F.txt | cut -c1-140); $(grep 'status.txt' $O/round_${id}F.txt | sed 's/^ *//')"
    for c in slow fast; do log "    $c verdict.tsv flow vs compat: $(same $O/rnd/${id}_a1/r${id#*_r}/ca/rule_$c/verdict.tsv $O/rnd/${id}_a1F/r${id#*_r}/ca/rule_$c/verdict.tsv)"; done
    grep -h -E 'residue' $O/rnd/${id}_a1F/round.txt $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "    residue: $l"; done ;;
  esac
  find $O/cx/$id $O/cx13 $O/rnd $O/rnd13 $O/rnd13h -name 'signoff_m*.sdf' -delete 2>/dev/null
  log "  $id done in $(( $(date +%s) - t0 )) s"
done
log "#### chk1 $* done"
