#!/usr/bin/env bash
# trace_m5.sh RD BAND OUT [GUARD_LO GUARD_HI PAD_STALL] -- M5 part (b): one band of a Python-step round RD (its
# ca/rule_BAND/soak.sdf, routed.json, ca/seed1/pnr/sizes.vh) sized three times by rulec_size with RULEC_TRACE=1:
#   py  = --py-round, CPython orders (the Python step = the harness build, EXACT)
#   fpc = full precision, CPython orders            (the rounding alone)
#   fp  = full precision, canonical orders           (the flow build)
# then trcmp.py (data/rulec4) on py vs fpc: the first verify run that decides differently, with its margins; and the
# sizes.vh differences of each pass against py.  Output OUT/{py,fpc,fp}/ and OUT/*.err.
set -u
D=$HOME/dev2/proj/afpga-npnr; R=$(readlink -f "$1"); b=$2; mkdir -p "$3"; O=$(readlink -f "$3")
GL=${4:-0.90}; GH=${5:-1.10}; PS=${6:-10}
B=$D/runs/m5/npnr/xilinx/rulec/rulec_size
for v in py fpc fp; do
  case $v in py) x=(--py-round --line-order cpython --set-order cpython);; fpc) x=(--line-order cpython --set-order cpython);;
    fp) x=(--line-order canonical --set-order canonical);; esac
  RULEC_TRACE=1 nice -n 10 "$B" --sdf "$R/ca/rule_$b/soak.sdf" --json "$R/routed.json" --sizes "$R/ca/seed1/pnr/sizes.vh" \
    --band "$b" --out "$O/$v" --route "$R/ca/seed1" --mode incr --threads 1 --guard-lo "$GL" --guard-hi "$GH" \
    --pad-stall "$PS" --hash-seed "${PYTHONHASHSEED:-1}" "${x[@]}" > "$O/$v.err" 2>&1 || echo "trace_m5: $v rc=$?"
done
for v in py fpc fp; do
  echo "$v vs Python step (rule_$b/sizes.vh): $(diff <(grep '^`define' "$R/ca/rule_$b/sizes.vh") <(grep '^`define' "$O/$v/sizes.vh") | grep -c '^[<>]') line(s) differ"
done
diff <(grep '^`define' "$O/py/sizes.vh") <(grep '^`define' "$O/fp/sizes.vh") | grep '^[<>]'
echo "greedy steps that differ (py < > fpc):"
diff <(grep '^RULEC_TRACE greedy' "$O/py.err") <(grep '^RULEC_TRACE greedy' "$O/fpc.err") | grep '^[<>]' | cut -c1-300
python3 "$D/repo/npnr/data/rulec4/trcmp.py" "$O/py.err" "$O/fpc.err" | cut -c1-300
