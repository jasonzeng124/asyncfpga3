#!/usr/bin/env bash
# negctl_step.sh -- the patched size_step.sh by hand on a planted round dir: countloop s1 round 2 (cl_a's routed.json +
# nextpnr.sdf) with round 1's in-process files (cl_rp_chk r1: xray.sdf, arcs.tsv, xray.log, xray.stamp) planted in it.
# (1) NEXTPNR_XRAY_STAMP set to a round-2 nonce: the step must stop before the rule.  (2) no NEXTPNR_XRAY_STAMP (an old
# nextpnr, or a failed in-process write): the step must run xray_delay.py over the planted files and the rule on its
# output -> the same arcs.tsv / status / chains as cl_a's round 2.  -> runs/rcsz/negctl_step/out.txt
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/rcsz/negctl_step; RES=$D/runs/rcsz/resb
SPEC=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; A=$D/runs/rcsz/cl_a/lane/sizer/bq_countloop_1/r2; P=$D/runs/rcsz/cl_rp_chk/sizer/r1
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/rcsz SZ_R=$RES SZ_START=$RES/$(get SIZES)
for kv in $(get ENV); do export "$kv"; done
STEP=$RES/research/tools/inplace/size_step.sh
plant() { rm -rf "$O/sz"; mkdir -p "$O/sz/r2"; cp "$A/routed.json" "$A/nextpnr.sdf" "$O/sz/r2/"
  cp "$P/xray.inproc.sdf" "$O/sz/r2/xray.sdf"; cp "$P/arcs.tsv" "$P/xray.log" "$P/xray.stamp" "$O/sz/r2/"; }
mkdir -p "$O"
{
echo "== $(date -u +%FT%TZ) step $(md5sum < "$STEP" | cut -c1-8); planted: round 1's files (stamp $(cut -d' ' -f1 "$P/xray.stamp"))"
plant
echo "-- (1) NEXTPNR_XRAY_STAMP=npnr-negctl-r2 (a round-2 nonce)"
NEXTPNR_XRAY_STAMP=npnr-negctl-r2 nice -n 10 "$STEP" "$O/sz/r2" 2; echo "exit $?"
ls "$O/sz/r2" | tr '\n' ' '; echo
cmp "$P/arcs.tsv" "$O/sz/r2/arcs.tsv" && echo "arcs.tsv: still the planted round-1 file (not read: no ca/, chains.tsv, status.txt)"
plant
echo "-- (2) no NEXTPNR_XRAY_STAMP"
unset NEXTPNR_XRAY_STAMP
t0=$(date +%s); nice -n 10 "$STEP" "$O/sz/r2" 2; echo "exit $? ($(( $(date +%s) - t0 )) s)"
cmp "$A/ref_arcs.tsv" "$O/sz/r2/arcs.tsv" && echo "arcs.tsv: == xray_delay.py's on round 2 (cl_a r2 ref_arcs.tsv)"
cmp "$P/arcs.tsv" "$O/sz/r2/arcs.tsv" > /dev/null || echo "arcs.tsv: != the planted round-1 file"
grep -h "^xray_delay: INTERCONNECT" "$O/sz/r2/xray.log"
cmp "$A/status.txt" "$O/sz/r2/status.txt" && echo "status.txt == cl_a r2's: $(cat "$A/status.txt")"
cmp "$A/chains.tsv" "$O/sz/r2/chains.tsv" && echo "chains.tsv == cl_a r2's"
} > "$O/out.txt" 2>&1
