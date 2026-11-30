#!/usr/bin/env bash
# T222 part 2: formal's other new v14 Lean instances (RamV14 FillS2 / FillS2Store / Dot2S2 / MemsumS3, RamArb
# V14B3TestBoolArrayS3 / V14B4TestBoolArrayS4): own rebuild of each route from its farm part's save (mk_board_specs at the
# part's commit), then the extraction checks against the own fasm.
set -u
A=/tmp/bot/repo/audit
for x in 2a:a5eca2de85:fill_s2 2a:a5eca2de85:dot2_s2 3a:31e3e1913f:memsum_s3 3b:f08e6dc72b:test_bool_array_s3 4b:f08e6dc72b:test_bool_array_s4; do
  IFS=: read p c k <<< "$x"; echo "v14${p}_$k $c /tmp/bot/specs_v14_$p/$k.spec"; done | \
  xargs -P 3 -L 1 sh -c "nice -n 5 bash $A/t205/build.sh \$0 \$1 \$2 > /dev/null 2>&1"
for n in v142a_fill_s2 v142a_dot2_s2 v143a_memsum_s3 v143b_test_bool_array_s3 v144b_test_bool_array_s4; do
  echo "== $n: $(grep -E '^sdf|^fasm|^trim' $A/t205/$n.log | tr '\n' ' ')"; done
