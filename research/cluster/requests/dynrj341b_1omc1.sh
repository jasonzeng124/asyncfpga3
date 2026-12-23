#!/bin/bash
#CLUSTER array=276-330 cores=2 mem=16G time=120
# dynrj341b_1omc1: SPLIT COPY (helper v34flow, 2026-12-23) of dynwave's draft dynrj341b_1omc (110 tasks): its tasks 276-330 only, same body;
# the farm's 250-task cap (queued or running) would hold the whole 110-task request behind any running wave.
# dynrj341b_1omc: v34.1b RE-JUDGE of rows 276-385 of research/data/dynbuf/routes_om.tsv (110 tasks; task N = row N), DRAFTED by helper dynwave of
# cluster-research-34200543-1 (2026-12-23). FILE ONLY AT v34.1b (the four guards below refuse without it). REPLACES the rows of
# dynbuf_oma/omb/omc (+ dynbuf_omarc): pass 2 collects results/dynrj341b_* ONLY (keep/README.md 'Collect'), never next to the old requests.
# WHY: v34.1b changes every Dynamatic period column: (a) dyn_sta --clock band (dyntool dd6d3965) moves sta_meas, the GLS
# check's P, by -40..+29 ps on every row; (b) CARRY4 DI arcs in xray.sdf (dyntool a2e9ef93 / carrydi) raise sta_meas,
# sta_so_slow and sta_so_crpr_u by 40-300 ps on ~200 of the 1242 CARRY4-critical rows and change the GLS image of every
# route with a used DI pin; (c) port-B READ_FIRST (dyntool b716482e) changes the netlist, fasm and DIB window of every
# WRAP38_PORTB=1 row. No Dynamatic route is cached (the farm keeps no SDF / fasm; \$SHARED/rcache holds ours only), so
# each row is rebuilt (deterministic: fasm_md5 must equal the old row's on non-port-B rows) and re-judged with its
# controls (GLS at P = ceil(sta_meas/10)*10 PASS, at P/2 FAIL, flip): P moves on nearly every row (both ways), and the
# old controls ran with pre-ctlfix tools (om rows: none at all).
# BODY: dynbuf_f22c's executable lines, unchanged except NAME / RT, `export LC_ALL=C` after `set -uo pipefail` (as
# research/tools/dynbuf/req/route_body.sh with dynwave_route_body_lc_all.patch), and four guard lines after the patch loop:
# the fasm2net const-LUT fix (v34.1a), --clock band in the patched dynsta_cols.sh, carry_di_lines in xray_delay.py,
# WRITE_MODE_B("READ_FIRST") in wrap38.py -> status=FLOW-FAILED reason=<guard> without them. The DI part is carrydi's
# (53b88ac2 or its landed version; 'def carry_di_lines' is in it and in dyntool's a2e9ef93) and lands with
# dynwave_dynsta_xray_delay_recut.patch; without the re-cut the patch loop refuses (xray_delay.patch neither applies nor
# is present). dynsta set md5 at v34.1b (C): 902edb1d502b if nothing else in research/data/static/patches/dynsta moves.
# CHECK AT FILING: the guard tokens against the LANDED v34.1b; research/cluster/requests has no other dynrj341b_* file.
# MEM 16G (the original part's). TIME 120: 3 x the projected slowest row of this part (2213 s, row 356 video_filter x2), rounded up to 15 min; history = status.txt of dynbuf_oma/omb/omc (+ dynbuf_omarc) (keep/tools/part_times.py). om rows never ran controls (oma / omb / omc at f095e385ee / f1a2454308, before 22c1cfb598): projected = om seconds + the full GLS image (200 s, u8 400 s) + the slowest ctl wall of the same kernel / form in the controlled waves, at least the slowest controlled row of the same kernel / form.
# PREDICTION: keep/README.md 'PREDICTION' (per request; from dyntool's measured rows and the farm rows).
# START-TEST: keep/README.md 'Start-tests' (the same executable lines on every part; S1 f22c 345, S2 f20c 408, S3 f22d 672, S4 om 196).
NAME=dynrj341b_1omc1
RT=research/data/dynbuf/routes_om.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
