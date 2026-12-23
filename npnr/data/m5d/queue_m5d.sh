#!/usr/bin/env bash
# queue_m5d.sh LANE... -- M5d's in-place lanes at research's v34 pin (5b6a08845e; tm_pQ / tm_fQ: v34.1a c100d8aad5), one after the other, each
# under the desktop's lock (lane_m5d.sh), with npnr-m5d's flow build tc/m5d:
#   tm_pP  test_memory_10 s2, NEXTPNR_SIZER_INPROC unset: nextpnr runs the pin's size_step.sh (the corner sign-off)  -- base
#   tm_fP  the same with NEXTPNR_SIZER_INPROC=1: every round must be refused in-process (RULE_CORNERS) and fall back to the
#          same step, so every round file and the route must equal tm_pP's
# After each lane: cmp_round.py against the base, the fallbacks counted in pnr.log.  Log runs/m5d/queue.log.
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
P=runs/m5d/resP; Q=runs/m5d/queue.log; SZ=lane/sizer   # resP: a clean worktree of the pin (5b6a08845e) + build/frontend (from runs/m5b/resR1), which a lane needs and runs/r34/res (read-only) lacks
TM=$P/research/data/suite/board/tree/test_memory_10_s2.spec; IP=NEXTPNR_SIZER_INPROC=1
PQ=runs/m5d/resQ; TMQ=$PQ/research/data/suite/board/tree/test_memory_10_s2.spec
for L in "$@"; do
  case $L in
    tm_pP) a=($TM tm_pP tc/m5d $P); base=;;
    tm_fP) a=($TM tm_fP tc/m5d $P $IP); base=runs/m5d/tm_pP/$SZ/bq_test_memory_10_2;;
    # v34.1a (c100d8aad5, runs/m5d/resQ: a clean worktree + build/frontend), the caller's target from 18:50Z
    tm_pQ) a=($TMQ tm_pQ tc/m5d $PQ); base=;;
    tm_fQ) a=($TMQ tm_fQ tc/m5d $PQ $IP); base=runs/m5d/tm_pQ/$SZ/bq_test_memory_10_2;;
    *) echo "== $(date -u +%FT%TZ) unknown lane $L" >> $Q; continue;;
  esac
  echo "== $(date -u +%FT%TZ) $L start: ${a[*]}" >> $Q
  scratch/m5d/lane_m5d.sh "${a[@]}" > runs/m5d/$L.out 2>&1
  echo "== $(date -u +%FT%TZ) $L rc $?: $(grep '^final' runs/m5d/$L/info.txt); $(tail -1 runs/m5d/$L/time.txt 2>/dev/null)" >> $Q
  echo "   fallbacks: $(grep -c 'IN-PROCESS ROUND FAILED' runs/m5d/$L/pnr.log 2>/dev/null); $(grep -m1 'IN-PROCESS ROUND FAILED' runs/m5d/$L/pnr.log 2>/dev/null | cut -c1-300)" >> $Q
  S=$(ls -d runs/m5d/$L/$SZ/bq_* 2>/dev/null | head -1)
  if [ -n "$base" ] && [ -n "$S" ]; then
    python3 scratch/m5b/cmp_round.py "$base" "$S" > runs/m5d/$L.cmp 2>&1
    k=$(basename "$S" | sed 's/^bq_//; s/_[0-9]*$//')
    { echo "final base: $(scratch/m5/final_md5.sh "$(dirname "$base")/../hw/$(basename "$base")" "$k")"
      echo "final $L:  $(scratch/m5/final_md5.sh "runs/m5d/$L/lane/hw/$(basename "$S")" "$k")"; } >> runs/m5d/$L.cmp
    echo "   cmp vs $base: $(grep '^VERDICT' runs/m5d/$L.cmp)" >> $Q; tail -2 runs/m5d/$L.cmp | sed 's/^/   /' >> $Q
  fi
done
echo "== $(date -u +%FT%TZ) queue done: $*" >> $Q
