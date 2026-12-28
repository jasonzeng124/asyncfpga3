#!/usr/bin/env bash
# fullstack_bands.sh HWDIR DESIGN WORK VECFILE -- research/tools/eventgraph/fullstack_dump.sh with its bands settable
# (DUMP_BAND / DUMP_BAND_CELL / DUMP_BAND_CHAIN below), for research/tools/corner/p_corner.sh.  A copy, not an edit of
# fullstack_dump.sh: the farm's resume memos (auto_size.sh AUTO_CKPT) are keyed on research/tools/eventgraph's git tree,
# so any change there makes every in-flight flow's resumes recompute (2026-11-29).  Unset, it runs what that file runs.
# THE BENCH'S OWN CLOCK (benchclk3, audit T273 B3-4): the bench runs at cells/gls/ps/bench_sta.py's period for THIS
# corner, as bench_gate.sh does (12 ns when every bench path meets it, which leaves the run as before), and gsplit's
# interior check, the split run, the whole-netlist redump and dump_split.flag all use that one period. At slowmax the bench
# misses 12 ns on 12 of 14 shipped routes (research/data/benchclk/REPORT.md); p_corner slowmax on twoloops s1 x8 at
# 12 ns showed LATMIN 54/118 (a bench-made drop) where 15 ns gives the kernel's. No bench_sta period: no run (exit 3).
# Original header follows.
# fullstack_dump.sh HWDIR DESIGN WORK VECFILE -- the itercost full-stack run (research/data/itercost/README.md), with
# every top-level net of the decoded netlist dumped to WORK/dump.vcd for trace.py / eventgraph.py.
#   HWDIR holds DESIGN.{bit,sdf,_routed.json} (e.g. cells/build/hw/xorshift_bench_gen, DESIGN=xorshift_bench_gen).
#   Stack: netlist decoded from the .bit (fasm2net --ps7, fasm_equiv verdict in WORK/provenance.txt), prjxray SDF
#   (xray_delay.py), GLS_MODEL=fid, the calibrated bands with no scatter: delay chains 0.21, CARRY4/F7F8/FF at 1
#   (SLOW_MAX), everything else 0.288 -- the full stack's `worst` column without scatter.
#   Run: ps7_bench.v, +FCLK_PS=12000, +MODE=1 (FIXED), +NRUNS=2, one batch per VECFILE line.
# (The 2026-11-08 itercost runs used a dump top that was not committed; this file replaces it.)
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4")
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
# XRAY_SDF_IN: use this prjxray SDF instead of computing one (e.g. an SDF with a constructed defect, sdf_inject.py)
if [ -n "${XRAY_SDF_IN:-}" ]; then cp "$XRAY_SDF_IN" "$XS"; echo "xray SDF from $XRAY_SDF_IN" > "$W/xray.log"
else PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$HW/${D}_routed.json" --sdf "$HW/$D.sdf" --out "$XS" > "$W/xray.log" 2>&1; fi
# DUMP_BAND / DUMP_BAND_CELL / DUMP_BAND_CHAIN (opt-in, 2026-11-29; unset: 0.288 / CARRY4, F7F8, FF, RAMB at 1 / 0.21,
# the bands this file always used): the run at another corner, for P at one corner on both sides of a Dynamatic ratio
# (research/data/corner/README.md).  E.g. SLOW_MAX on every arc: DUMP_BAND=1 DUMP_BAND_CHAIN=1 (cells stay at 1).
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "${DUMP_BAND_CHAIN:-0.21}" "$W/chains.band" > /dev/null
export GLS_SDF=$XS GLS_SDF_FIELD=${DUMP_FIELD:-band} GLS_SDF_BAND=${DUMP_BAND:-0.288} \
       GLS_SDF_BAND_CELL=${DUMP_BAND_CELL:-CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1} \
       GLS_SDF_BAND_INST=@$W/chains.band GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
# DUMP_FIELD=min|max: a prjxray corner column instead of the calibrated bands (no band settings with it; gen.py refuses)
if [ "${DUMP_FIELD:-band}" != band ]; then unset GLS_SDF_BAND GLS_SDF_BAND_CELL GLS_SDF_BAND_INST; export GLS_SDF_FIELD=$DUMP_FIELD; fi
# one compile at a time on the machine: build_ps.sh's iverilog peaks at several GB (OOM kills lose runs)
PS_NO_RUN=1 "$R/research/tools/compile_slot.sh" "$G/ps/build_ps.sh" "$HW" "$W" "" bit > "$W/build.log" 2>&1
rm -f "$W/run_baked.vvp" "$W/gate.vvp"
cat > "$W/dump.v" <<'V'
module dump_all; initial begin $dumpfile("dump.vcd"); $dumpvars(1, tb_ps.dut); end endmodule
V
cd "$W"
# The harness at the cycle level, as research/tools/eventgraph/fullstack_dump.sh runs it (research/data/gsplit/README.md
# section 7): kernel nets time for time the whole netlist's; keep.v drives bridge_i.mem_busy for eventgraph.py.
mb=$(awk '$2=="bridge_i.mem_busy"{print $1}' nets.map | head -1)
{ echo "module dump_keep;"; [ -n "$mb" ] && echo "  wire k_mem_busy = tb_ps.dut.$mb;"; echo "endmodule"; } > keep.v
python3 "$G/ps/bench_sta.py" "$W" "$HW/${D}_routed.json" --period 12000 > bench_sta.txt 2>&1 \
  || { echo "fullstack_bands: bench_sta.py failed: $(tail -1 bench_sta.txt | cut -c1-160)"; exit 3; }
BENCH_P=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' bench_sta.txt | tail -1)
[ -n "$BENCH_P" ] && [ "$BENCH_P" -ge 12000 ] || { echo "fullstack_bands: no BENCHSTA period in bench_sta.txt"; exit 3; }
export GSPLIT_PERIOD=$BENCH_P
python3 "$G/ps/gsplit.py" "$W" "$HW/${D}_routed.json" netlist_split.v keep.v > gsplit.log
grep -q "^interior timing (GSPLIT_PERIOD $BENCH_P)" netlist_split.v.split.txt \
  || { echo "fullstack_bands: the split was not checked at the bench period $BENCH_P ps"; exit 3; }
# +TEND (ns) is only a backstop: every batch is bounded by TBATCH. 2 s keeps the bound this flow always had in effect:
# the earlier 3 / 20 / 200 ms values overflowed tb_ps.v's 32-bit product to a negative delay and never fired (audit T182).
# The compiled simulator, as fullstack_dump.sh runs it (research/tools/eventgraph/gensim_dump.sh; GENSIM-REFUSED: exit 3).
gr=0; "$R/research/tools/eventgraph/gensim_dump.sh" "$W" "$HW/gls_cache/gensim_dump" netlist_split.v keep.v run.log \
    +FCLK_PS=$BENCH_P +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 ${GATE_PLUSARGS:-} || gr=$?
rm -f netlist_split.v
# The way back to the whole netlist (research/data/gsplit/README.md section 8): eventgraph.py, when its graph would read
# a net the split runs at the cycle level (or its period is a whole number of bench clocks, so harness nets could be
# nodes), runs whole_dump.sh -- the dump as it was before the split: netlist_baked.v, the same run -- and starts again.
# The flag holds the bench clock period; whole_dump.sh removes it once the whole dump is in place (run.log stays the
# split run's; the whole run's is run_whole.log, why it ran is in whole.log).
{ echo '#!/usr/bin/env bash'
  echo 'set -uo pipefail'
  printf 'cd %q\n' "$W"
  echo 'echo "whole-netlist redump: ${1:-}" > whole.log'
  # the generator on the whole netlist, no keep.v (vvp's whole run had none); refused: the reason in whole.log, flag kept
  printf '%q %q %q netlist_baked.v - run_whole.log +FCLK_PS=%s +MODE=1 +NRUNS=2 +VECFILE=%q +TBATCH=1200000 +TEND=2000000000 %s >> whole.log 2>&1\n' \
    "$R/research/tools/eventgraph/gensim_dump.sh" "$W" "$HW/gls_cache/gensim_dump" "$BENCH_P" "$VEC" "${GATE_PLUSARGS:-}"
  echo 'grep -q BENCHRES run_whole.log && [ -s dump.vcd ] && rm -f dump_split.flag && echo "whole dump done" >> whole.log'
} > whole_dump.sh
echo "$BENCH_P" > dump_split.flag
# a run at another period (a +FCLK_PS in GATE_PLUSARGS loses: the first match wins) is a tool failure, as in bench_gate.sh
BADP=$(grep '^BENCHRES ' run.log | grep -vc " fclk_ps=$BENCH_P " || true)
[ "${BADP:-0}" = 0 ] || { mv run.log run.badperiod.log; echo "fullstack_bands: $BADP BENCHRES line(s) not at the bench period $BENCH_P ps (run.badperiod.log)"; exit 3; }
[ "$BENCH_P" = 12000 ] || echo "bench period $BENCH_P ps (bench_sta.txt: $(grep '^BENCHSTA ' bench_sta.txt | cut -c1-120))"
grep -o "VERDICT.*" fid/equiv.txt || true
grep BENCHRES run.log | sed 's/sig=[0-9a-f]* //' | cut -c1-200 || echo "NO BENCHRES"
exit $gr
