#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=16G time=720
# np_cwf_b (npnr): part b, tasks 25-48 of 48. Design and prediction: npnr/data/cyc/README.md.
# The body is npnr/data/cyc/abf_body.draft with tc/cw's sha filled.
# np_cwf body (npnr): the FULL flow v29 (research c42537904d, suite_x4.sh K S 4 4: x2, then x4 when it passes and is
# faster; its rule, draws, bits and trims) with every nextpnr call weighting the critical cycle's nets: nextpnr cw
# ($SHARED/npnr/tc/cw, np_build_cw: 2028154723c21a94) with NEXTPNR_NET_WEIGHTS = the nets (outside delay chains, weight 8)
# of the critical cycle of the kernel's v29 spec rebuilt at placer seed S with a18 (np_cw's base arm: v29 board spec,
# seed 1's sizes / links / MLIR / ENV, untrimmed, nextpnr's sizer, p_corner worst; npnr/data/cyc/cwnets.py).
# 12 loop kernels x 4 seeds: task T = OFF + array index, K = KS[(T - 1) % 12], S = (T - 1) / 12 + 1.
# Control: flow v29's composition rows, the same (kernel, seed): research/data/tripfuse/comp_ab_rows.tsv (a18), scored
# with research's comp_ab rule (npnr/data/a20/score.py), as np_ab_a20 was. Checks: the nets file is non-empty and the
# flow's nextpnr logged reading it ("cw: N net weight(s)").
main() {
OFF=24
set -uo pipefail
X=$RUNS/cwk; rm -rf "$X"; mkdir -p "$X/tools" "$X/specs"
cp npnr/data/cyc/cwnets.py npnr/tools/hops.py npnr/data/cyc/rebuild_variant_ip.sh "$X/tools/" && cp npnr/data/cyc/specs/*_s1.spec "$X/specs/" \
  || { echo "status=FLOW-FAILED (copying npnr/data/cyc before the checkout)" > "$OUT/result.txt"; exit 0; }
C=c42537904d237255a6e03afd64cf94df8ca641a3
git cat-file -e "$C^{commit}" 2>/dev/null || timeout 600 git fetch -q --depth=1 origin "$C" > /dev/null 2>&1 || timeout 600 git fetch -q origin "$C" > /dev/null 2>&1
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (cannot fetch flow v29 $C)" > "$OUT/result.txt"; exit 0; }
git -c advice.detachedHead=false checkout -q --detach "$C" || { echo "status=FLOW-FAILED (checkout of $C)" > "$OUT/result.txt"; exit 0; }
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || { echo "status=FLOW-FAILED (build/frontend refill)" > "$OUT/result.txt"; exit 0; }
R=$(pwd)
scrub() { for f in "$OUT"/*; do [ -f "$f" ] && sed -i "s|$OUT|\$OUT|g; s|$SHARED|\$SHARED|g; s|$RUNS|\$RUNS|g; s|$R/||g; s|$HOME|~|g" "$f"; done; }
trap scrub EXIT
A=$SHARED/research_tc/npnr_a18; W=$SHARED/npnr/tc/cw
[ "$(sha256sum "$A/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$W/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 2028154723c21a94 ] || { echo "status=FLOW-FAILED (tc/cw is not 2028154723c21a94)" > "$OUT/result.txt"; exit 0; }
for t in "$A" "$W"; do TC=$t BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }; done
unset NEXTPNR_ASYNC_GRAPH NEXTPNR_NET_WEIGHTS
T=$(( TASK + OFF ))
KS=(collatz collatz64 countloop fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift)
K=${KS[$(( (T - 1) % 12 ))]}; S=$(( (T - 1) / 12 + 1 ))
declare -A FX=([collatz]=58110f2acd46da6c [collatz64]=e3db4f57d41a2f1f [countloop]=1f7cb5c104017c45 [fold64]=9b78b58daeabb5d9 [horner]=986bffa3f910baa5 [iterative_division]=7830a89e164d2a88 [lfsrfind]=b4ff5c110074b44e [quadrec]=cf10e02fbf353fb2 [sqrtsub]=7208849b862f1f18 [twoloops]=7eb408f5b0ac96dd [varshift]=23db0d33ca32d9f1 [xorshift]=8264e764f0a7a453)
FXS=$(cd build/frontend/$K && find . -type f | LC_ALL=C sort | xargs md5sum | md5sum | cut -c1-16)
[ "$FXS" = "${FX[$K]}" ] || { echo "status=FLOW-FAILED (build/frontend/$K is not flow v29's fixture: $FXS)" > "$OUT/result.txt"; exit 0; }
SP=$X/specs/${K}_seed$S.spec
sed -e "s/^SEED=.*/SEED=$S/" -e "s/^TRIMS=.*/TRIMS=-/" "$X/specs/${K}_s1.spec" > "$SP"
WS=$(sed -n 's/^SDF=//p' "$X/specs/${K}_s1.spec")
# the verification vector as research/tools/suite/suite_one.sh picks it (the gate vectors for the original kernels)
case $K in xorshift) VF=research/data/eventgraph/gate/xor19.hex;; collatz) VF=research/data/eventgraph/gate/col18.hex;;
  collatz64) VF=research/data/eventgraph/gate/c6419.hex;;
  *) VF=kernels/$K/vec.hex; [ -f "$VF" ] || VF=research/data/suite/vec/$K.hex;; esac
[ -f "$VF" ] || { echo "status=FLOW-FAILED (no vector file for $K)" > "$OUT/result.txt"; exit 0; }
echo "np_cwf task $T kernel $K seed $S (flow v29 $(git rev-parse --short HEAD); fixtures $FXS)" > "$OUT/task.txt"
arm() {  # NAME TCDIR [VAR=VALUE ...]
  local N=$1 TT=$2; shift 2; local O=$X/$N
  ( export TC=$TT BD_TOOLCHAIN_LOG=/dev/null RV_R=$R; for kv in "$@"; do export "$kv"; done
    "$X/tools/rebuild_variant_ip.sh" "$SP" "$O" > "$OUT/$N.rebuild.txt" 2>&1 )
  local H=$O/hw/bq_${K}_$S
  grep -h "sizer: CLEAN\|sizer: round\|TIMING FAILED\|cw: \|carry PLACE_WEIGHT" "$O"/wt/*/cells/build/hw/${K}_bench_gen/pnr.log > "$OUT/$N.pnr.txt" 2>/dev/null
  ( export TC=$TT; research/tools/corner/p_corner.sh "$H" "$K" "$O/pc" "$VF" worst > "$OUT/$N.pc.txt" 2>&1 )
  local P L V D
  P=$(grep -o 'P=[0-9A-Z]*' "$OUT/$N.pc.txt" | head -1 | cut -d= -f2)
  L=$(grep -o "fclk_ps=[0-9]* .*latmax=[0-9]*" "$OUT/$N.pc.txt" | awk '{split($1,f,"="); for(i=1;i<=NF;i++) if($i ~ /^latmax=/){split($i,l,"="); s+=l[2]*f[2]/1000}} END{if (NR) printf "%.0f", s}')
  V=$(grep -o 'VERDICT: [A-Z_]*' "$OUT/$N.pc.txt" | head -1 | cut -d' ' -f2)
  D=$(md5sum < "$H/${K}_bench_gen.sdf" 2>/dev/null | cut -c1-8)
  [ -d "$O/pc/eventgraph" ] && [ -f "$H/${K}_bench_gen_routed.json" ] && PYTHONPATH="$X/tools:$R/research/tools/eventgraph" \
    python3 "$X/tools/hops.py" "$O/pc/eventgraph" "$H/${K}_bench_gen_routed.json" > "$OUT/$N.hops.txt" 2>&1
  echo "$N sdf=${D:-NA} P=${P:-NA} lat=${L:-NA} verdict=${V:-NA}" >> "$OUT/arms.txt"
  git worktree remove --force "$O/wt/vb_$N" > /dev/null 2>&1
}
arm base "$A"
[ "$S" = 1 ] && echo "repro: base sdf $(sed -n 's/^base sdf=\([^ ]*\).*/\1/p' "$OUT/arms.txt"), spec $WS" >> "$OUT/arms.txt"
PYTHONPATH="$X/tools:$R/research/tools/eventgraph" python3 "$X/tools/cwnets.py" "$X/base/pc/eventgraph" \
  "$X/base/hw/bq_${K}_$S/${K}_bench_gen_routed.json" 8 > "$OUT/nets.txt" 2> "$OUT/nets.log"
[ -s "$OUT/nets.txt" ] || { echo "status=FLOW-FAILED (no critical cycle from the base spec's event graph: $(tail -1 "$OUT/nets.log"))" > "$OUT/result.txt"; rm -rf "$X"; exit 0; }
rm -rf "$X/base" research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_*
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1
export TC=$W NEXTPNR_NET_WEIGHTS=$OUT/nets.txt
echo "flow: v29 suite_x4.sh $K $S 4 4 with nextpnr $(sha256sum "$W/openxc7/bin/nextpnr-xilinx" | cut -c1-16), $(wc -l < "$OUT/nets.txt") weighted nets" >> "$OUT/task.txt"
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
unset NEXTPNR_NET_WEIGHTS
for TG in "" _u4; do
  N=su; D=$OUT; [ -n "$TG" ] && { N=u4; D=$OUT/u4; }
  [ -d "$RUNS/suite/${K}_$S$TG" ] || continue
  mkdir -p "$D/auto"
  cp "$RUNS/suite/${K}_$S$TG/"*.txt "$D/" 2>/dev/null
  cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$D/auto/" 2>/dev/null
  rm -f "$D/auto/"place_*.txt "$D/auto/"stk_*.txt "$D/auto/"rck_*.txt "$D/auto/"dck_*.txt
  cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$D/" 2>/dev/null
done
NW=$(grep -rhoE "cw: [0-9]+ net weight" "$RUNS"/wt/*/cells/build/hw/*/pnr.log "$RUNS"/lanes/*/cells/build/hw/*/pnr.log 2>/dev/null | sort | uniq -c | tr '\n' ' ')
echo "weights read by the flow's nextpnr: ${NW:-NONE FOUND}" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
rm -rf "$X"
exit 0
}
main "$@"
