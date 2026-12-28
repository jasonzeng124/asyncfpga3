#!/bin/bash
#CLUSTER array=8,20,23,24,113,137,180,302,405,492,501,511,552,666,681,693,711,712 cores=2 mem=32G time=120
# FILED by research 2026-12-23T18:41:19Z at c100d8aad5 (v34.1a landed: the fasm2net const-LUT fix is in; rule code 38b998c0e8d1). Main START-TEST of dynbuf_ednarc task 8 at c100d8aad5 (fresh worktree, farm-like, CPUs 47/52/53): status=OK sta_meas 6334.0 hold PASS fasm 6c017ddb4b53 (= dyntool's), all 9 dynsta patches applied, wall 2:36, maxrss 1.8 GB. The four arc bodies differ only in NAME / RT.
# dynbuf_f22arc: RERUN of the 18 "lost cell arcs" rows of research/data/dynbuf/routes_f22.tsv (task N = row N), DRAFTED by helper dyntool of
# cluster-research-34200543-1 (2026-12-23); FILE ONLY AFTER dynbuf4_fasm2net_constlut.patch (cells/gls/fid/fasm2net.py) has LANDED:
# the body refuses (status=FLOW-FAILED reason=fasm2net-constlut-fix-not-in-checkout) without it.
# WHY: helper dynbuf4 (research/data/dynbuf/dynbuf4/README.md, Task B): these rows came back status=NO-CHECK reason=GLS-FAILED
# with gls.log "delay gate: 0 nocell arcs, N lost cell arcs": fasm2net.py's SDF re-key counted a DRIVER MISMATCH where nextpnr
# ties a pin to its GND / VCC net and routes it out of a LUT whose INIT is that constant (a harness bug, not Dynamatic's).
# Rows (research/data/dynbuf/dynbuf4/classify/lost_count_e7f3ba68b2.tsv, every row of this routes file with the signature
# 0 nocell / N lost, EQUIVALENT, at origin/claude/cluster e7f3ba68b2): 8,20,23,24,113,137,180,302,405,492,501,511,552,666,681,693,711,712.
# BODY: dynbuf_f22b's, unchanged (the parts of this wave differ only in NAME), plus one guard line after the patch loop.
# MEM 32G: the u8 rows (the wave's part a ran at 32G). TIME: 3 x the slowest task of the same kernel/form in this routes
# file's parts (status.txt; dyntool's times.py), rounded up; controls now run on these rows (full GLS image, P and P/2).
NAME=dynbuf_f22arc
RT=research/data/dynbuf/routes_f22.tsv; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
NT=$SHARED/research_tc/npnr_a21
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no-nextpnr-at-\$SHARED/research_tc/npnr_a21"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = e5015ac1c00ecc25 ] || fail "npnr_a21-is-not-e5015ac1c00ecc25"
export BD_NPNR_REQUIRE=a21   # toolchain.sh checks a21's fingerprint, here and in build38.sh's own call
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED(TC=npnr_a21,BD_NPNR_REQUIRE=a21)"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
ls $PS/*.patch > /dev/null 2>&1 || fail "no-patches-in-$PS"
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then echo "applied $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-neither-applies-nor-is-present"; fi
done
PMD5=$(cat $PS/*.patch | md5sum | cut -c1-12)
grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py || fail "fasm2net-constlut-fix-not-in-checkout"
grep -q '^DB_ORDER = ' cells/gls/fid/xray_delay.py && grep -q 'def dsp_loop_arcs' research/tools/suite/dyn_sta.py \
  && grep -q 'DYNSTA_GLS_CHECK' research/tools/static/dynsta_route.sh && [ -f research/tools/static/strip_dsp_checks.py ] \
  || fail "patched-tools-missing-after-apply"
IFS=$'\t' read -r _ K S F FR MF _ _ _ TB < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
# the row's front ($SHARED/dyn38/FRONT/K: a staged MILP placement front_milp/<front>__<arm>, or the on-merges front the
# static table routes): its lines of the one committed manifest (research/data/dynbuf/fronts_manifest.sha256, paths
# relative to $SHARED/dyn38), re-rooted at the front dir and written where the routes row names it; dynsta_route.sh
# checks every staged file against them (status=NO-CHECK if one differs)
mkdir -p "$(dirname "$MF")"
grep -F "  ./$FR/$K/" research/data/dynbuf/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF"
[ -s "$MF" ] || fail "no-manifest-lines-for-$FR/$K"
SMP=0; case ",$TB," in *,gls,*) SMP=1;; esac
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5 rows=$TB/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
