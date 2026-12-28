#!/bin/bash
# research/data/dctl/farm/ds_ab.sh -- one task of dctl_ab (research/data/dctl/README.md; PREDICTION.md, 22:16 UTC + the
# addendum of 22:47 UTC in the owner's measure). varshift's x4 body stage, the second link after the fused region
# uxori15 (ulink_n_trueResult_24, a bd_pipe N=2), with stage 0 as September's decoupled controller bd_link_dc (BROAD=1;
# cells/rtl/bd_link.v, frozen, unchanged) against the flow's bd_link_ctl, on the shipped x4 routes' seeds.
# Task N = the N-th non-comment line of research/data/dctl/farm/tasks.txt ("KIND SPECIDX ARM [SIZES]").
#   KIND ship: the spec's own INPLACE recipe (research/tools/suite/board_rebuild.sh's: lane2.sh LANE_NORUN=1, BDC_AUTO=1
#     + the spec's ENV and MLIR, nextpnr's in-place sizer research/tools/inplace/size_step.sh from the spec's start sizes),
#     plus the arm's knob: the route AS SHIPPED, lines set by the static sizing rule. ctl must reproduce the spec's SDF.
#   KIND eq: the same build with SIZES fixed (no sizer): the failing control and the equal-lines mechanism check.
# Then on every route: meas_dump.sh (margin_gate's meas band, fid, ps7_bench FIXED, NRUNS=2), the C's answers
# (oracle.sh, checked equal to kernels/varshift/vec.exp), kwin.py (the kernel window per call: core request rise ->
# done rise; ns per iteration from n60__2_req inside the windows), bench_gate.sh at FAST_MIN and SLOW_MAX; for ship the
# sizer's last round (status, rule reports at 0.20 / 0.31 incl. rule K, sizes); for eq corner_audit.py at 0.20 / 0.31.
# The arm builds at HEAD + research/data/dctl/bdc_dctl.patch committed in a private worktree ($RUNS/wt_dctl), so its
# lane (lane2.sh builds HEAD) carries the knob and nothing else; ctl builds the checkout as it is.
RQ=${RQ:-dctl_ab}
set -uo pipefail
D=research/data/dctl; F=$D/farm; K=varshift; DN=${K}_bench_gen
read -r KIND SI ARM SZ < <(grep -v '^#' $F/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${KIND:-}" ] && [ -n "${SI:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in $F/tasks.txt"
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no nextpnr at \$SHARED/research_tc/npnr_a18"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the sizer"
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh on npnr_a18"
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_DCTL_LINKS
SPEC=research/data/tripfuse/board_comp/varshift_s$SI.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
SEED=$(get SEED); Z=$(get SIZES); XE=$(get ENV); MO=$(get MLIR); WS=$(get SDF)
[ -n "$SEED" ] && [ -n "$Z" ] && [ -n "$XE" ] && [ -n "$MO" ] && [ -n "$WS" ] && [ "$(get INPLACE)" = 1 ] || fail "spec $SPEC"
# the C's answers, never a run's
VEC=$PWD/kernels/$K/vec.hex
research/tools/suite/oracle.sh $K < "$VEC" > "$OUT/oracle.exp" 2> "$OUT/oracle.err" || fail "oracle.sh"
cmp -s "$OUT/oracle.exp" kernels/$K/vec.exp || fail "oracle.sh's answers differ from kernels/$K/vec.exp"
EXP=$OUT/oracle.exp
FX=build/frontend/$K/comp/handshake_transformed.mlir
cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir $FX \
  || { mkdir -p build/frontend/$K/comp && cp cloud/fixtures/frontend/$K/comp/* build/frontend/$K/comp/; } || fail "build/frontend"
R=$PWD
case $ARM in
  ctl) extra="";;
  dctl|dctl1) extra="BDC_DCTL_LINKS=ulink_n_trueResult_24"; [ $ARM = dctl1 ] && extra="$extra BDC_DCTL_LDN=1"
     WT=$RUNS/wt_dctl; git worktree prune; rm -rf "$WT"
     git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
     git -C "$WT" apply "$PWD/$D/bdc_dctl.patch" 2> "$OUT/patch.txt" || fail "bdc_dctl.patch does not apply"
     git -C "$WT" -c user.name=dctl_ab -c user.email=dctl_ab@localhost commit -qam "bdc_dctl.patch (dctl_ab, local only)" \
       || fail "local commit of bdc_dctl.patch"
     git -C "$WT" diff --quiet HEAD -- bdc && grep -q '^BDC_DCTL_LINKS = ' "$WT/bdc/emit.py" && grep -q '^BDC_DCTL_LDN = ' "$WT/bdc/emit.py" || fail "the knob is not committed in $WT"
     rm -rf "$WT/build/frontend"; mkdir -p "$WT/build"; cp -r build/frontend "$WT/build/frontend" || fail "build/frontend copy"
     R=$WT;;
  *) fail "arm $ARM";;
esac
cd "$R" || fail "cd $R"
export DCTL_R=$R RUNS
N=${KIND}_${ARM}_s$SEED; H=$RUNS/hw/$N; M=$RUNS/gls/$N; SDZ=$RUNS/sizer/$N
rm -rf "$RUNS/wt/$N" "$SDZ"; git worktree prune
SZE=""
case $KIND in
  ship) SIZES=$R/$Z; SZE="NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z";;
  eq) SIZES=$R/${SZ:-none}; [ -s "$SIZES" ] || fail "no sizes $SZ";;
  *) fail "kind $KIND";;
esac
echo "$RQ task $TASK: $KIND $ARM varshift spec s$SI seed $SEED; head $(git log -1 --format='%h %s' | cut -c1-90); knob '${extra}'; sizes $(basename "$SIZES") $(md5sum < "$SIZES" | cut -c1-8)$([ $KIND = ship ] && echo ' (start; in-place sizer)'); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16); MLIR $MO $(md5sum < "$MO" | cut -c1-8)" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
if [ "${DS_STOP:-}" = build ]; then   # start test only: everything up to the build, then the build's command line
  kill $PP 2>/dev/null
  echo "LANE_NORUN=1 BDC_AUTO_REWRITES=0 MLIR_OVERRIDE=$MO research/tools/fifteen/lane2.sh $N $N $K $SIZES $SEED $VEC BDC_AUTO=1 $XE $SZE $extra (cwd $PWD)" > "$OUT/build_cmd.txt"
  echo "status=STOPPED-BEFORE-BUILD (DS_STOP=build)" > "$OUT/result.txt"; exit 0
fi
# shellcheck disable=SC2086
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 MLIR_OVERRIDE="$MO" research/tools/fifteen/lane2.sh "$N" "$N" $K "$SIZES" "$SEED" "$VEC" \
  BDC_AUTO=1 $XE $SZE $extra > "$OUT/build.txt" 2>&1 || { kill $PP 2>/dev/null; fail "build: $(tail -1 "$OUT/build.txt")"; }
[ -s "$H/$DN.sdf" ] || fail "no sdf in $H"
cp "$H/${K}_kernel_bench.v" "$OUT/" 2>/dev/null
dc=$(grep -c '^ *bd_link_dc ' "$H/${K}_kernel_bench.v" || true)
case $ARM in dctl|dctl1) [ "$dc" = 1 ] || fail "the dctl arm's netlist has $dc bd_link_dc instances, not 1";;
             ctl) [ "$dc" = 0 ] || fail "the control's netlist has $dc bd_link_dc instances";; esac
sdf=$(md5sum < "$H/$DN.sdf" | cut -c1-8)
if [ $KIND = ship ] && [ $ARM = ctl ]; then [ "$sdf" = "$WS" ] && match=MATCH || match=MISMATCH; else match=na; fi
sz=na; uxori=na
if [ $KIND = ship ]; then
  ZL=$(ls -d "$SDZ"/r[0-9]* 2>/dev/null | sort -V | tail -1)
  [ -n "$ZL" ] || fail "no sizer round in $SDZ"
  for r in $(ls -d "$SDZ"/r[0-9]* | sort -V); do echo "$(basename "$r") $(cat "$r/status.txt" 2>/dev/null)"; done > "$OUT/sizer_rounds.txt"
  cp "$ZL/sizes.vh" "$OUT/sizes_final.vh"; for c in 0.20 0.31; do cp "$ZL/ca/rule_$c/report.txt" "$OUT/ca_report_$c.txt" 2>/dev/null; done
  sz="$(tail -1 "$OUT/sizer_rounds.txt" | cut -d' ' -f2-)"; sz=${sz// /_}
  uxori=$(awk '$2 ~ /_UXORI15$/ {print $3}' "$OUT/sizes_final.vh")
fi
bash "$R/$F/meas_dump.sh" "$H" $K "$VEC" "$M" > "$OUT/meas_dump.out" 2>&1
cp "$M/annotate.txt" "$OUT/" 2>/dev/null; grep BENCHRES "$M/run.log" > "$OUT/benchres.txt" 2>/dev/null
ann=$(cat "$M/annotate.txt" 2>/dev/null | tr ' ' '_')
odata=$(python3 "$R/$F/judge.py" "$M/run.log" "$EXP" 2>&1 | head -1)
python3 "$R/$F/kwin.py" "$M" > "$OUT/kwin.txt" 2>&1
python3 "$R/$F/period.py" "$M" n60__2_req > "$OUT/period.txt" 2>&1
python3 "$R/$F/linedelay.py" "$M" uxori15 > "$OUT/linedelay.txt" 2>&1
if [ $ARM != ctl ]; then   # formal A112: the dc stage's dynamic margins (capture / reopen at B0, LTA, B1's hold path)
  python3 "$R/$F/capture.py" "$M" ulink_n_trueResult_24_dc0.lt ulink_n_trueResult_24_d1 ulink_n_trueResult_24_d1 > "$OUT/capture.txt" 2>&1
  python3 "$R/$F/dcrace.py" "$M" > "$OUT/dcrace.txt" 2>&1
fi
kw=$(awk '/^SUM window/ {print $3}' "$OUT/kwin.txt"); it=$(awk '/^SUM window/ {print $10}' "$OUT/kwin.txt")
for c in min max; do
  research/tools/eventgraph/bench_gate.sh "$H" $DN "$RUNS/gate/$N/$c" "$VEC" "$EXP" $c > "$OUT/gate_$c.txt" 2>&1
done
gmin=$(tail -1 "$OUT/gate_min.txt" | awk '{print $1}'); gmax=$(tail -1 "$OUT/gate_max.txt" | awk '{print $1}')
if [ $KIND = eq ]; then
  CA=$RUNS/ca/$N; rm -rf "$CA"; mkdir -p "$CA/seed1/pnr"
  ln -sf "$RUNS/r/$N/xray.sdf" "$CA/seed1/pnr/soak_xray.sdf"; ln -sf "$H/${DN}_routed.json" "$CA/seed1/pnr/soak_routed.json"
  cp "$SIZES" "$CA/seed1/pnr/sizes.vh"
  for c in 0.20 0.31; do
    BD_SKEW_MUXN=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
      python3 research/tools/corner_audit.py "$CA/seed1" --prefix bridge_i.udut. --band $c \
        --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$CA/rule_$c" > "$OUT/ca_$c.txt" 2>&1
    cp "$CA/rule_$c/report.txt" "$OUT/ca_report_$c.txt" 2>/dev/null
  done
fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
echo "status=DONE kind=$KIND arm=$ARM seed=$SEED sdf=$sdf spec_sdf=$WS ship_match=$match bd_link_dc=$dc sizer_last=$sz uxori15=$uxori annotate=$ann odata=[$odata] kwin_sum_ps=$kw iter_ps=$it gate_min=$gmin gate_max=$gmax" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
