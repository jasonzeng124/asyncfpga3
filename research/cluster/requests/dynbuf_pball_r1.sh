#!/bin/bash
#CLUSTER array=33,34,209,210,255,256 cores=2 mem=16G time=330
# dynbuf_pball_r1: RERUN of routes_pball.tsv rows 33 / 34 (dynbuf_pballa1) and 209 / 210 (dynbuf_pballa3): Slurm-level FAILED in 1-2 s with an EMPTY
# log.txt (no result.txt); rows 255 / 256 (dynbuf_pballb): FLOW-FAILED reason=patch-strip_dsp_checks.patch-neither-applies-nor-is-present in 7 s, from
# 'cp: cannot create directory ./build/frontend/test_int16: No space left on device' on node-c1 (a farm disk, not the body). DRAFTED by helper
# dyncol of cluster-research-34200543-1 (2026-12-24), FILED by main 2026-12-24 after reading the report (research/data/dynbuf/dyncol). TIME 330 = 3 x the slowest pball row of the same kernel / form (matrix x4 port B,
# pballa3 task 215, 6557 s), rounded up to 15 min; countnegative / single_loop rows need <= 30. MEM 16G (the parts').
# COLLECT: results/dynbuf_pball* matches it. 255 / 256 HAVE a result.txt (FLOW-FAILED) in dynbuf_pballb: declare the rerun
# (supersede.py ... --rerun dynbuf_pball_r1) before collect_cols.py, as README_all pass 2 says for a rerun of a row with a result.
# BODY: dynbuf_pballa1's lines from NAME= down, byte for byte except NAME (same RT=, LC_ALL, guards, patch loop) = dynbuf_pballa2, dynbuf_pballa3, dynbuf_pballb's.
NAME=dynbuf_pball_r1
RT=research/data/dynbuf/routes_pball.tsv; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
export LC_ALL=C   # the patch loop's glob order and PMD5 depend on collation (en_US sorts dyn_sta_check.patch before
                  # dyn_sta.patch); the farm runs C, so every start-test must too (helper dynfair's finding, 12-23)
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
# v34.1b guards (helper dynwave's four lines, byte-identical to its drafts research/data/dynbuf/dynwave/drafts/dynrj341b_*):
# a Dynamatic route judged without the fasm2net const-LUT fix, dyn_sta --clock band, the CARRY4 DI arcs or port-B
# READ_FIRST is refused (status=FLOW-FAILED reason=<guard>); test_body_guards.sh
grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py || fail "fasm2net-constlut-fix-not-in-checkout"
grep -q -- "--clock band" research/tools/static/dynsta_cols.sh || fail "dynsta-clock-band-not-in-patch-set"
grep -q "def carry_di_lines" cells/gls/fid/xray_delay.py || fail "carry4-di-arcs-not-in-checkout"
grep -qF '.WRITE_MODE_B(\"READ_FIRST\")' research/tools/dyn38/wrap38.py || fail "portb-read-first-not-in-checkout"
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
