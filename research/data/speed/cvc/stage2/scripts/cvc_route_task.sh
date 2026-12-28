#!/bin/bash
# cvc_route_task.sh -- farm body (one task = one route): the edge flow's ship judge on route TASK of
# research/data/speed/rule/rv3_routes.txt (the 175 routes v30 ships) under vvp and under OSS CVC, compared. The owner's
# bar for CVC replacing vvp (PROGRAM 21:20 / 22:37): the same verdict line and the same per-call lines on every route.
#   1. the toolchain: $SHARED/research_tc/<list's npnr_aNN> (cells/verify/toolchain.sh), and the CVC install
#      $CVC_DIR (default $SHARED/research_tc/cvc_940440a4: its cvc_check.sh -- binary sha256, gcc / as present,
#      $dist_normal / $random / $dist_uniform equal to vvp's).
#   2. the route, as research/tools/ouredge/edge_task.sh rebuilds it: INPLACE=1 (every route of the list) ->
#      research/tools/suite/board_rebuild.sh in this checkout, else research/tools/rebuild_prefix.sh; then the SDF-md5
#      check. route=as-spec when board_rebuild says OK and the SDF md5 is the spec's. When the SDF is not the spec's
#      (some v30 specs no longer rebuild byte for byte at HEAD: binary_search s1 gives 39de5d0b, not 46615871),
#      board_rebuild stops before the trims and leaves the build's own (untrimmed) bits and routed json, a consistent
#      circuit: both simulators judge THOSE bits, recorded as route=rebuilt(sdf_X_not_Y.untrimmed). Any other refusal:
#      REBUILD-FAILED.
#   3. vectors and expected values as edge_task.sh makes them (suite_one.sh's case block; benchvec files through
#      oracle_mem.sh with ORACLE_RUNS=2 and GATE_MEMEXP, else the C through the kernel's oracle).
#   4. vvp: research/tools/margin/margin_gate.sh HW K VEC EXP W meas with GATE_TBATCH=1200000 (edge_task's ship judge)
#      and GATE_RUNTS=1 (suite_one.sh's default: report only, the runt monitor compiled in; CVC_RUNTS= turns it off), at
#      META seed 0 and (CVC_META1=1, default) META seed 1 (+META_SEED=1: the fid model's metastability draws).
#   5. CVC: cvc_gate.sh (this dir) on the work dir margin_gate left (W/env: the same netlist_split.v, fid/, monitors),
#      the same plusargs; then compare.sh: the verdict line (bench_gate.sh's own python) and every
#      ^(BENCH|RUNT|MEMPORT|RAMB18 ) line of run.log. SAME iff equal at every META seed run.
# result.txt: status=SAME|DIFFERENT|CVC-FAILED|NO-CVC|REBUILD-FAILED|NO-ORACLE|FLOW-FAILED kernel seed route=...
#   m0=SAME|DIFFERENT m1=... vvp0="<verdict>" t_vvp0 t_cvc0 (s: the simulator alone, compile + run) ... nextpnr cvc.
# Kept in OUT: task.txt, toolchain.txt, cvc_check.txt, rebuild.txt, exp.txt, verdict_{vvp,cvc}_m*.txt,
#   bench_{vvp,cvc}_m*.txt (the compared lines), cmp_m*.txt, times.txt (each vvp / iverilog / cvc64 / cvcsim call).
# Cores: 2 (the two META seeds side by side). Memory: an x8 route's vvp ~2.4 GB and iverilog ~4.6 GB each.
set -uo pipefail
# The rebuild runs yosys: yosys-abc hangs at 0 CPU when TMPDIR is on the scratch filesystem (research agent, 12-22 03:2x;
# 3 of 3 for two helpers). Keep TMPDIR node-local.
case "${TMPDIR:-}" in ""|"${SHARED:-/nonexistent}"*|/orcd/*) export TMPDIR=/tmp/bot/tmp/cvc;; esac; mkdir -p "$TMPDIR"
R=$(pwd); CS=$(cd "${CVC_SCRIPTS:-$R/research/data/speed/cvc/scripts}" && pwd)
CD=${CVC_DIR:-$SHARED/research_tc/cvc_940440a4}
read -r SPEC TCN < <(sed -n "${TASK}p" "$R/research/data/speed/rule/rv3_routes.txt")
res() { echo "status=$1 kernel=${K:-?} seed=${S:-?} ${2:-} nextpnr=${NP:-?} cvc=$(basename "$CD")" > "$OUT/result.txt"; exit 0; }
[ -n "${SPEC:-}" ] || res FLOW-FAILED "(no line $TASK in rv3_routes.txt)"
SPEC=$R/$SPEC
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1); D=${K}_bench_gen
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
TC=$TC BD_TOOLCHAIN_LOG=/dev/null "$R/cells/verify/toolchain.sh" > "$OUT/toolchain.txt" 2>&1 || res FLOW-FAILED "(toolchain.sh, TC $TCN)"
"$CD/cvc_check.sh" "$CD" > "$OUT/cvc_check.txt" 2>&1 || res NO-CVC "($(tail -1 "$OUT/cvc_check.txt" | cut -c1-150))"
echo "cvc_route task $TASK: $SPEC, TC $TCN (nextpnr $NP), checkout $(git -C "$R" rev-parse --short HEAD), $(tail -1 "$OUT/cvc_check.txt")" > "$OUT/task.txt"
# timing: every simulator / compiler call through a wrapper on PATH (times.txt: seconds user+sys, wall, max RSS KB)
TB=$RUNS/tbin; mkdir -p "$TB"
for t in vvp iverilog; do
  real=$(command -v $t) || res FLOW-FAILED "(no $t)"
  cat > "$TB/$t" <<EOF
#!/bin/sh
exec /usr/bin/time -f "$t %U %S %e %M \$PWD" -a -o "$OUT/times.txt" "$real" "\$@"
EOF
  chmod +x "$TB/$t"
done
export PATH=$TB:$PATH
if [ ! -d "$R/build/frontend/$K" ]; then   # the farm fills build/frontend; a local checkout may not have it
  mkdir -p "$R/build/frontend" && cp -r "$R/cloud/fixtures/frontend/$K" "$R/build/frontend/" || res FLOW-FAILED "(no fixture for $K)"
fi

# 2. the route
BQ=$RUNS/bq; HW=$BQ/hw/bq_${K}_$S
if grep -q '^INPLACE=1' "$SPEC"; then
  ( cd "$R" && BQ_RUNS=$BQ BQ_LANE=cvc research/tools/suite/board_rebuild.sh "$SPEC" ) > "$OUT/rebuild.txt" 2>&1 < /dev/null
else
  "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$BQ" cvc > "$OUT/rebuild.txt" 2>&1 < /dev/null
fi
sdf=$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)
if grep -q "board_rebuild: $K seed $S OK" "$OUT/rebuild.txt" && [ "$sdf" = "$WS" ]; then
  RT=as-spec
elif grep -q "board_rebuild: sdf $sdf, not $WS" "$OUT/rebuild.txt" && [ -s "$HW/$D.bit" ] && [ -s "$HW/${D}_routed.json" ]; then
  RT="rebuilt(sdf_${sdf}_not_$WS.untrimmed)"
else
  res REBUILD-FAILED "($(tail -1 "$OUT/rebuild.txt" | cut -c1-150))"
fi

# 3. vectors and expected values (edge_task.sh's)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OC=""
read -r V OC <<< "$(cd "$R" && eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
[ -n "$V" ] && [ -f "$R/$V" ] || res NO-ORACLE "route=$RT (no vector file for $K)"
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$OUT/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > "$OUT/exp.txt" 2> "$OUT/oracle.err" || res NO-ORACLE "route=$RT"
  ME=$OUT/memexp.txt
else
  ( cd "$R" && $OC < "$V" ) > "$OUT/exp.txt" 2> "$OUT/oracle.err" &&
    [ "$(grep -c . "$OUT/exp.txt")" = "$(grep -c . "$R/$V")" ] || res NO-ORACLE "route=$RT"
fi
echo "route=$RT vectors $V ($(grep -c . "$OUT/exp.txt") calls${ME:+, arrays checked})" >> "$OUT/task.txt"

# 4 + 5. one META seed: vvp (margin_gate.sh), then CVC on the work dir it left, then the comparison
one() {
  local m=$1 W=$RUNS/g_m$1 pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
  ( [ -n "$ME" ] && export GATE_MEMEXP=$ME; export GATE_RUNTS=${CVC_RUNTS-1} GATE_TBATCH=1200000 GATE_PLUSARGS=$pa
    t0=$(date +%s)
    "$R/research/tools/margin/margin_gate.sh" "$HW" "$K" "$R/$V" "$OUT/exp.txt" "$W" meas < /dev/null 2>&1 | tail -1 > "$OUT/verdict_vvp_m$m.txt"
    echo "margin_gate_m$m wall $(( $(date +%s) - t0 ))" >> "$OUT/times.txt"
    [ -s "$W/env/run.log" ] && [ -s "$W/env/netlist_split.v" ] || { echo "VVP-FAILED" >> "$OUT/verdict_vvp_m$m.txt"; exit 0; }
    t0=$(date +%s)
    R=$R CVC=$CD/cvc64 "$CS/cvc_gate.sh" "$W/env" "$R/$V" "$OUT/exp.txt" "$RUNS/c_m$m" > "$OUT/verdict_cvc_m$m.txt" 2>&1
    echo "cvc_gate_m$m wall $(( $(date +%s) - t0 ))" >> "$OUT/times.txt"
    for f in compile run; do
      [ -f "$RUNS/c_m$m/$f.time" ] && echo "cvc_$f m$m $(grep -E 'User time|System time|Elapsed|Maximum resident' "$RUNS/c_m$m/$f.time" | sed 's/.*: //' | tr '\n' ' ')" >> "$OUT/times.txt"
    done
    "$CS/compare.sh" "$OUT/exp.txt" "$W/env/fid" "$W/env/run.log" "$RUNS/c_m$m/run.log" > "$OUT/cmp_m$m.txt" 2>&1
    grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$W/env/run.log" > "$OUT/bench_vvp_m$m.txt"
    grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$RUNS/c_m$m/run.log" > "$OUT/bench_cvc_m$m.txt"
    tail -3 "$RUNS/c_m$m/compile.log" > "$OUT/cvc_compile_tail_m$m.txt" 2>/dev/null
    rm -f "$RUNS/c_m$m/cvcsim" )
}
MS="0"; [ "${CVC_META1:-1}" = 1 ] && MS="0 1"
for m in $MS; do one "$m" & done; wait
st=SAME; f=""
for m in $MS; do
  c=$(tail -1 "$OUT/cmp_m$m.txt" 2>/dev/null)
  if grep -q 'VVP-FAILED' "$OUT/verdict_vvp_m$m.txt" || ! [ -s "$OUT/verdict_vvp_m$m.txt" ]; then st=FLOW-FAILED; c=VVP-FAILED
  elif grep -q 'CVC COMPILE FAILED' "$OUT/verdict_cvc_m$m.txt"; then [ "$st" = SAME ] && st=CVC-FAILED; c=CVC-COMPILE-FAILED
  elif [ "$c" != IDENTICAL ]; then [ "$st" = FLOW-FAILED ] || st=DIFFERENT; c=DIFFERENT
  else c=SAME; fi
  tv=$(awk -v m="m$m" '$1=="vvp" && $0 ~ "/g_"m"/env" {u+=$2+$3} END {printf "%d", u}' "$OUT/times.txt" 2>/dev/null)
  ti=$(awk -v m="m$m" '$1=="iverilog" && $0 ~ "/g_"m"/env" {u+=$2+$3} END {printf "%d", u}' "$OUT/times.txt" 2>/dev/null)
  tc=$(awk -v m="m$m" '$1=="cvc_compile" && $2==m {u+=$3+$4} $1=="cvc_run" && $2==m {u+=$3+$4} END {printf "%d", u}' "$OUT/times.txt" 2>/dev/null)
  f="$f m$m=$c vvp$m=\"$(head -1 "$OUT/verdict_vvp_m$m.txt" | cut -c1-120)\" t_ivl$m=$ti t_vvp$m=$tv t_cvc$m=$tc"
done
res "$st" "route=$RT$f"
