#!/usr/bin/env bash
# lane_a1.sh NAME TCDIR [VAR=VALUE...] -- check 2's varshift A1 lane: research's v20 varshift_s1.spec (varshift plain, seed 1,
# INPLACE=1: nextpnr's in-place sizer, the step research/tools/inplace/size_step.sh of the patched tree runs/m14/res) built
# with BD_SYNTH_ARM=abc9 (research's synth_arm.patch, synth11's A1 arm).  The lane's build checkout (lane2.sh's
# wt/vb_lane, which it checks out at the research tree's HEAD = ea5c9fd7c4c) is made here first, at ea5c9fd7c4c with
# synth_arm.patch + sdf_unescape_all.patch + kwin_start.patch applied (uncommitted): lane2.sh's "git checkout --detach
# HEAD" on the same commit keeps them, so the build runs the A1 synthesis.  runs/m14/res itself is not changed.  Otherwise
# lane_m14.sh: bulk in runs/m14/NAME, under scratch/arm.lock, CPUs 4,5, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; T=$(readlink -f "$2"); shift 2; RES=$D/runs/m14/res; P=$D/repo/npnr/data/s11t
SPEC=$RES/research/data/suite/board/v20/varshift_s1.spec; O=$D/runs/m14/$N; K=varshift; S=1
[ -e "$O" ] && { echo "lane_a1: $O exists (prune / remove it first)"; exit 2; }
mkdir -p "$O/lane/wt"
git -C "$D/repo" worktree add -q --detach "$O/lane/wt/vb_lane" ea5c9fd7c4c || exit 1
( cd "$O/lane/wt/vb_lane" && git apply $P/synth_arm.patch && git apply $P/sdf_unescape_all.patch && git apply $P/kwin_start.patch ) || { echo "lane_a1: patches FAILED"; exit 1; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$T RV_R=$RES BD_SYNTH_ARM=abc9
for kv in "$@"; do export "$kv"; done
{ echo "spec $SPEC"; echo "tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; echo "res $RES $(git -C "$RES" rev-parse --short=10 HEAD)"
  echo "size_step $(md5sum < "$RES/research/tools/inplace/size_step.sh" | cut -c1-8)"; echo "env BD_SYNTH_ARM=abc9 $*"
  echo "build checkout: $(git -C "$O/lane/wt/vb_lane" rev-parse --short=11 HEAD) + $(git -C "$O/lane/wt/vb_lane" status --porcelain -uno | wc -l) files changed"; } > "$O/info.txt"
t0=$(date +%s)
flock "$D/scratch/arm.lock" taskset -c ${LANE_CPUS:-4,5} /usr/bin/time -o "$O/time.txt" -f "lane %e s wall, %U s user, %S s sys (children), max RSS %M KB" \
  nice -n 10 "$D/repo/npnr/data/cyc/rebuild_variant_ip.sh" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
rc=$?
echo "$N lane rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 "$O/lane.txt")" | tee -a "$O/info.txt"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/synth.log" "$O/synth.log" 2>/dev/null
{ echo "final sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8)"
  cat "$O/lane/sizer/bq_${K}_$S/summary.txt"
  echo "synthesis: $(grep -c 'BD_SYNTH_ARM=abc9' "$H/build.log" 2>/dev/null) arm line(s) in the build log; abc9 in synth.log: $(grep -c 'abc9' "$O/synth.log" 2>/dev/null)"
  echo "backslash-named kernel cells in the final routed JSON: $(python3 -c "import json,sys; c=list(json.load(open(sys.argv[1]))['modules'].values())[0]['cells']; print(sum(1 for n in c if n.startswith('bridge_i.udut.') and chr(92) in n))" "$H/${B}_routed.json" 2>&1)"; } >> "$O/info.txt" 2>&1
grep -E "sizer: (round [0-9]+: (in-process round|  band|xray in-process|IN-PROCESS|.* took )|M5 in-process|wrote )" "$O/pnr.log" > "$O/rounds.txt" 2>/dev/null
# the build checkout (~0.5 GB) goes now (runs/ is at its cap): its logs are copied above; the round files stay for cmp_round
git -C "$D/repo" worktree remove --force "$O/lane/wt/vb_lane" && echo "removed the build checkout" >> "$O/info.txt"
exit $rc
