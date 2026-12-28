#!/bin/bash
# synth_k.sh KERNEL_V TOP OUTDIR -- yosys through DSP mapping as cells/hw/build_bench.sh runs it (BD_DSP=1), kernel module
# only: gen_cover's stage 4 census script with the repo taken from this checkout (R) and cells_sim.v read with -specify
# as build_bench.sh reads it.  Writes OUTDIR/TOP.json.
R=${R:-$(cd "$(dirname "$0")/../../../../../.." && pwd)}; TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
V=$1; T=$2; O=$3; mkdir -p "$O"
opt=""; for o in "$R"/cells/rtl/optin/*.v; do m=$(basename "$o" .v); grep -q "^ *$m " "$V" && opt="$opt $o"; done
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $opt $R/cells/rtl/*.v $V
synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top $T -run begin:map_luts
hierarchy -top $T
select A:keep_hierarchy $T
write_json -selected $O/$T.json
stat
" > "$O/$T.synth.log" 2>&1 || { echo "SYNTH FAILED $(tail -2 "$O/$T.synth.log")"; exit 1; }
