#!/usr/bin/env bash
# front_milp.sh K FIXROOT OUT ALGO [CP] [FREQ_CSV] [REF] -- research/tools/dyn38/front.sh for ONE kernel with the buffer
# placement chosen: ALGO = on-merges (the headline's: the cluster's dynamatic-opt, exactly front.sh's four calls) or
# fpga20 / fpl22 (Dynamatic's MILP at target period CP ns, solved by CBC: the CBC-enabled dynamatic-opt DOPT_MILP,
# built by build_dynopt_cbc.sh from the same Dynamatic commit, with compile.sh's own flags: frequencies=FREQ_CSV
# timing-models spec-timing-models target-period=CP timeout=MILP_TIMEOUT). Every other step is front.sh's, with the
# cluster's binary (canonicalize / hoist, unit impl attrs, lower-handshake-to-hw), so the two arms differ only in the
# buffers. Then dyn_export.py -> OUT/v/; the suite vectors (front.sh's choice) -> vec.hex / vec.src;
# dynamatic_est.py (with the FIFO_BREAK_NONE / FIFO_BREAK_DV models, DYNEST_EXPORT = this export.mlir) -> est.txt,
# must say "status: ok" (every call's result and arrays = the C); dyn_vsim.py (the exported Verilog, zero delay:
# results, arrays and cycles against the estimator) -> vsim.txt, must be clean; shape.py -> shape.txt.
# REF (optional): the staged on-merges front of this kernel and form ($SHARED/dyn38/<front>/K). Its vectors (vec.hex,
# vec.src) are used instead of front.sh's choice by name (the validation kernels' vectors live in their front only), and
# with ALGO on-merges hw.mlir must equal REF/hw.mlir byte for byte, else the line says DIFFERS and the exit is 1.
# A MILP arm's line gives CBC's verdict per MILP ("cbc O3": 3 optimal; T: stopped on the time limit, the incumbent used).
# OUT is a front.sh-style K dir: build38.sh OUT K BUILD SEED routes it. Prints one line.
# Env: R (the worktree, default: this script's repo), DYN (cluster Dynamatic: dynamatic-opt, data/; also the estimator's
#      DYNAMATIC_DIR and dyn_export.py's --dynamatic; the farm uses the copy $SHARED/dynbuf_tc/dyn), DOPT_MILP
#      (default $SHARED/dynbuf_tc/bin/dynamatic-opt), CBC_BIN (dir with cbc, default $SHARED/dynbuf_tc/cbc/bin),
#      MILP_TIMEOUT (default 300, compile.sh's), FE_SRC (fixture root for the est's C lookup: FIXROOT).
set -uo pipefail
K=$1; FX=$(cd "$2" 2>/dev/null && pwd)/$K/comp/handshake_transformed.mlir; mkdir -p "$3"; W=$(cd "$3" && pwd); ALGO=$4; CP=${5:-}; FQ=${6:-}; REF=${7:-}
R=${R:-$(cd "$(dirname "$0")/../../.." && pwd)}
DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt; export DYNAMATIC_DIR=$DYN   # the estimator's Dynamatic too
DOPT_MILP=${DOPT_MILP:-$SHARED/dynbuf_tc/bin/dynamatic-opt}; CBC_BIN=${CBC_BIN:-$SHARED/dynbuf_tc/cbc/bin}
[ -f "$FX" ] || { echo "$K | no fixture $FX"; exit 1; }
rm -rf "$W/v" "$W/milp"; : > "$W/dopt.err"
case $ALGO in
  on-merges)
    "$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
      "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2>> "$W/dopt.err" \
      || { echo "$K | $ALGO | dynamatic-opt FAILED ($(tail -1 "$W/dopt.err" | cut -c1-100))"; exit 1; } ;;
  fpga20|fpl22)
    [ -s "$FQ" ] || { echo "$K | $ALGO | no frequencies CSV"; exit 1; }
    mkdir -p "$W/milp"; cp "$FQ" "$W/milp/frequencies.csv"
    ( cd "$W/milp" && PATH=$CBC_BIN:$PATH /usr/bin/time -f "milp_wall_s %e maxrss_kb %M" "$DOPT_MILP" "$FX" \
        --handshake-set-buffering-properties=version=fpga20 \
        "--handshake-place-buffers=algorithm=$ALGO solver=cbc frequencies=$W/milp/frequencies.csv timing-models=$DYN/data/components.json spec-timing-models=$DYN/data/spec-timing.json target-period=$CP timeout=${MILP_TIMEOUT:-300} dump-milp-models" \
        > "$W/buffered.mlir" 2> "$W/milp/dopt_milp.err" ) \
      || { grep -q 'The model is infeasible' "$W/milp/dopt_milp.err" && { echo "$K | $ALGO CP $CP | MILP INFEASIBLE (Dynamatic: The model is infeasible!) $(grep -oP 'milp_wall_s \S+' "$W/milp/dopt_milp.err")"; exit 1; }
           echo "$K | $ALGO CP $CP | MILP FAILED ($(grep -v '^ *[0-9]* *dynamatic-opt\|Stack dump\|PLEASE' "$W/milp/dopt_milp.err" | tail -2 | tr '\n' ' ' | cut -c1-160))"; exit 1; } ;;
  *) echo "unknown ALGO $ALGO"; exit 2;;
esac
"$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" \
       > "$W/export_impl.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err" \
  || { echo "$K | $ALGO $CP | lowering FAILED ($(tail -1 "$W/dopt.err" | cut -c1-100))"; exit 1; }
if [ -n "$REF" ] && [ "$ALGO" = on-merges ]; then
  cmp -s "$W/hw.mlir" "$REF/hw.mlir" || { echo "$K | on-merges - | hw.mlir DIFFERS from the staged front $REF/hw.mlir"; exit 1; }
fi
nb=$(grep -c "= buffer " "$W/export.mlir"); bt=$(grep -oP 'bufferType = "?\K[A-Z_]+' "$W/export.mlir" | sort | uniq -c | awk '{printf "%s:%s ", $2, $1}')
python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" --dynamatic "$DYN" > "$W/export.log" 2>&1 \
  || { echo "$K | $ALGO $CP | export FAILED ($(tail -1 "$W/export.log" | cut -c1-140))"; exit 1; }
if [ -n "$REF" ]; then cp "$REF/vec.src" "$W/vec.src" && cp "$REF/vec.hex" "$W/vec.hex" || { echo "$K | $ALGO $CP | no vectors in $REF"; exit 1; }
else
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex;; collatz) V=research/data/eventgraph/gate/col18.hex;;
  collatz64) V=research/data/eventgraph/gate/c6419.hex;; ipow) V=research/data/eventgraph/gate/ipow17.hex;;
  isprime) V=research/data/alltable/isp17.hex;; gcd) V=research/data/eventgraph/gate/gcd18.hex;;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex;;
esac
echo "$V" > "$W/vec.src"; cp "$R/$V" "$W/vec.hex"
fi
V=$W/vec.hex
( cd "$R" && DYNEST_EXPORT=$W/export.mlir timeout 3600 python3 research/tools/suite/dynamatic_est.py "$K" "$V" \
    --fixtures "$(cd "$2" && pwd)" ) > "$W/est.txt" 2>&1
grep -q '^status: ok' "$W/est.txt" || { echo "$K | $ALGO $CP | estimator: $(grep '^status' "$W/est.txt" | head -1)$(tail -1 "$W/est.txt" | cut -c1-120)"; exit 1; }
# dyn_vsim on the export as it is; if a call differs, again on a copy whose `always @(*)` / `always @(ins_valid)`
# blocks are always_comb (build38.sh's RTL-check copy: iverilog never runs an @(*) block at time 0, so a merge / mux
# that no input event reaches stays x -- seen on memsum fpga20 CP 2.5 / 3, first call only, x result at cycle 1;
# synthesis reads the export unchanged). Both runs are kept; the line says which one was clean.
VS=plain
timeout 3600 python3 "$R/research/tools/suite/dyn_vsim.py" "$W/v" "$K" "$W/est.txt" --buffered "$W/export.mlir" \
    --vectors "$V" > "$W/vsim.txt" 2>&1 || {
  mv "$W/vsim.txt" "$W/vsim_plain.txt"; rm -rf "$W/vfix"; cp -r "$W/v" "$W/vfix"
  sed -i -E 's/always @\((\*|ins_valid)\)\s*begin/always_comb begin/' "$W"/vfix/*.v
  timeout 3600 python3 "$R/research/tools/suite/dyn_vsim.py" "$W/vfix" "$K" "$W/est.txt" --buffered "$W/export.mlir" \
    --vectors "$V" > "$W/vsim.txt" 2>&1 || { echo "$K | $ALGO $CP | dyn_vsim FAILED (also with always_comb): $(tail -1 "$W/vsim.txt" | cut -c1-120)"; exit 1; }
  rm -rf "$W/vfix"; VS="always_comb (plain: $(tail -1 "$W/vsim_plain.txt" | grep -oP '\d+ calls, \d+ differ'))"; }
python3 "$R/research/tools/dyn38/shape.py" "$W" "$K" > "$W/shape.txt" 2>&1 || { echo "$K | shape.py FAILED: $(tail -1 "$W/shape.txt")"; exit 1; }
cyc=$(grep -oP '^  call .* cycles +\K\d+' "$W/est.txt" | awk '{s += $1} END {print s}')
mw=$(grep -oP 'milp_wall_s \K\S+' "$W/milp/dopt_milp.err" 2>/dev/null)
# CBC's verdict on each MILP it solved (Dynamatic solves one per CFDFC, then the whole circuit): O optimal, T stopped on
# the time limit (the incumbent is used, as Dynamatic does), else the first word of CBC's Result line
tl=$(cat "$W"/milp/cbc_output_*.log 2>/dev/null | grep -oP '^Result - \K.*' | awk '/^Optimal/ {o++; next} /time limit/ {t++; next}
  {x = x $1 ","} END {s = ""; if (o) s = s "O" o; if (t) s = s "T" t; if (x != "") s = s "X:" x; print s}')
[ -n "$tl" ] && tl=" cbc $tl"; rm -f "$W"/milp/*.lp
echo "$K | $ALGO ${CP:--} | ok | buffers $nb [$bt] | cycles_sum $cyc | $(tail -1 "$W/vsim.txt" | grep -oP '\d+ calls, \d+ differ') | milp_wall_s ${mw:--}$tl | hw $(md5sum < "$W/hw.mlir" | cut -c1-8) | vsim $VS"
