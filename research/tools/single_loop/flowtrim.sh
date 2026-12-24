#!/usr/bin/env bash
# flowtrim.sh SEED -- the flow's trim step (AUTO_TRIM=1, AUTO_TRIM_SCOPE=cycle) on the single-loop collatz route of
# SEED ($SLC/hw/sSEED, build.sh), run by research/tools/auto/auto_size.sh's OWN functions: rule, race_check, final
# (with l2run, cycd, cycle_macros.py, trim_route, rule_memo, trim_record, mkbit, ...) are extracted from auto_size.sh
# verbatim at run time and sourced, with the loop's globals set as auto_size.sh sets them for a route 0 sized in place:
# route ${N}_0 = the build's bit / sdf / fasm / routed json / kernel, r/${N}_0/xray.sdf (lane2.sh LANE_NORUN's),
# sizes_0.vh = the sizes the route has (size_io.py cur, as inplace_done writes them), race_lines.txt = the sizer's
# (inplace_done merges it), seed_0.txt. Then as the loop does at it 0: rule 0; race_check 0 when clean (AUTO_RACE_Z);
# final 0 (the untrimmed full stack, the critical cycle's lines trimmed by the rule's trim mode, re-timed rounds, the
# final full stack). Environment: flow v18's export line (suite13t_s5a_v18_1a.sh), TC = npnr_a18. VEC: suite_one.sh's
# PV for collatz (research/data/fifteen/vec_collatz.hex), as auto_size.sh gets it.
set -uo pipefail
S=$1; R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/auto; SLC=/tmp/bot/runs/slc
export RUNS=$SLC/ft TC=$SHARED/research_tc/npnr_a18
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset NEXTPNR_ASYNC_GRAPH
K=collatz; N=sl_collatz_$S; D=${K}_bench_gen; O=$RUNS/auto/$N; VEC=$R/research/data/fifteen/vec_collatz.hex
L=ft$S; LANE=$R/research/tools/fifteen/lane2.sh; XENV=""; ANENV=""; RES=""; LATE_OB=""; LATE_M=""
rm -rf "$O" "$RUNS/hw/${N}_0"* "$RUNS/r/${N}_0"* "$RUNS/ca/${N}_0"*; mkdir -p "$O" "$RUNS/hw/${N}_0" "$RUNS/r/${N}_0"
H=$RUNS/hw/${N}_0
cp "$SLC/hw/s$S/$D".{bit,sdf,fasm} "$SLC/hw/s$S/${D}_routed.json" "$SLC/hw/s$S/${K}_kernel_bench.v" "$H/"
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$H/${D}_routed.json" \
  --sdf "$H/$D.sdf" --out "$RUNS/r/${N}_0/xray.sdf" > "$RUNS/r/${N}_0/xray.log" 2>&1 || { echo "s$S xray_delay FAILED"; exit 1; }
cp "$SLC/hw/s$S/sizes.vh" "$O/sizes_0.vh"; echo "$S" > "$O/seed_0.txt"; : > "$O/result.txt"; : > "$O/log.txt"
sort -u "$SLC/sizer/s$S/race_lines.txt" > "$O/race_lines.txt" 2>/dev/null || : > "$O/race_lines.txt"
awk '/^(rule|nneg|mkbit|ck_tools|ck_put|stk_key|l2run|cycd|rck_key|rule_memo|neg_keys|trim_record|trim_route|race_check|final)\(\) \{/{f=1} f{print} f&&/^}/{f=0}' \
  "$T/auto_size.sh" > "$O/flow_functions.sh"
bash -n "$O/flow_functions.sh" || { echo "s$S: extracted functions do not parse"; exit 1; }
source "$O/flow_functions.sh"
rule 0 "$O/sizes_0.vh" || { echo "s$S RULE FAILED"; exit 1; }
[ -n "${AUTO_RACE_Z:-}" ] && [ "$(nneg "$RUNS/ca/${N}_0/rule")" = 0 ] && race_check 0
echo "it 0 rule: $(nneg "$RUNS/ca/${N}_0/rule") negative rows after race_check" >> "$O/log.txt"
final 0
echo "s$S $(cat "$O/it_0.txt") | untrimmed: $(cat "$O/it_0_untrimmed.txt") | trims: $(tr '\n' ' ' < "$O/trim_0.txt" 2>/dev/null)"
