#!/bin/bash
# t2p_v34.sh -- one ARM task of memtree2p_ab, re-cut (helper memtree2p, 2026-12-23) so that its CONTROL is the v34 refresh's
# own row of the same (kernel, seed, form) at the same rule code: the arm runs the REFRESH'S OWN BODY, task for task, in
# a private worktree where the only change is research/data/heldout5/t2p.patch (bdc/mem.py emit_port_2p_arb + bdc/emit.py
# BDC_MEM_TREE2P, committed there) and BDC_MEM_TREE2P=1 is exported. No ctl task: the refresh's row is the control.
#
# Task N = the N-th non-comment line of research/data/heldout5/tasks_t2p_v34.txt ("kernel seed form arm", arm = t2p).
# The refresh's row for (kernel, seed, form) = column n of the one line of $V34_TASKS whose columns 2-4 are the kernel, the
# seed and the form (v34flow's format "n kernel seed form wave expect", tab-separated; mk_tasks_v34.sh); the refresh body
# runs it as TASK=n with ROWS unset (its "ROWS empty: line TASK"). CHECKED after the run: the body's result line must say
# kernel=K seed=S form=F.
#
# Parameters (environment, set in the request file; defaults are the names v34flow's draft uses):
#   V34_DIR=research/data/v34   V34_BODY=$V34_DIR/v34_build.sh   V34_TASKS=$V34_DIR/tasks_v34.txt
#   CTL_RULE_CODE   the rule code of the control rows (the refresh's V34_RULE_CODE at ITS filing commit). Required: if the
#                   rule code moves with v34.1b, the request names the code the refresh was filed at, and this task
#                   refuses a checkout whose v34_code.sh pins another one.
# Refusals (status=FLOW-FAILED, the reason in result.txt), each a way the arm would not be paired with its control:
#   the checkout is not the refresh's code (v34_check), or V34_RULE_CODE != CTL_RULE_CODE; t2p.patch does not apply or
#   touches anything outside bdc/; the arm's rule code differs from the control's in anything but bdc/emit.py's blob; the
#   flow code moves; the arm's emission is not census.tsv's; the refresh body built a netlist without the arm's port (it
#   unset the knob: the arm would be the control); no task line or more than one in $V34_TASKS.
RQ=${RQ:-memtree2p_ab}
set -uo pipefail
D=research/data/heldout5
V34_DIR=${V34_DIR:-research/data/v34}; V34_BODY=${V34_BODY:-$V34_DIR/v34_build.sh}; V34_TASKS=${V34_TASKS:-$V34_DIR/tasks_v34.txt}
mkdir -p "$OUT" "$RUNS"
fail() { echo "status=FLOW-FAILED ($*) arm=t2p" > "$OUT/result.txt"; exit 0; }
read -r K S FORM ARM < <(grep -v '^#' $D/tasks_t2p_v34.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${FORM:-}" ] && [ "${ARM:-}" = t2p ] || fail "no t2p line $TASK in $D/tasks_t2p_v34.txt"
EXP=$(awk -v k="$K" -v f="$FORM" '$1 == k && $2 == f && $3 == "t2p" {print $4}' $D/census.tsv)
EXPC=$(awk -v k="$K" -v f="$FORM" '$1 == k && $2 == f && $3 == "ctl" {print $4}' $D/census.tsv)
[ -n "$EXP" ] && [ -n "$EXPC" ] || fail "no census.tsv lines for $K $FORM"
[ -n "${CTL_RULE_CODE:-}" ] || fail "CTL_RULE_CODE unset: the request must name the control rows' rule code"
for f in "$V34_DIR/v34_code.sh" "$V34_BODY" "$V34_TASKS"; do [ -f "$f" ] || fail "no $f: not the v34 refresh's checkout"; done
# (1) the checkout is the refresh's code, at the control's rule code
. "$V34_DIR/v34_code.sh"
[ "$V34_RULE_CODE" = "$CTL_RULE_CODE" ] || fail "v34_code.sh pins $V34_RULE_CODE, the control rows are $CTL_RULE_CODE"
WHY=$(v34_check) || fail "not the v34 refresh's code: $WHY"
CTL_FLOW=$(v34_flow_code)
grep -q '^MEM_TREE2P = ' bdc/emit.py && fail "the checkout already has BDC_MEM_TREE2P: the refresh's rows would not be the control"
[ "$(v32_emit "build/frontend/$K/comp/handshake_transformed.mlir" 2>/dev/null)" = "$EXPC" ] \
  || [ "$(v32_emit "cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir")" = "$EXPC" ] \
  || fail "$K: the checkout's emission is not census.tsv's ctl $EXPC (the control would be another circuit)"
# (2) the refresh's task for (K, S, FORM)
VT=$(grep -v '^#' "$V34_TASKS" | awk -F'\t' -v k="$K" -v s="$S" -v f="$FORM" '$2 == k && $3 == s && $4 == f && $1 ~ /^[0-9]+$/ {print $1}')
[ "$(echo "$VT" | grep -c .)" = 1 ] || fail "$V34_TASKS has $(echo "$VT" | grep -c .) rows for $K seed $S form $FORM (need exactly 1)"
VEXP=$(grep -v '^#' "$V34_TASKS" | awk -F'\t' -v n="$VT" '$1 == n {print $6}')
[ "$VEXP" = "$EXPC" ] || fail "the refresh's row $VT expects $VEXP, census.tsv's ctl is $EXPC: the control is another circuit"
rcode() { bash research/tools/static/rule_code.sh "$@"; }
rcode --detail "$RUNS/rule_ctl.txt" . > /dev/null
# (3) the arm's private worktree: HEAD + t2p.patch committed (lane2.sh builds every route in a lane checked out at HEAD,
# so an uncommitted patch would build the control: ffm_ab's withdrawal)
WT=$RUNS/wt_t2p; rm -rf "$WT"; git worktree prune
git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
git -C "$WT" apply "$PWD/$D/t2p.patch" 2> "$OUT/patch.txt" || fail "t2p.patch does not apply"
[ -z "$(git -C "$WT" status --porcelain | grep -v ' bdc/')" ] || fail "t2p.patch touches files outside bdc/"
git -C "$WT" add -A bdc > /dev/null 2>&1 || fail "git add in $WT"
git -C "$WT" -c user.name=t2p_v34 -c user.email=t2p_v34@localhost commit -q -m "t2p.patch ($RQ, local only)" || fail "local commit of t2p.patch"
cd "$WT" || fail "cd $WT"
grep -q '^MEM_TREE2P = ' bdc/emit.py && grep -q '^def emit_port_2p_arb' bdc/mem.py || fail "the arm's patch is not in $WT"
rcode --detail "$RUNS/rule_arm.txt" . > /dev/null
ARM_RC=$(rcode . | sed -n 's/^rule_code=\([0-9a-f]*\) .*/\1/p')
# the two rule-code listings may differ in bdc/emit.py's line and the head line only
RD=$(diff <(grep -v '^head ' "$RUNS/rule_ctl.txt") <(grep -v '^head ' "$RUNS/rule_arm.txt") | grep '^[<>]' | awk '{print $2}' | sort -u)
[ "$RD" = "bdc/emit.py" ] || fail "the arm's rule code differs from the control's in [$(echo $RD)], not only bdc/emit.py"
# v34_code.sh pins the rule code in ONE place; in the arm's private tree it names the arm's code (v34_code.sh is not a flow
# path: the flow code must stay the control's), committed there so the refresh body's own v34_check runs unchanged
sed -i "s/^V34_RULE_CODE=$CTL_RULE_CODE\b/V34_RULE_CODE=$ARM_RC/" "$V34_DIR/v34_code.sh"
grep -q "^V34_RULE_CODE=$ARM_RC" "$V34_DIR/v34_code.sh" || fail "could not re-pin the arm's v34_code.sh"
git add "$V34_DIR/v34_code.sh" && git -c user.name=t2p_v34 -c user.email=t2p_v34@localhost commit -q -m "arm rule code $ARM_RC (local only)" \
  || fail "local commit of the arm's rule code"
unset -f v34_check v34_flow_code; . "$V34_DIR/v34_code.sh"
WHY=$(v34_check) || fail "the arm's tree is not the refresh's code but for bdc/emit.py: $WHY"
[ "$(v34_flow_code)" = "$CTL_FLOW" ] || fail "the arm's flow code $(v34_flow_code) is not the control's $CTL_FLOW"
# (4) the arm's emission (v32_emit's environment + BDC_MEM_TREE2P=1) is census.tsv's
GOT=$( W=$(mktemp -d "${TMPDIR:-/tmp}/t2pem.XXXXXX"); FX=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_MEM_TREE2P=1
    python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
    && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL; rm -rf "$W" )
[ "$GOT" = "$EXP" ] || fail "$K $FORM arm t2p emits $GOT, census.tsv says $EXP"
echo "$RQ task $TASK: kernel $K seed $S form $FORM arm t2p = the v34 refresh's task $VT ($(basename "$V34_BODY")) in a private tree: HEAD $(git rev-parse --short HEAD^^) + t2p.patch $(md5sum < "$D/t2p.patch" | cut -c1-8) + v34_code.sh re-pinned, BDC_MEM_TREE2P=1; control rule_code=$CTL_RULE_CODE, arm rule_code=$ARM_RC (differs in bdc/emit.py only), $CTL_FLOW; emits $GOT (census $EXP; ctl $EXPC)" > "$OUT/arm.txt"
# (5) the refresh's own body, its task VT, with the knob; build/frontend as the farm fills it (cloud/fixtures/frontend):
# the private tree has no untracked build/
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend in $WT"
export BDC_MEM_TREE2P=1
unset ROWS
TASK=$VT bash "$V34_BODY"
RC=$?
# (6) what was built: the compiled netlist must be the arm's (a body that unset the knob built the control)
KV=$(ls -t "$RUNS"/suite/${K}_$S*/compile/kernel.v 2>/dev/null | head -1)
KM=$([ -n "$KV" ] && tail -n +2 "$KV" | md5sum | cut -c1-8 || echo none)
NP=0; for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && NP=$((NP + $(grep -cE '^ *bdc_memport_2parb' "$v"))); done
COL=$(grep -rlE '^ *RAMB18 COLLISION' "$RUNS" --include='*.log' --include='*.txt' 2>/dev/null | wc -l)
{ cat "$OUT/arm.txt"; echo "refresh body rc $RC; compiled kernel.v $KM (census t2p $EXP); bdc_memport_2parb instances in routed netlists: $NP; files with a RAMB18 COLLISION line under RUNS: $COL"
  grep -m1 -E "$K" "$OUT/task.txt" 2>/dev/null | cut -c1-300; } > "$OUT/built_from_t2p.txt"
[ -f "$OUT/result.txt" ] || echo "status=FLOW-FAILED (the refresh body left no result line)" > "$OUT/result.txt"
if [ "$KM" != "$EXP" ] || [ "$NP" -lt 1 ]; then
  sed -i "1s/^/ARM-BUILT-CONTROL? (kernel.v $KM, census t2p $EXP, 2parb $NP) /" "$OUT/result.txt"
  sed -i '1s/status=[A-Z-]*/status=FLOW-FAILED/' "$OUT/result.txt"
fi
grep -q '^status=FLOW-FAILED' "$OUT/result.txt" || grep -q " kernel=$K seed=$S form=$FORM " "$OUT/result.txt" || sed -i "1s/^status=[A-Z-]*/status=FLOW-FAILED/; 1s/^/NOT-THE-ROW($K s$S $FORM) /" "$OUT/result.txt"
# the arm's tokens go before the refresh's " || suite: " part (the reader takes the refresh's tokens from before it)
AT="arm=t2p collision_files=$COL arm_rule_code=$ARM_RC ctl_rule_code=$CTL_RULE_CODE v34_task=$VT"
if grep -q ' || suite: ' "$OUT/result.txt"; then sed -i "1s/ || suite: / $AT || suite: /" "$OUT/result.txt"; else sed -i "1s/\$/ $AT/" "$OUT/result.txt"; fi
exit 0
