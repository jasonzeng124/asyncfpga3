#!/usr/bin/env bash
# trim.sh -- rcache routes are untrimmed: re-apply each spec's recorded trims (board_rebuild.sh's step: trim_lines.py
# --partial, LUT INIT only) and remake sizes.vh; check the trimmed fasm md5 against the spec's FASM
set -uo pipefail
R=/tmp/bot/tmp/wt_a115; export TMPDIR=/tmp/bot/tmp/a5; X=/tmp/bot/tmp/a5/xt; OUT=/tmp/bot/tmp/a5/routes; mkdir -p $X
one() {   # name rcache kernel spec
  n=$1 rc=$2 k=$3 spec=/tmp/bot/repo/$4; mkdir -p $X/$n; zstd -dc $SHARED/rcache/$rc | tar x -C $X/$n hw/
  h=$X/$n/hw; XE=$(grep '^ENV=' $spec | cut -d= -f2-); TR=/tmp/bot/repo/$(grep '^TRIMS=' $spec | cut -d= -f2)
  (cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial "$h/${k}_bench_gen_routed.json" "$h/${k}_bench_gen.fasm" \
     "$X/$n/routed.json" "$X/$n/trimmed.fasm" $(cat "$TR") > "$X/$n/trim.log" 2>&1) || echo "$n trim FAILED"
  grep -c '^REFUSED' "$X/$n/trim.log"
  d=$OUT/$n/seed1/pnr; cp $X/$n/routed.json $d/soak_routed.json
  start=$R/$(grep '^SIZES=' $spec | cut -d= -f2)
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
  echo "$n trimmed fasm $(md5sum < $X/$n/trimmed.fasm | cut -c1-8) (spec $(grep '^FASM=' $spec | cut -d= -f2)) routed $(md5sum < $d/soak_routed.json | cut -c1-8)"
}
one brl_s4 o_branchloop_s4_a7054015_00000000_8eb763d9_2473cbdf.rc branchloop research/data/pred8v29/specs/branchloop_s4.spec
one lfsr_s2 o_lfsrfind_s1002_668a27e0_00000000_8eb763d9_f134b5a9.rc lfsrfind research/data/tripfuse/board_comp/lfsrfind_s2.spec
one mul_s1 o_mul_example_s1_c0c21080_3dd3e300_8eb763d9_0b950495.rc mul_example research/data/tripfuse/board_cutall/mul_example_s1.spec
rm -rf $X
