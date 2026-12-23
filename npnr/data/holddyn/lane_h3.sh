#!/usr/bin/env bash
# lane_h3.sh SPEC NAME TCDIR RESDIR [VAR=VALUE...] -- scratch/rcsz/lane_sz.sh with its bulk in runs/holddyn/lanes/NAME (copy of npnr/data/hold2/lane_h2.sh): a research
# board spec WITH nextpnr's in-place sizer (INPLACE=1 kept), built by npnr/data/cyc/rebuild_variant_ip.sh in the research
# checkout RESDIR (its research/tools/inplace/size_step.sh is the step nextpnr runs each round) with the toolchain
# TCDIR; VAR=VALUE are exported for nextpnr (e.g. NEXTPNR_HOLD_FIX=1).  The sizer's round dirs stay in
# NAME/lane/sizer/bq_K_S.  Under the desktop's one-local-build lock, nice 10.  Afterwards: per round, which files the
# round dir holds and whether the step took nextpnr's in-process files (sizer.log), and each round's arcs.tsv md5
# against cl_a's (runs/rcsz/cl_a, a21's lane) when it is there.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); N=$2; T=$(readlink -f "$3"); RES=$(readlink -f "$4"); shift 4
O=$D/runs/holddyn/lanes/$N
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
# a lane worktree left by an earlier run of NAME: removed through git (rm alone leaves a stale entry)
[ -d "$O/lane/wt/vb_lane" ] && git -C "$D/repo" worktree remove --force "$O/lane/wt/vb_lane"
rm -rf "$O"; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$T RV_R=$RES
unset NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET NEXTPNR_XRAY_SDF NEXTPNR_HOLD_FIX NEXTPNR_HOLD_CHECK NEXTPNR_SIZER_SDF
for kv in "$@"; do export "$kv"; done
{ echo "spec $SPEC"; echo "tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; echo "res $RES $(git -C "$RES" rev-parse --short=10 HEAD)"
  echo "size_step $(md5sum < "$RES/research/tools/inplace/size_step.sh" | cut -c1-8)"; echo "env $*"; } > "$O/info.txt"
t0=$(date +%s)
LK=(flock "$D/scratch/arm.lock"); [ "${ARM_LOCK_HELD:-0}" = 1 ] && LK=()
"${LK[@]}" nice -n 10 "$D/repo/npnr/data/cyc/rebuild_variant_ip.sh" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
rc=$?
echo "$N lane rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 "$O/lane.txt")" | tee -a "$O/info.txt"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
{ echo "final sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8)"
  cat "$O/lane/sizer/bq_${K}_$S/summary.txt"
  for r in "$O"/lane/sizer/bq_${K}_$S/r*/; do
    rn=$(basename "$r"); ref=$D/runs/rcsz/cl_a/lane/sizer/bq_${K}_$S/$rn/arcs.tsv; a=$(md5sum < "$r/arcs.tsv" | cut -c1-8)
    cmp=""; [ -f "$ref" ] && { [ "$a" = "$(md5sum < "$ref" | cut -c1-8)" ] && cmp="== cl_a" || cmp="!= cl_a"; }
    echo "$rn: files $(cd "$r" && ls | grep -vE '^(ca|ca_.*)$' | tr '\n' ' ')| arcs.tsv $a $cmp | step: $(grep -c 'in-process' "$r/sizer.log") in-process line(s)"
  done
  grep -E "^Info: hold_fix: [0-9]+ failing|hold_fix: before|hold_fix: round|FAIL" "$O/pnr.log" | head -20; } >> "$O/info.txt" 2>&1
exit $rc
