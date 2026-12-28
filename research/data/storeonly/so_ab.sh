#!/bin/bash
# so_ab.sh -- one task of the store-only A/B (research/data/storeonly/README.md): flow v30's per-kernel step
# (research/tools/suite/suite_x4.sh: x2, then each other form, the faster PASSING one ships) on one (kernel, seed), with
# arm so = research/data/storeonly/storeonly.patch applied to this task's own checkout (bdc/emit.py: a STORE-ONLY
# controller's one store -- MC with no deps, its memref read by nothing else, its completion in BDC_STORE_LOOPTOKEN's
# token -- gets 2-stage links on its address and data, so the loop's index fork is released when a link takes the value,
# not at the store's port-quiet) or arm ctl = the checkout as it is.
# The branch's bdc stays as it is: the patch is committed only in a private worktree of the task, so nothing else filed
# meanwhile builds it.  (divack_ab.sh's body: the same checks and export line; only the arm and built_from differ.)
# Task N = the N-th non-comment line of research/data/storeonly/tasks.txt ("kernel seed set arm").
# set h: a headline kernel (cloud/fixtures); set v: a validation kernel (research/data/validation/fixtures), put where
# suite_x4.sh reads a kernel's forms.
# The control of every (kernel, seed) is this request's ctl task of the same (kernel, seed), built from the SAME checkout
# without the patch (ffm.patch may land first; v30's records would credit ffm's gain to this patch).  v30's records
# (headline38/ours_v30.tsv) are a secondary reference only.  task.txt records which fast-fall rule the checkout's bdc
# has (v30's or ffm's).
RQ=${RQ:-so_ab}
set -uo pipefail
D=research/data/storeonly
read -r K S SET ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no nextpnr at \$SHARED/research_tc/npnr_a18"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the in-process re-place"
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the sizer"
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh on npnr_a18"
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
# flow v30's code (as u8_v30.sh checks it)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
  || fail "not flow v30's code"
if grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py; then FF="v30 (no memory)"
elif grep -q '^        BDC_LINK_FASTFALL = True' bdc/emit.py; then FF="ffm (every function)"
else fail "bdc's BDC_AUTO fast-fall line is neither v30's nor ffm's"; fi
case $ARM in
  so)  # The flow builds each route in its own lane worktree checked out at HEAD (research/tools/fifteen/lane2.sh), so an
       # uncommitted patch never reaches the netlist. A private worktree, the patch COMMITTED there (local only), and the
       # flow run from it, so its HEAD and every lane carry the patch (divack_ab.sh's way).
       grep -q 'so_oplink' bdc/emit.py && fail "the checkout already has the store-only links (landed?): no arm to add"
       WT=$RUNS/wt_so; rm -rf "$WT"; git worktree prune   # rm first: a rerun in the same RUNS left WT registered
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/storeonly.patch" 2> "$OUT/patch.txt" || fail "storeonly.patch does not apply"
       git -C "$WT" -c user.name=so_ab -c user.email=so_ab@localhost commit -q -m "storeonly.patch (local only)" \
         bdc/emit.py || fail "local commit of storeonly.patch"
       mkdir -p "$WT/build"; if [ -d build/frontend ]; then cp -r build/frontend "$WT/build/"; else cp -r cloud/fixtures/frontend "$WT/build/frontend"; fi
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^        self.so_oplink = set()' bdc/emit.py && grep -q 'emit: store-only controller' bdc/emit.py \
         && grep -q '_acc_name(st0) in slt)' bdc/emit.py && git diff --quiet HEAD -- bdc/emit.py \
         || fail "the arm's bdc/emit.py is not storeonly.patch committed";;
  ctl) grep -q 'so_oplink' bdc/emit.py && fail "the checkout already has the store-only links (landed?): the ctl would be the arm";;
  *) fail "arm $ARM";;
esac
FXD=build/frontend/$K/comp
FXNOTE=""
case $SET in
  h) CACHE=research/data/autorw/cache_v11.tsv
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K"
     if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
       mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
       FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
     fi;;
  v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
     grep -qx "$K" research/tools/suite/kernels.txt && fail "$K is a suite kernel"
     [ -f "$V/fixtures/frontend/$K/comp/handshake_transformed.mlir" ] || fail "no validation fixture for $K"
     rm -rf "$FXD" && mkdir -p "$FXD" && cp "$V"/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
     for f in u4 p8; do   # the forms v30 tries (u8 is not in v30), where suite_x4.sh looks for them
       [ -f "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" ] || continue
       [ ! -e cloud/fixtures/frontend_$f/$K ] || fail "cloud/fixtures/frontend_$f/$K exists"
       mkdir -p cloud/fixtures/frontend_$f/$K/comp && cp "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" cloud/fixtures/frontend_$f/$K/comp/ \
         || fail "$f fixture copy"
     done
     if [ -f "$V/vec/$K.hex" ]; then
       [ ! -e kernels/$K ] || fail "$K has a kernels/ dir and a validation vec"
       cp "$V/vec/$K.hex" research/data/suite/vec/$K.hex || fail "vec copy"
     fi;;
  *) fail "set $SET";;
esac
[ -f "$CACHE" ] || fail "no $CACHE"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = so ] && echo " = HEAD^ + storeonly.patch $(md5sum < $D/storeonly.patch | cut -c1-8), committed locally"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16); bdc fast fall $FF)$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for t in u4 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for N in su u4 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: the lane's head and its so_oplink lines, the emitter's store-only line, and the
# new links in each netlist built (the arm must show the line and a bd_pipe per named link; the control none)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) so_oplink-lines: $(grep -c 'so_oplink' "$l/bdc/emit.py")"; done
  SOL=$(grep -h 'emit: store-only controller' "$RUNS/suite/${K}_$S/compile/log" 2>/dev/null | tail -1)
  echo "${SOL:-emit: no store-only line (ctl, or the arm did not apply)}"
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] || continue
    echo "$(basename "$(dirname "$v")") store-only links: $(for li in $(echo "$SOL" | grep -o "ulink_[A-Za-z0-9_]*"); do grep -o "bd_pipe #([^;]*) $li (" "$v" | grep -o "\.N([0-9]*)" | sed "s/^/$li/"; done | tr '\n' ' ')"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
