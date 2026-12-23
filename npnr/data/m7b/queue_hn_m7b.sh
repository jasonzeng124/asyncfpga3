#!/usr/bin/env bash
# queue_hn_m7b.sh LANE... (queue_m7b.sh with the horner lane pointed at research's u8s1 spec) -- M7b's lanes, one after the other (each under the desktop's lock: lane_m7b.sh = M5b's lane
# script with its bulk in runs/m7b), research a3cb05fa07 + R1 1-3 (runs/m5b/resR1, read-only).  After each lane: the
# comparison with its M5b base (cmp_lane_m7b.py: the pruned base's kept files and outputs.md5), final_md5.sh, the
# fallbacks counted in pnr.log, then prune_lane.sh.  Log runs/m7b/queue.log.
#   tm_c7b  test_memory_10 s2, tc/m7bc (compat), in-process  vs runs/m5b/tm_cR1f (tc/m5bc, fa4b9d09; = tm_pR1, the Python step)
#   hn_c7b  horner x8 s2 (research's u8s1/horner_s2.spec: sdf 5378bc4f), tc/m7bc, in-process, NEXTPNR_SIZER_XRAY_KEEP=1
#           (its rounds kept for the offline timings: KEEP)  vs runs/m5b/hn_cA (tc/m5bc at b30d05b1, research a3cb05fa07)
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
RR=runs/m5b/resR1; TMR=$RR/research/data/suite/board/tree/test_memory_10_s2.spec; Q=runs/m7b/queue.log
IP=NEXTPNR_SIZER_INPROC=1
for L in "$@"; do
  keep=0
  case $L in
    tm_c7b) a=($TMR tm_c7b tc/m7bc $RR $IP); base=runs/m5b/tm_cR1f; cr="Next Generation Place and Route (Version 0.9.2-169-gfa4b9d09)";;
    hn_c7b) a=($RR/research/data/suite/board/u8s1/horner_s2.spec hn_c7b tc/m7bc $RR $IP NEXTPNR_SIZER_XRAY_KEEP=1); base=runs/m5b/hn_cA; keep=1
            cr="Next Generation Place and Route (Version 0.9.2-163-gb30d05b1)";;
    *) echo "== $(date -u +%FT%TZ) unknown lane $L" >> $Q; continue;;
  esac
  echo "== $(date -u +%FT%TZ) $L start: ${a[*]}" >> $Q
  scratch/m7b/lane_m7b.sh "${a[@]}" > runs/m7b/$L.out 2>&1
  echo "== $(date -u +%FT%TZ) $L rc $?: $(grep '^final' runs/m7b/$L/info.txt); $(tail -1 runs/m7b/$L/time.txt 2>/dev/null)" >> $Q
  echo "   fallbacks: $(grep -c 'IN-PROCESS ROUND FAILED' runs/m7b/$L/pnr.log 2>/dev/null); in-process rounds: $(grep -c 'in-process round [0-9]* (' runs/m7b/$L/pnr.log 2>/dev/null)" >> $Q
  S=$(ls -d runs/m7b/$L/lane/sizer/bq_* 2>/dev/null | head -1)
  if [ -n "$S" ]; then
    k=$(basename "$S" | sed 's/^bq_//; s/_[0-9]*$//')
    echo "   final $L: $(scratch/m5/final_md5.sh "runs/m7b/$L/lane/hw/$(basename "$S")" "$k")" >> $Q
  fi
  if [ -n "$base" ]; then
    python3 scratch/m7b/cmp_lane_m7b.py "$base" runs/m7b/$L "$cr" > runs/m7b/$L.cmp 2>&1
    echo "   cmp vs $base: $(grep '^VERDICT' runs/m7b/$L.cmp)" >> $Q
  fi
  [ $keep = 1 ] && touch runs/m7b/$L/KEEP
  repo/npnr/tools/prune_lane.sh runs/m7b/$L >> $Q 2>&1
done
echo "== $(date -u +%FT%TZ) queue done: $*" >> $Q
