#!/bin/bash
# census.sh -- every (kernel, form) of research/data/v34/tasks_v34.txt emitted with BDC_RING_SPLIT=0 and =1 (v32_emit's
# environment); one line per kernel-form: kernel form expect off on changed? notes
cd /tmp/bot/tmp/wt_split13 || exit 1
export TMPDIR=/tmp/bot/tmp/sp13_t
C=/tmp/bot/tmp/sp13_t/census
one() {
  K=$1 F=$2 EXP=$3
  case $F in x2) FX=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir;; *) FX=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir;; esac
  O=$(/tmp/bot/tmp/sp13_t/emit1.sh "$FX" "$C/${K}_$F/0" BDC_RING_SPLIT=0)
  S=$(/tmp/bot/tmp/sp13_t/emit1.sh "$FX" "$C/${K}_$F/1" BDC_RING_SPLIT=1)
  n=$(grep -c "recurrence split: @" "$C/${K}_$F/1/log" 2>/dev/null)
  u=$(grep -c "would wait on itself; the regions stay unsplit" "$C/${K}_$F/1/log" 2>/dev/null)
  ch=same; [ "$O" = "$S" ] || ch=CHANGED
  ok=ok; [ "$O" = "$EXP" ] || ok=OFF-DIFFERS
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\tsplits=%s\tunsplit_fallback=%s\n' "$K" "$F" "$EXP" "$O" "$S" "$ch" "$ok" "$n" "$u"
  rm -f "$C/${K}_$F"/*/auto.mlir
}
export -f one; export C
grep -v '^#' research/data/v34/tasks_v34.txt | awk '{print $2, $4, $6}' | sort -u | \
  xargs -P 3 -n 3 bash -c 'one "$0" "$1" "$2"' > $C/census_raw.tsv 2> $C/census.err
sort $C/census_raw.tsv > $C/census.tsv
echo "done $(date -u +%FT%TZ)" >> $C/census.err
