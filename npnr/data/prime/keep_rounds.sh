#!/usr/bin/env bash
# keep_rounds.sh NAME [STOP_HHMM] -- beside lane_prime.sh NAME: keeps each sizer round of runs/prime/NAME as size_step.sh
# leaves it, before nextpnr goes on (hard links, so nothing the lane deletes later is lost), and checks each kept round
# with chk_round.sh, one at a time, as soon as it is kept.
#   - rN/xray.sdf (the Python's own input; size_step.sh deletes it at the end of the round) is hard-linked to
#     keep/rN.xray.sdf as soon as it appears (same inode: complete once xray_delay.py is done);
#   - when rN/status.txt appears (size_step.sh's last write): cp -al rN keep/rN, and the sizer dir's dip.tsv (this
#     round's join dips: the next round's --dip) and race_lines.txt copied to keep/rN/ST_dip.tsv, ST_race_lines.txt.
# Ends when the lane has ended and every kept round is checked, or at STOP (default 22:44 UTC), killing nothing but its
# own check if one is still running then.
set -u
D=$HOME/dev2/proj/afpga-npnr; N=$1; O=$D/runs/prime/$N; STOP=$(date -u -d "today ${2:-22:44}" +%s)
SZ=$O/lane/sizer/bq_prime_1; K=$O/keep; mkdir -p $K; L=$K/keep.log
cpid=""; cur=""
while :; do
  now=$(date +%s)
  for x in $SZ/r*/xray.sdf; do
    [ -e "$x" ] || continue; n=$(basename $(dirname $x)); [ -e $K/$n.xray.sdf ] || { ln $x $K/$n.xray.sdf && echo "$(date -u +%T) linked $n/xray.sdf" >> $L; }
  done
  for s in $SZ/r*/status.txt; do
    [ -e "$s" ] || continue; r=$(dirname $s); n=$(basename $r)
    [ -e $K/$n ] && continue
    cp -al $r $K/$n.tmp && { cp $SZ/dip.tsv $K/$n.tmp/ST_dip.tsv 2>/dev/null || : > $K/$n.tmp/ST_dip.tsv.none
      cp $SZ/race_lines.txt $K/$n.tmp/ST_race_lines.txt 2>/dev/null; mv $K/$n.tmp $K/$n
      echo "$(date -u +%T) kept $n: $(cat $K/$n/status.txt)" >> $L; }
  done
  if [ -n "$cpid" ] && ! kill -0 $cpid 2>/dev/null; then echo "$(date -u +%T) checked $cur" >> $L; cpid=""; fi
  if [ -z "$cpid" ]; then
    for r in $(ls -d $K/r[0-9]* 2>/dev/null | grep -v '\.' | sort -V); do
      n=$(basename $r); [ -e $O/chk/$n.done ] && continue
      mkdir -p $O/chk; cur=$n
      setsid taskset -c ${CPUS:-2,3} $D/scratch/prime/chk_round.sh $N ${n#r} > $O/chk/$n.txt 2>&1 &
      cpid=$!; echo "$(date -u +%T) checking $n (pid $cpid)" >> $L; break
    done
  fi
  if [ -z "$cpid" ] && { [ -e $O/lane.done ] || [ -e $O/lane.failed ]; }; then
    pend=0; for r in $(ls -d $K/r[0-9]* 2>/dev/null | grep -v '\.'); do [ -e $O/chk/$(basename $r).done ] || pend=1; done
    [ $pend = 0 ] && { echo "$(date -u +%T) lane ended, all kept rounds checked" >> $L; break; }
  fi
  if [ $now -ge $STOP ]; then
    [ -n "$cpid" ] && { kill -- -$cpid 2>/dev/null; echo "$(date -u +%T) STOP: killed the check of $cur" >> $L; }
    echo "$(date -u +%T) STOP reached" >> $L; break
  fi
  sleep 2
done
