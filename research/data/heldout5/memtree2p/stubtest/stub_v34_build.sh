#!/bin/bash
# STUB of v34flow's v34_build.sh for the memtree2p plumbing test: the same task selection, v34_check, emission check and
# result-line shape; "builds" by emitting the kernel with the task's environment (no route). STUB_UNSET=1: unsets
# BDC_MEM_TREE2P first (a body that would build the control).
set -uo pipefail
D=research/data/v34
fail() { echo "status=FLOW-FAILED ($*) row=${NROW:-NA} rule_code=NA flow_code=NA v34=1" > "$OUT/result.txt"; exit 0; }
NROW=$TASK; [ -z "${ROWS:-}" ] || NROW=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
read -r N0 K S F W EXP < <(grep -v '^#' $D/tasks_v34.txt | awk -v n="$NROW" '$1 == n')
[ "${N0:-}" = "$NROW" ] || fail "no line $NROW"
. $D/v34_code.sh
why=$(v34_check) || fail "$why"
CODE=$(research/tools/static/rule_code.sh . | cut -d' ' -f1,3); FCODE=$(v34_flow_code)
EM=$(v32_emit cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir)
[ "$EM" = "$EXP" ] || fail "$K $F emits $EM, the line expects $EXP"
[ "${STUB_UNSET:-0}" = 1 ] && unset BDC_MEM_TREE2P
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
SO=$RUNS/suite/${K}_$S; mkdir -p "$SO/compile" "$RUNS/hw/su_${K}_${S}_0"
python3 bdc/auto.py cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$SO/compile/auto.mlir" > "$SO/compile/log" 2>&1 \
  && BDC_AUTO=1 python3 bdc/emit.py "$SO/compile/auto.mlir" --no-top -o "$SO/compile/kernel.v" >> "$SO/compile/log" 2>&1
cp "$SO/compile/kernel.v" "$RUNS/hw/su_${K}_${S}_0/${K}_kernel_bench.v"
echo "$RQ task $TASK (row $NROW): kernel $K seed $S form $F ($CODE; $FCODE)" > "$OUT/task.txt"
echo "status=PASS kernel=$K seed=$S form=$F set=f row=$NROW clean=CLEAN so_slow=CLEAN(g0) so_fast=CLEAN(g0) kwin_smax_ps=1 $CODE $FCODE v34=1 || suite: $K $S status=PASS kwin=1" > "$OUT/result.txt"
