#!/usr/bin/env bash
# flowtrim4p.sh SEED -- the FOUR-phase single-loop testbed's flow trim, with ONE guard for both sides (README RESULT 2
# (c)): research/tools/single_loop/flowtrim.sh copied (that one is not edited), on $SLC/hw/sSEED (a symlink to
# /tmp/bot/runs/twophase/hw/p4skSEED, build4p.sh from research/data/twophase/p4skew/sSEED_start.vh: the shipped sizes,
# the matched delay overbuilt to 40, ulink_a's pad +2).  Two changes, both to the GUARDS of the flow's rule only, made
# by editing the EXTRACTED copy of auto_size.sh's functions (auto_size.sh itself is not touched):
#   rule E / J  AUTO_GUARD_E = FT_GUARD_E (default 0.772,1.155: cells/verify/skew.py's GUARD_LO / GUARD_HI) in place of
#               v18's 0.90,1.10;
#   rule A      corner_audit.py --a-frac FT_A_FRAC --a-min FT_A_MIN (default 0.496 / 0): the request must lead the data
#               by 0.496 x data, i.e. req >= 1.496 x data = (1.155 / 0.772) x data, the same as research/tools/twophase/
#               sta.py's GUARD_LO x req >= GUARD_HI x data.  (v18: max(0.03 x data, 50 ps).)
# Everything else is flowtrim.sh's: rule 0, race_check, final 0 (the critical cycle's lines trimmed by LUT INIT in
# trim mode, re-timed rounds).  No sizer ran on these routes, so race_lines.txt is empty.
set -uo pipefail
S=$1; R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/auto; SLC=/tmp/bot/runs/twophase/slc4
export RUNS=$SLC/ft TC=$SHARED/research_tc/npnr_a18
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset NEXTPNR_ASYNC_GRAPH
export AUTO_GUARD_E=${FT_GUARD_E:-0.772,1.155}; FT_A_FRAC=${FT_A_FRAC:-0.496}; FT_A_MIN=${FT_A_MIN:-0}
K=collatz; N=sl_collatz_$S; D=${K}_bench_gen; O=$RUNS/auto/$N; VEC=$R/research/data/fifteen/vec_collatz.hex
L=ft$S; LANE=$R/research/tools/fifteen/lane2.sh; XENV=""; ANENV=""; RES=""; LATE_OB=""; LATE_M=""
rm -rf "$O" "$RUNS/hw/${N}_0"* "$RUNS/r/${N}_0"* "$RUNS/ca/${N}_0"*; mkdir -p "$O" "$RUNS/hw/${N}_0" "$RUNS/r/${N}_0"
H=$RUNS/hw/${N}_0
cp "$SLC/hw/s$S/$D".{bit,sdf,fasm} "$SLC/hw/s$S/${D}_routed.json" "$SLC/hw/s$S/${K}_kernel_bench.v" "$H/"
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$H/${D}_routed.json" \
  --sdf "$H/$D.sdf" --out "$RUNS/r/${N}_0/xray.sdf" > "$RUNS/r/${N}_0/xray.log" 2>&1 || { echo "s$S xray_delay FAILED"; exit 1; }
cp "$SLC/hw/s$S/sizes.vh" "$O/sizes_0.vh"; echo "$S" > "$O/seed_0.txt"; : > "$O/result.txt"; : > "$O/log.txt"
: > "$O/race_lines.txt"
awk '/^(rule|nneg|mkbit|ck_tools|ck_put|stk_key|l2run|cycd|rck_key|rule_memo|neg_keys|trim_record|trim_route|race_check|final)\(\) \{/{f=1} f{print} f&&/^}/{f=0}' \
  "$T/auto_size.sh" > "$O/flow_functions.sh"
grep -q ' \$GE --out ' "$O/flow_functions.sh" || { echo "s$S: rule()'s corner_audit call not found"; exit 1; }
sed -i "s| \$GE --out | \$GE --a-frac $FT_A_FRAC --a-min $FT_A_MIN --out |" "$O/flow_functions.sh"
grep -q -- "--a-frac $FT_A_FRAC --a-min $FT_A_MIN" "$O/flow_functions.sh" || { echo "s$S: guard edit failed"; exit 1; }
bash -n "$O/flow_functions.sh" || { echo "s$S: extracted functions do not parse"; exit 1; }
source "$O/flow_functions.sh"
rule 0 "$O/sizes_0.vh" || { echo "s$S RULE FAILED"; exit 1; }
[ -n "${AUTO_RACE_Z:-}" ] && [ "$(nneg "$RUNS/ca/${N}_0/rule")" = 0 ] && race_check 0
echo "it 0 rule: $(nneg "$RUNS/ca/${N}_0/rule") negative rows after race_check" >> "$O/log.txt"
final 0
echo "s$S $(cat "$O/it_0.txt") | untrimmed: $(cat "$O/it_0_untrimmed.txt") | trims: $(tr '\n' ' ' < "$O/trim_0.txt" 2>/dev/null)"
