#!/usr/bin/env bash
# e_dump.sh -- audit (e) on REAL dumps: one real GLS run of the kept matrix build at P (sweep38.sh, DYN38_STOP=0, arm new's
# build = patched exp38 vectors), then its read-back with every slice-1 dump (bits 31:16) replaced by 0000 (a dead upper
# RAMB18 read-back) re-judged: HEAD's judge on arm head's build (no canary), the patched judge on arm new's build.
set -uo pipefail
N=/tmp/bot/tmp/ctlfix/rneg; P=${P37:-6580}
S=$N/e_sweep; rm -rf "$S"
( cd /tmp && DYN38_STOP=0 DYN38_J=1 DYN38_META_SEED=0 TMPDIR=/tmp/bot/tmp/cf taskset -c 25,32 "$N/t_new_real/research/tools/dyn38/sweep38.sh" "$N/b_new_37" "$S" "$P" > "$N/e_sweep.log" 2>&1 )
M=$S/mem_p${P}_m0; echo "P run: $(head -1 $S/p${P}_m0.judge)"
D=$N/e_dead; rm -rf "$D"; cp -r "$M" "$D"
for f in "$D"/out_*_1.hex; do sed -E 's/^[0-9a-fA-FxXzZ]+$/00000/' "$f" > "$f.t" && mv "$f.t" "$f"; done
echo "dead slice-1 files: $(ls $D/out_*_1.hex | wc -l), nonzero words left in them: $(cat $D/out_*_1.hex | grep -v '^//' | grep -vc '^00000$')"
for A in head new; do
  echo "$A judge, real dumps as read:      $(python3 $N/t_${A}_real/research/tools/dyn38/judge38.py $S/p${P}_m0.log $N/b_${A}_37 $N/b_${A}_37/est.txt --memout $M | head -2 | tr '\n' ' ' | cut -c1-260)"
  echo "$A judge, slice 1 dead (0000):      $(python3 $N/t_${A}_real/research/tools/dyn38/judge38.py $S/p${P}_m0.log $N/b_${A}_37 $N/b_${A}_37/est.txt --memout $D | head -4 | tr '\n' ' ' | cut -c1-400)"
done
