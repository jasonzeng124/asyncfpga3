#!/usr/bin/env bash
# setup_routes.sh: the stage-B sample of SHIPPED routes (rebuilt by gen_vcd) as corner_audit route dirs, prjxray SDF from
# the landed xray_delay.py (FAST_MAX comments), sizes.vh from size_io.py cur. 4 at a time.
set -uo pipefail
S=/orcd/scratch/orcd/012/zjason/afpga/shared; TC=$S/research_tc/npnr_a18; R=/tmp/bot/tmp/signoff2/wt
export TMPDIR=/tmp/bot/tmp/signoff2/tmp
G=/tmp/bot/runs/gen_vcd/routes; OUT=/tmp/bot/tmp/signoff2/routes
one() {  # one NAME GENDIR KERNEL SPEC
  local n=$1 g=$G/$2 k=$3 spec=/tmp/bot/repo/$4 d=$OUT/$1/seed1/pnr
  mkdir -p "$d"
  ln -sf "$g/${k}_bench_gen_routed.json" "$d/soak_routed.json"
  local start; start=/tmp/bot/repo/$(grep '^SIZES=' "$spec" | cut -d= -f2)
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$g/${k}_bench_gen_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
  PYTHONPATH=$TC/openxc7-src/prjxray /usr/bin/time -f "%e s %M KB" python3 "$R/cells/gls/fid/xray_delay.py" --routed "$g/${k}_bench_gen_routed.json" \
    --sdf "$g/${k}_bench_gen.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/$n/arcs.tsv" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
  echo "$n done $(date -u +%H:%M:%S)"
}
one horner_s2 horner_s2 horner research/data/unroll8/specs/horner_s2.spec &
one brl_s4 brl_s4 branchloop research/data/pred8v29/specs/branchloop_s4.spec &
one mul_s1 mul_s1 mul_example research/data/tripfuse/board_cutall/mul_example_s1.spec &
one gather_s4 gather_s4 gather research/data/tripfuse/board_cutall/gather_s4.spec &
wait
one lfsr_s2 lfsr_s2 lfsrfind research/data/tripfuse/board_comp/lfsrfind_s2.spec &
one lfsr_s1 lfsr_s1 lfsrfind research/data/tripfuse/board_cutall/lfsrfind_s1.spec &
wait
echo "setup done $(date -u +%H:%M:%S)"
