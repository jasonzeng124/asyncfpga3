#!/usr/bin/env bash
# e2e_verdict.sh NAME K [CTL] -- B's verdict on the route the in-place build shipped ($RUNS/hw/NAME, $RUNS/r/NAME/xray.sdf),
# as research/tools/suite/suite_one.sh of the B_v34 tree runs it after its loop: signoff_verdict.sh (both corners + the
# dip) beside the two SLOW-corner vertex simulations (corner_tri.py + vtx(), suite_one's own text, sourced from its lines),
# expected values from the C (suite_one's oracle); then, on a PASS and CTL=1, route_ctl.sh (ctl_fail, ctl_flip) at v1's
# point. RULE=clean: the in-place loop ended "clean 0" (the sizer's status; no trim step, no race / ceret step here).
set -uo pipefail
. /tmp/bot/tmp/s3/env.sh
NAME=$1 K=$2 DOCTL=${3:-1}
R=/tmp/bot/tmp/wt_sov3; SO1=$R/research/tools/suite/suite_one.sh
export RUNS=/tmp/bot/tmp/s3/runs; S=1; N=e2e_$NAME; RT=$NAME; HW=$RUNS/hw/$RT; RD=$RUNS/r/$RT; D=${K}_bench_gen
O=$RUNS/suite/$NAME; rm -rf "$O" "$RUNS/g/$RT"; mkdir -p "$O"; : > "$O/draws.txt"; CTL=""; AUTO_CKPT=0
V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex
MEMV=0; head -1 "$R/$V" 2>/dev/null | grep -q '^// benchvec' && MEMV=1
fin() { echo "$K $S $* $CTL" | tee "$O/result.txt"; exit 0; }
OR="research/tools/suite/oracle.sh $K"; export SUITE_NRUNS_NONDEGEN=${SUITE_NRUNS_NONDEGEN:-1}   # the spec ENV's
# suite_one.sh's own oracle block (lines 110-147: SUITE_NRUNS_NONDEGEN, the memory oracle + runstable, or the plain oracle)
sed -n '110,147p' "$SO1" > "$O/.oracle.sh"
head -1 "$O/.oracle.sh" | grep -q 'SUITE_NRUNS_NONDEGEN' && tail -1 "$O/.oracle.sh" | grep -q '^fi$' || { echo "e2e_verdict: suite_one.sh's oracle lines moved"; exit 1; }
. "$O/.oracle.sh"
echo "exp.txt $(grep -c . "$O/exp.txt") lines, vectors $(grep -c . "$R/$V") ($V), GATE_NRUNS ${GATE_NRUNS:-2 (default)}"
simline() { local f d; f=$(ls -t "$1"/*.simstamp.txt 2>/dev/null | head -1); [ -n "$f" ] || { echo " || sim=none shadow=-"; return 0; }
  echo " || $(head -1 "$f")"; d=${f%.simstamp.txt}.shadow; [ -d "$d" ] && { rm -rf "$O/shadow_draw_$2"; cp -r "$d" "$O/shadow_draw_$2"; }; return 0; }
RULE=clean; base="sdf=$(md5sum < "$HW/$D.sdf" | cut -c1-8) rule=$RULE"
# suite_one.sh's own text: vck_key + vtx (lines 233-262), the verdict and the controls (263-310)
sed -n '233,262p' "$SO1" > "$O/.vtx.sh"; sed -n '263,310p' "$SO1" > "$O/.verdict.sh"
head -1 "$O/.vtx.sh" | grep -q '^vck_key()' && head -1 "$O/.verdict.sh" | grep -q '^mkdir -p "$RUNS/g/$RT"; rm -rf "$O/signoff"' \
  && tail -1 "$O/.verdict.sh" | grep -q '^fi$' || { echo "e2e_verdict: suite_one.sh's lines moved"; exit 1; }
. "$O/.vtx.sh"
[ "$DOCTL" = 1 ] || sed -i 's/^if \[ "\$st" = PASS \]; then$/if false; then/' "$O/.verdict.sh"
T0=$(date +%s)
. "$O/.verdict.sh"
echo "status=$st $base $CTL"
echo "wall $(( $(date +%s) - T0 )) s (verdict + vertex sims$([ "$DOCTL" = 1 ] && [ "$st" != NOT-CLEAN ] && echo " + route_ctl"))"
cat "$O/signoff/time.txt"; cat "$O/draws.txt"
