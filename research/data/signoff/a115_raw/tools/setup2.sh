#!/usr/bin/env bash
# setup2.sh -- gather_s4 and mul_s1 as a115 made them (keep/a115/tools/setup.sh + trim.sh), cores 54,55
set -uo pipefail
TC=$SHARED/research_tc/npnr_a18; R=/tmp/bot/tmp/wt_a116; export TMPDIR=/tmp/bot/tmp/a6
OUT=/tmp/bot/tmp/a6/routes; X=/tmp/bot/tmp/a6/x; mkdir -p $OUT $X
one() {   # name hwdir kernel startvh
  n=$1 g=$2 k=$3 start=$R/$4; d=$OUT/$n/seed1/pnr; mkdir -p "$d"
  cp "$g/${k}_bench_gen_routed.json" "$d/soak_routed.json"; cp "$g/${k}_bench_gen.sdf" "$OUT/$n/nextpnr.sdf"
  echo "$n sdf $(md5sum < "$g/${k}_bench_gen.sdf" | cut -c1-8) fasm $(md5sum < "$g/${k}_bench_gen.fasm" | cut -c1-8) routed $(md5sum < "$d/soak_routed.json" | cut -c1-8)" > "$OUT/$n/ident.txt"
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
  PYTHONPATH=$TC/openxc7-src/prjxray taskset -c 54,55 python3 "$R/cells/gls/fid/xray_delay.py" --routed "$d/soak_routed.json" \
    --sdf "$OUT/$n/nextpnr.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/$n/arcs.tsv" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
  echo "$n done $(date -u +%T) $(cat $OUT/$n/ident.txt) xray $(md5sum < $d/soak_xray.sdf | cut -c1-8)"
}
trim() {   # name rcache kernel spec
  n=$1 rc=$2 k=$3 spec=$R/$4; XT=$X/t_$n; mkdir -p $XT; zstd -dc $SHARED/rcache/$rc | tar x -C $XT hw/
  h=$XT/hw; XE=$(grep '^ENV=' $spec | cut -d= -f2-); TR=$R/$(grep '^TRIMS=' $spec | cut -d= -f2)
  (cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial "$h/${k}_bench_gen_routed.json" "$h/${k}_bench_gen.fasm" \
     "$XT/routed.json" "$XT/trimmed.fasm" $(cat "$TR") > "$XT/trim.log" 2>&1) || echo "$n trim FAILED"
  echo "$n trim REFUSED lines: $(grep -c '^REFUSED' "$XT/trim.log")"
  d=$OUT/$n/seed1/pnr; cp $XT/routed.json $d/soak_routed.json
  start=$R/$(grep '^SIZES=' $spec | cut -d= -f2)
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
  echo "$n trimmed fasm $(md5sum < $XT/trimmed.fasm | cut -c1-8) (spec $(grep '^FASM=' $spec | cut -d= -f2)) routed $(md5sum < $d/soak_routed.json | cut -c1-8)"
}
mkdir -p $X/mul; zstd -dc $SHARED/rcache/o_mul_example_s1_c0c21080_3dd3e300_8eb763d9_0b950495.rc | tar x -C $X/mul hw/
one mul_s1 $X/mul/hw mul_example research/data/tripfuse/board_cutall/mul_example_s1_start.vh
trim mul_s1 o_mul_example_s1_c0c21080_3dd3e300_8eb763d9_0b950495.rc mul_example research/data/tripfuse/board_cutall/mul_example_s1.spec
one gather_s4 $SHARED/formal_a/qs6/bq/hw/bq_gather_4 gather research/data/tripfuse/board_cutall/gather_s4_start.vh
rm -rf $X
