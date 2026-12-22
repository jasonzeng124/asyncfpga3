#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=16G time=720
# np_cw_b (npnr): part b of the cycle-weight farm A/B, tasks 25-48 of 48. Prediction and design:
# npnr/data/cyc/README.md ("Farm A/B"). The body is npnr/data/cyc/ab_body.draft with tc/cw's sha filled.
# np_cw body (npnr): does weighting a route's OWN critical cycle in placement shorten it? 12 loop kernels x 4 seeds;
# task T (1-48) = OFF + array index: K = KS[(T - 1) % 12], S = (T - 1) / 12 + 1. Per task, two arms on flow v29
# (research c42537904d): research's v29 board spec of K (npnr/data/cyc/specs, seed 1's sizes, links, MLIR and ENV) at
# placer seed S, untrimmed, rebuilt with nextpnr's in-place sizer (npnr/data/cyc/rebuild_variant_ip.sh: v29's
# rebuild_variant.sh + board_rebuild.sh's sizer variables) and timed at the flow column (p_corner.sh worst):
#   base: a18 ($SHARED/research_tc/npnr_a18, 8eb763d9512916cd);
#   cw:   cw ($SHARED/npnr/tc/cw, np_build_cw: 2028154723c21a94) with NEXTPNR_NET_WEIGHTS = base's critical cycle's nets outside
#         delay chains at weight 8 (npnr/data/cyc/cwnets.py on base's event graph and routed json).
# Seed 1's base must reproduce the spec's sdf (the check that this is v29's route). Paired: cw against base, same task.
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
echo "np_cw task $T kernel $K seed $S (flow v29 $(git rev-parse --short HEAD); fixtures $FXS)" > "$OUT/task.txt"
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
if [ -s "$OUT/nets.txt" ]; then arm cw "$W" NEXTPNR_NET_WEIGHTS="$OUT/nets.txt"
else echo "cw skipped: no critical cycle from base's event graph ($(tail -1 "$OUT/nets.log"))" >> "$OUT/arms.txt"; fi
echo "status=OK $K $S $(tr '\n' ' ' < "$OUT/arms.txt")" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
rm -rf "$X"
exit 0
}
main "$@"
