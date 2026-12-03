#!/usr/bin/env bash
# draws.sh NAME K S [ND]: the judge's draws on runs/sz/hw/NAME, as research/tools/suite/suite_one.sh runs them with
# DRAW_MODEL=m50 (bench_gate_m50.sh; the draw vector V and its oracle; K = 10000 + 100 S + j, S the SPEC's seed even
# when the route was built on a retry seed, as the suite does); DRAW_JOBS at a time. Prints "NAME PASS|FAIL n/ND".
D=$HOME/dev2/proj/afpga-npnr; NAME=$1; K=$2; S=$3; ND=${4:-4}; R=$D/wt/res17s
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/x26 RUNS=$D/runs/sz
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  isprime) V=research/data/alltable/isp17.hex; OR="research/tools/fifteen/kernel_oracle.sh isprime";;
  gcd) V=research/data/suite/vec/gcd8.hex; OR="research/data/gcd_draws/gcd_oracle.sh";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
O=$RUNS/judge/$NAME; mkdir -p "$O"; : > "$O/draws.txt"; Dn=${K}_bench_gen; HW=$RUNS/hw/$NAME; RD=$RUNS/r/$NAME
if head -1 "$R/$V" 2>/dev/null | grep -q '^// benchvec'; then
  ( cd "$R" && ORACLE_RUNS=${GATE_NRUNS:-2} ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" \
    || { echo "$NAME NO-ORACLE"; exit 1; }
  export GATE_MEMEXP="$O/memexp.txt"
else
  ( cd "$R" && $OR < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$NAME NO-ORACLE"; exit 1; }
  [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "$NAME NO-ORACLE (line count)"; exit 1; }
fi
[ -f "$RD/xray.sdf" ] || { echo "$NAME no xray.sdf"; exit 1; }
draw() { local k=$1 W=$RUNS/g/$NAME/d$1 g
  mkdir -p "$W"; cp "$RD/xray.sdf" "$W/xray.sdf"
  g=$(GATE_RUNTS=${GATE_RUNTS-1} nice -n 10 "$R/research/tools/corner/bench_gate_m50.sh" "$HW" "$Dn" "$W" "$R/$V" "$O/exp.txt" "$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$W/draw_$k.txt" 2>/dev/null) $(grep -o 'model m50 .*' "$W/draw_$k.txt" 2>/dev/null) :: ${g:-none}" > "$O/draw_$k.txt"
  rm -rf "$W/env"; }
cd "$R"
for j in $(seq 1 "$ND"); do draw $((10000 + 100 * S + j)) &
  while [ "$(jobs -rp | wc -l)" -ge "${DRAW_JOBS:-2}" ]; do sleep 5; done; done; wait
pass=0
for j in $(seq 1 "$ND"); do k=$((10000 + 100 * S + j)); cat "$O/draw_$k.txt" >> "$O/draws.txt"; grep -q ":: PASS " "$O/draw_$k.txt" && pass=$((pass + 1)); done
st=PASS; [ "$pass" = "$ND" ] || st=FAIL
echo "$NAME $st $pass/$ND"
