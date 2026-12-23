#!/usr/bin/env bash
# dyn_build.sh NAME TCDIR [VAR=VALUE...] -- Dynamatic branchloop s1 x2 (research's dyn_routes.tsv row 14, front_v20) built
# locally as research's dynsta_route.sh builds it: research/tools/dyn38/build38.sh (tree runs/hold/rtree = ec1908c88c +
# the 9 dynsta patches) from the staged export runs/hold/dynfront/branchloop (front.sh, local Dynamatic; v/, vsim, shape,
# hw.mlir = the front_v20 manifest's), seed 1, nextpnr of TCDIR; then gls38.sh up to its gates (sanitize_names,
# xray_delay.py, fasm2net + fasm_equiv); then research's hold measurement (scratch/hold/ref_hold.sh) on the route.
# VAR=VALUE exported (NEXTPNR_HOLD_FIX=1, ...).  Under scratch/arm.lock, nice 10.  Bulk in runs/hold/dyn/NAME.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; T=$(readlink -f "$2"); shift 2
R=$D/runs/hold/rtree; FK=$D/runs/hold/dynfront/branchloop; O=$D/runs/hold/dyn/$N
rm -rf "$O"; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export TC=$T XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
unset NEXTPNR_HOLD_FIX NEXTPNR_HOLD_CHECK NEXTPNR_XRAY_SDF NEXTPNR_SIZER
for kv in "$@"; do export "$kv"; done
echo "dyn_build $N tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16) env $*" > "$O/info.txt"
exec 9> $D/scratch/arm.lock; flock 9
t0=$(date +%s)
nice -n 10 bash "$R/research/tools/dyn38/build38.sh" "$FK" branchloop "$O/b" 1 > "$O/build.log" 2>&1; rc=$?
echo "build38 rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 "$O/build.log")" | tee -a "$O/info.txt"
[ $rc = 0 ] || exit 1
B=$O/b/route; echo "route sdf $(md5sum < $B/dynsil_top.sdf | cut -c1-8) fasm $(md5sum < $B/dynsil_top.fasm | cut -c1-8)" | tee -a "$O/info.txt"
G38=$O/gls38_sdf.sh
sed -n '1,/^cd "\$WORK"$/p' "$R/research/tools/dyn38/gls38.sh" | sed "s|^R=\$(cd \"\$(dirname \"\$0\")/../../..\" \&\& pwd); G=|R=$R; G=|" > "$G38"
nice -n 10 bash "$G38" "$O/b" "$O/b/gls" > "$O/gls.log" 2>&1; echo "gls38 (to its gates) rc=$?: $(grep -i "equiv" "$O/gls.log" | tail -2 | tr '\n' ' ')" | tee -a "$O/info.txt"
"$D/scratch/hold/ref_hold.sh" "$B/dynsil_top_routed.json" "$B/dynsil_top.sdf" "$O/ref" | tee -a "$O/info.txt"
# research's census read the sanitized copies (gls/san_routed.json, gls/san.sdf); nextpnr's in-process check sees the raw names
[ -s "$O/b/gls/san_routed.json" ] && "$D/scratch/hold/ref_hold.sh" "$O/b/gls/san_routed.json" "$O/b/gls/san.sdf" "$O/ref_san" | sed 's/^/san: /' | tee -a "$O/info.txt"
