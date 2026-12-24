#!/usr/bin/env bash
# meas_dump.sh RUNGHW K VECFILE WORK -- research/tools/eventgraph/fullstack_dump.sh with the edge judge's corner
# (margin_gate.sh `meas`: band 0.2305, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30, no chain band,
# no scatter) instead of fullstack_dump's calibrated `worst` bands: netlist decoded from RUNGHW/K_bench_gen.bit, prjxray
# SDF, GLS_MODEL=fid, ps7_bench.v FIXED mode, +NRUNS=2, every kernel net of the top dumped to WORK/dump.vcd.
# Also compiles gate.vvp on the split netlist (bench_gate.sh GATE_ANNOTATE=1's recipe) and writes WORK/annotate.txt
# (ANNOTATE_DONE and the SDF warning / error count).  Run from the helper worktree (R = this script's ../wt).
set -euo pipefail
HW=$(cd "$1" && pwd); K=$2; D=${K}_bench_gen; mkdir -p "$4"; W=$(cd "$4" && pwd); VEC=$(readlink -f "$3")
R=${GLS_R:?GLS_R = the worktree whose cells/gls runs}; G=$R/cells/gls
TC=${TC:-$SHARED/research_tc/npnr_a18}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$HW/${D}_routed.json" --sdf "$HW/$D.sdf" --out "$XS" > "$W/xray.log" 2>&1
export GLS_SDF=$XS GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
       GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION
PS_NO_RUN=1 "$R/research/tools/compile_slot.sh" "$G/ps/build_ps.sh" "$HW" "$W" "" bit > "$W/build.log" 2>&1
rm -f "$W/run_baked.vvp" "$W/gate.vvp"
cat > "$W/dump.v" <<'V'
module dump_all; initial begin $dumpfile("dump.vcd"); $dumpvars(1, tb_ps.dut); end endmodule
V
cd "$W"
mb=$(awk '$2=="bridge_i.mem_busy"{print $1}' nets.map | head -1)
{ echo "module dump_keep;"; [ -n "$mb" ] && echo "  wire k_mem_busy = tb_ps.dut.$mb;"; echo "endmodule"; } > keep.v
python3 "$G/ps/gsplit.py" "$W" "$HW/${D}_routed.json" netlist_split.v keep.v > gsplit.log
# the annotate gate on the split netlist, as bench_gate.sh GATE_ANNOTATE=1 builds it
GSPLIT_NETLIST=netlist.v python3 "$G/ps/gsplit.py" . "$HW/${D}_routed.json" netlist_split_annot.v > /dev/null 2>&1 \
  && python3 "$G/ps/gsplit_sdf.py" annot.sdf netlist_split_annot.v annot_split.sdf > /dev/null && mv annot.sdf annot_full.sdf && cp annot_split.sdf annot.sdf
"$R/research/tools/compile_slot.sh" iverilog -gspecify -I. -o gate.vvp "$G/tb_gate.v" netlist_split_annot.v "$G/prims.v" "$G/ps/ps7_bench.v" > gate_build.log 2>&1 || true
vvp gate.vvp > annotate.log 2>&1 || true
[ -f annot_full.sdf ] && mv annot_full.sdf annot.sdf
echo "annotate $(grep -q ANNOTATE_DONE annotate.log && echo DONE || echo MISSING) sdf-warn/err $(grep -ciE 'SDF (WARNING|ERROR)' annotate.log || true)" > annotate.txt
rm -f gate.vvp netlist_split_annot.v
"$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o run.vvp "$G/ps/tb_ps.v" netlist_split.v "$G/prims.v" \
    "$G/ps/ps7_bench.v" dump.v keep.v 2>&1 | grep -v 'procedural continuous' || true
rm -f netlist_split.v
vvp run.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=${TBATCH:-60000} +TEND=2000000000 > run.log 2>&1 || true
rm -f run.vvp
grep BENCHRES run.log | head -20
cat annotate.txt
