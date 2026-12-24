#!/usr/bin/env bash
# formal A121: bdc_muxn's synthesized data mux / decode / request OR (ternary), and the SI search of the per-input cell.
# A123 (2026-12-24): si_mux.py also checks CUT (selline Q5: leg_request_graph's premise) and models ctl_req forked to the joins.
#   formal/tools-A/muxleg/run.sh RESEARCH_CHECKOUT_WITH_selline_v2 OUT/
# RESEARCH_CHECKOUT: a research tree with research/data/selline/patches/selline_v2.patch applied (bdc/emit.py,
# cells/rtl/*.v are read from it). Needs $TC (yosys). Untrusted (Python).
set -euo pipefail
R=$(cd "$1" && pwd); O=$2; H=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$O/v" "$O/j" "$O/neg"
Y=$TC/openxc7/bin/yosys; CS=$TC/openxc7/share/yosys/xilinx/cells_sim.v
python3 "$H/gen.py" "$R" "$O/v" 3x32 4x32 5x32 9x32 17x32 3x1 3x7 17x5 9x8
for f in "$O"/v/*.v; do b=$(basename "$f" .v); top=$(grep -o 'module bdc_muxn[0-9_]*' "$f" | cut -d' ' -f2)
  "$Y" -q -p "read_verilog -lib -specify $CS; read_verilog $R/cells/rtl/*.v $f; synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top $top; write_json $O/j/$b.json" > "$O/j/$b.log" 2>&1 &
done; wait
python3 -I "$H/tern.py" "$O"/j/*.json | tee "$O/tern.txt"
python3 -I "$H/tern.py" --or "$O"/j/*.json | tee -a "$O/tern.txt"
python3 -I "$H/tern.py" --neg "$O/j/m3_1.json" "$O/neg" | tee -a "$O/tern.txt"
python3 -I "$H/si_mux.py" | tee "$O/si.txt"
