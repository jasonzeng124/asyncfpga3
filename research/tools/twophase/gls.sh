#!/usr/bin/env bash
# gls.sh NAME [VEC] -- the board's measured-band GLS of one two-phase route ($RUNS/hw/NAME: build.sh or route.sh here),
# research/tools/unroll_collatz/gls.sh copied (that one is not edited) with RUNS=/tmp/bot/runs/twophase and the runt
# monitor ON (bench_gate.sh GATE_RUNTS=1; thresholds GATE_RUNTS_T, default here 150,500,0: the third = the run's loop
# threshold, the widest pulse the gate's runt model can still reject).  Otherwise unchanged: margin_gate.sh at `meas`
# (LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30, no scatter), the bits-decoded netlist
# (EQUIVALENT), GATE_ANNOTATE=1 (ANNOTATE_DONE, SDF warnings / errors counted), expected values from the C
# (kernel_oracle.sh), 2 runs per call, GATE_TBATCH 60 us.  VEC: col18 (research/data/eventgraph/gate/col18.hex, 17
# calls) or wide (research/data/ouredge/col_wide_rev.hex, item 64's 16 calls).  GLS_CORNER=min|max|worst: bench_gate's
# prjxray column (or its scattered worst case) instead of the measured band.  Work dir $RUNS/gls/NAME.VEC.CORNER; prints
# one line (also result.txt there); runts.txt (per net) beside run.log.
set -uo pipefail
N=$1; VS=${2:-col18}; R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/twophase; C=${GLS_CORNER:-meas}
case $VS in col18) V=research/data/eventgraph/gate/col18.hex;; wide) V=research/data/ouredge/col_wide_rev.hex;; *) echo "VEC: col18 | wide"; exit 1;; esac
W=$RUNS/gls/$N.$VS.$C; HW=$RUNS/hw/$N
export TC=$SHARED/research_tc/npnr_a18 GATE_RUNTS=${GATE_RUNTS:-1} GATE_RUNTS_T=${GATE_RUNTS_T:-150,500,0}
rm -rf "$W"; mkdir -p "$W"
( cd "$R" && research/tools/fifteen/kernel_oracle.sh collatz < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err"
[ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "$N NO-ORACLE" | tee "$W/result.txt"; exit 1; }
E=$W/exp.txt; [ -n "${GLS_EXP:-}" ] && E=$GLS_EXP
t0=$(date +%s)
v=$(GATE_ANNOTATE=1 GATE_TBATCH=${GATE_TBATCH:-60000} "$R/research/tools/margin/margin_gate.sh" "$HW" collatz "$R/$V" "$E" "$W/g" $C < /dev/null 2>&1 | tail -1)
L=$(find "$W/g" -name run.log | head -1); A=$(dirname "$L")/annotate.log
sl=$(python3 "$R/research/tools/suite/vec_slope.py" "$L" 2>&1 | head -1)
# latmin x the bench period of its BENCHRES line (fclk_ps: bench_gate.sh runs the bench at bench_sta.py's period, 12 ns
# or longer at max -- benchclk3, audit T273 B3-4); a line without fclk_ps: 12 ns at meas, else NA (period not known)
lat=$(python3 - "$L" "$C" <<'PY'
import re, sys
per = {}
for l in open(sys.argv[1]):
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "batch" in d and "latmin" in d:
            if "fclk_ps" not in d and sys.argv[2] != "meas":
                print("lat_call_sum_ns=NA(no fclk_ps at %s)" % sys.argv[2]); sys.exit(0)
            per[int(d["batch"])] = int(d["latmin"]) * int(d.get("fclk_ps", 12000)) // 1000
print("lat_call_sum_ns=%d nvec=%d" % (sum(per.values()), len(per)) if per else "lat_call_sum_ns=NA")
PY
)
ann=$(grep -c ANNOTATE_DONE "$A" 2>/dev/null); sw=$(grep -ciE 'SDF (WARNING|ERROR)' "$A" 2>/dev/null)
cp "$(dirname "$L")/runts.txt" "$W/runts.txt" 2>/dev/null
echo "$N $VS $C | $v | ANNOTATE_DONE=$ann sdf-warn/err=$sw | $sl | $lat | $(( $(date +%s) - t0 ))s" | tee "$W/result.txt"
