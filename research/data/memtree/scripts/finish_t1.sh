#!/bin/bash
# finish_t1.sh -- the tail of mt_ab.sh for pilot task 1 (test_memory_10 s1, mt.patch, x2), whose body shell was killed at
# 04:41 UTC: the helper overwrote research/data/memtree/mt_ab.sh in place (wt_file commit c2dc544e26) while the body ran,
# and bash re-read it at a shifted offset after the first suite_x4 run (task.txt / summary.txt truncated at 04:31:59 and
# suite_x4 started again). The second suite_x4 run (PID 1893838, same exported ENV, same checkout) is left to finish;
# this waits for it and copies the results as the body would.
OUT=/tmp/bot/runs/memtree/out/t1; RUNS=/tmp/bot/runs/memtree/t1; K=test_memory_10; S=1
while kill -0 1893838 2>/dev/null; do sleep 15; done
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for N in su; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) emit.py tree_tl-lines: $(grep -c 'tree_tl' "$l/bdc/emit.py")"; done
  grep -h 'BDC_MEM_TOKLINK\|BDC_STORE_OPLINK\|BDC_STORE_LOOPTOKEN:' "$RUNS/suite/${K}_$S/compile/log" 2>/dev/null | tail -4
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") toklink: $(grep -c 'toklink' "$v") slt_: $(grep -c 'slt_' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
echo "mt_ab task 1 (pilot): kernel test_memory_10 seed 1 set v arm mt (base 6d764e24ac + mt.patch 45f1fc64 committed locally, lane c96f63ed39; forms x2; nextpnr 8eb763d9512916cd); body killed 04:41 UTC, tail by finish_t1.sh; the result is the SECOND suite_x4 run of the same task (see this script's header)" > "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
cp -r "$OUT" /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/memtree/keep/pilots/t1 2>/dev/null
echo FINISHED > "$OUT/FINISHED"
