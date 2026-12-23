#!/bin/bash
#CLUSTER array=34,35,57,76,78,101 cores=2 mem=16G time=30
# dynbuf_altr: a rerun of 6 rows of research/data/dynbuf/routes_alt.tsv (task N = row N), FILED by research 2026-12-23T14:38:18Z,
# parent 926dc7528f. The rows came back CONTROL-FAILED in dynbuf_altb (8e9feae83f) on ctl_neg alone: the GLS PASSED at half the
# static period (fold64 x2 v20 fpga20_64 / fpl22_100, iterative_sqrt x2 v20 fpga20_64, prime x2 val fpga20_32 / fpl22_100,
# test_memory_10 x2 val fpga20_16). This rerun uses dyn_ctl.sh's P/4 step, landed with this file: when P/2 passes, one
# more GLS run at P/4; ok only if it fails; result.txt gains ctl_neg_div=2|4.
# PREDICTION (research, 2026-12-23T14:38:18Z, before any run): every row status=OK with ctl_neg=ok ctl_neg_div=4 and ctl_flip=ok (70 %;
# at P/4 these clocked circuits run at 3.1-6.9 ns, below what their passing paths need); the route columns identical
# to dynbuf_altb's same task (sdf / fasm md5, sta_meas): same inputs, same seed, same nextpnr. Any row with P/4 passing
# too (BAD(..._and_P/4_...)) is a route whose static period is more than 4x what its vectors exercise: reported, not refused.
# TIME 30 = ~3x the slowest with the extra GLS run (these 6 took 98, 131, 133, 140, 161, 164 s there); one extra GLS run per row.
# BODY: dynbuf_altb's, unchanged except NAME.
NAME=dynbuf_altr
RT=research/data/dynbuf/routes_alt.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
