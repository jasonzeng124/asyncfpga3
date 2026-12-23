#!/usr/bin/env bash
# run_task.sh NAME TASK TCDIR [VAR=VALUE...] -- one route of research/data/static/dyn_routes.tsv run locally as
# research's dynsta_a21 body runs a task (research/cluster/requests/dynsta_a21a.sh, filed at ec1908c88c), in the research
# tree runs/holddyn/rtree (ec1908c88c + the 9 dynsta patches, applied once), with:
#   TC = TCDIR instead of $SHARED/research_tc/npnr_a21, NP_WANT = its sha256 prefix, BD_NPNR_REQUIRE=a21 (toolchain.sh
#   checks a21's fingerprint, here and in build38.sh: every npnr-hold* binary carries a21), XRAY_DB_ORDER=1,
#   DYNSTA_U_FRAC=0.03, DYNSTA_HOLD_U_PS=0, the same unsets, and on the GLS sample DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1
#   DYN38_J=2 -- the body's env exactly;
#   $SHARED = runs/holddyn/shared (staged exports made by stage.sh, checked against the manifests by dynsta_route.sh);
#   KEEP_BUILD=1 (local: keep the route files to compare); VAR=VALUE exported after (NEXTPNR_HOLD_FIX=1 ...; nextpnr is
#   run by build38.sh with the environment it inherits, so they reach it).
# Then: nextpnr's hold_fix lines -> OUT/hold_fix.txt. Bulk in runs/holddyn/NAME. Under scratch/arm.lock, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; TASK=$2; T=$(readlink -f "$3"); shift 3
R=$D/runs/holddyn/rtree; OUT=$D/runs/holddyn/$N
rm -rf "$OUT"; mkdir -p "$OUT" "$D/runs/holddyn/tmp"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 SHARED=$D/runs/holddyn/shared TMPDIR=$D/runs/holddyn/tmp OUT TASK
NP=$(sha256sum "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
cd "$R"
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
export BD_NPNR_REQUIRE=a21
TC=$T BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
for p in $(LC_ALL=C ls $PS/*.patch); do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-not-present"; fi
done
PMD5=$(export LC_ALL=C; cat $(ls $PS/*.patch) | md5sum | cut -c1-12)
IFS=$'\t' read -r _ K S F _ < <(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
FIRST=$(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v k="$K" '$2 == k && $4 == "x2" {print $1; exit}')
SMP=0; [ "$FIRST" = "$TASK" ] && SMP=1
export TC=$T NP_WANT=$NP XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0 KEEP_BUILD=1
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG NEXTPNR_HOLD_FIX NEXTPNR_HOLD_CHECK NEXTPNR_HOLD_REPORT NEXTPNR_HOLD_SDF NEXTPNR_HOLD_DEBUG NEXTPNR_HOLD_DSP_REG NEXTPNR_HOLD_DEPTH2 NEXTPNR_HOLD_BOX2
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
for kv in "$@"; do export "$kv"; done
echo "run_task $N task $TASK ($K s$S $F, sample $SMP) tc $T nextpnr $NP env $* tree $(git rev-parse --short=10 HEAD)+patches $PMD5" > "$OUT/info.txt"
[ "${ARM_LOCK_HELD:-0}" = 1 ] || { exec 9> "$D/scratch/arm.lock"; flock 9; }   # queue4.sh holds it for the whole queue
t0=$(date +%s)
nice -n 10 research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1; rc=$?
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5/" "$OUT/result.txt"
echo "dynsta_task rc $rc, $(( $(date +%s) - t0 )) s" >> "$OUT/info.txt"
grep -h 'hold_fix' "$OUT"/dyn38/*/route/pnr.log > "$OUT/hold_fix.txt" 2>/dev/null
echo "== $N: $(cat "$OUT/info.txt" | tail -1)"; cat "$OUT/result.txt" 2>/dev/null
grep -E 'hold_fix: (before|after round|[0-9]+ failing|nothing)' "$OUT/hold_fix.txt" | cut -c1-300
