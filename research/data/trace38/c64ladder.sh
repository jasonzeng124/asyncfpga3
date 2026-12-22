#!/bin/bash
# c64ladder.sh -- collatz64 s1 p8's edge rungs were never saved (local edge, research/data/pred8v29/ours_local/collatz64_s1:
# result.txt + rows.tsv only). Re-derive them: research/tools/ouredge/edge_task.sh on the same spec (steps 1-4: rebuild,
# vectors, ke_iter, ladder; the ouredge / rule / trim tools are unchanged between the edge's commit 3c852252c2 and this
# worktree's 87c23e78fd), stopped (its process group killed) as soon as ladder.txt and rungs/d3.txt exist, before
# any GLS judge. The d3 rung is then checked by mkedge.sh against rows.tsv's d3 fasm md5 (65bec96d).
WD=$SHARED/helpers/trace38; O=/tmp/bot/tmp/trace38/edge_c64; mkdir -p $O
cd $WD/wt; export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/trace38 OE_J=1
setsid research/tools/ouredge/edge_task.sh research/data/pred8v29/specs/collatz64_s1.spec $O > $O/edge_task.out 2>&1 < /dev/null &
P=$!; echo "$(date -u +%FT%TZ) edge_task pid/pgid $P" >> $WD/c64ladder.log
while kill -0 $P 2>/dev/null; do
  if [ -s $O/ladder.txt ] && [ -f $O/rungs/d3.txt ]; then sleep 5; kill -- -$P; echo "$(date -u +%FT%TZ) ladder written; edge_task stopped" >> $WD/c64ladder.log; break; fi
  sleep 20
done
mkdir -p $WD/farm/local/collatz64_s1; cp -r $O/rungs $O/ladder.txt $O/log.txt $O/ke_iter.out $WD/farm/local/collatz64_s1/ 2>/dev/null
cp $WD/wt/research/data/pred8v29/ours_local/collatz64_s1/{result.txt,rows.tsv,task.txt} $WD/farm/local/collatz64_s1/
mkdir -p $WD/bq/collatz64_s1/hw && cp -r $O/bq/hw/bq_collatz64_1 $WD/bq/collatz64_s1/hw/ 2>/dev/null
cp $O/rebuild.txt $WD/bq/collatz64_s1/ 2>/dev/null
rm -rf $O/bq/wt; git -C /tmp/bot/repo worktree prune
echo "$(date -u +%FT%TZ) done: $(tail -n 3 $O/log.txt | tr '\n' ' ')" >> $WD/c64ladder.log
