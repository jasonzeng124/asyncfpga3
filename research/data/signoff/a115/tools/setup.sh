#!/usr/bin/env bash
# setup.sh -- the 6 a114 routes as route dirs (routed json, prjxray SDF + FAST_MAX, sizes.vh) from rcache / shared hw dirs
set -uo pipefail
TC=$SHARED/research_tc/npnr_a18; R=/tmp/bot/tmp/wt_a115; export TMPDIR=/tmp/bot/tmp/a5
OUT=/tmp/bot/tmp/a5/routes; X=/tmp/bot/tmp/a5/x; mkdir -p $OUT $X
one() {   # name hwdir kernel startvh
  n=$1 g=$2 k=$3 start=$R/$4; d=$OUT/$n/seed1/pnr; mkdir -p "$d"
  cp "$g/${k}_bench_gen_routed.json" "$d/soak_routed.json"; cp "$g/${k}_bench_gen.sdf" "$OUT/$n/nextpnr.sdf"
  echo "$n sdf $(md5sum < "$g/${k}_bench_gen.sdf" | cut -c1-8) fasm $(md5sum < "$g/${k}_bench_gen.fasm" | cut -c1-8) routed $(md5sum < "$d/soak_routed.json" | cut -c1-8)" > "$OUT/$n/ident.txt"
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
  PYTHONPATH=$TC/openxc7-src/prjxray taskset -c 25,32 python3 "$R/cells/gls/fid/xray_delay.py" --routed "$d/soak_routed.json" \
    --sdf "$OUT/$n/nextpnr.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/$n/arcs.tsv" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
  echo "$n done $(date -u +%T) $(cat $OUT/$n/ident.txt) xray $(md5sum < $d/soak_xray.sdf | cut -c1-8)"
}
rc() { mkdir -p $X/$1; zstd -dc $SHARED/rcache/$2 | tar x -C $X/$1 hw/; }
rc brl o_branchloop_s4_a7054015_00000000_8eb763d9_2473cbdf.rc
rc lfsr2 o_lfsrfind_s1002_668a27e0_00000000_8eb763d9_f134b5a9.rc
rc mul o_mul_example_s1_c0c21080_3dd3e300_8eb763d9_0b950495.rc
one brl_s4 $X/brl/hw branchloop research/data/pred8v29/specs/branchloop_s4_start.vh
one lfsr_s1 $SHARED/helpers/gen_flow/routes/lfsr/hw lfsrfind research/data/tripfuse/board_cutall/lfsrfind_s1_start.vh
one lfsr_s2 $X/lfsr2/hw lfsrfind research/data/tripfuse/board_comp/lfsrfind_s2_start.vh
one mul_s1 $X/mul/hw mul_example research/data/tripfuse/board_cutall/mul_example_s1_start.vh
one gather_s4 $SHARED/formal_a/qs6/bq/hw/bq_gather_4 gather research/data/tripfuse/board_cutall/gather_s4_start.vh
one horner_s2 $SHARED/helpers/gen_flow/routes/hor2s/hw horner research/data/unroll8/specs/horner_s2_start.vh
rm -rf $X
