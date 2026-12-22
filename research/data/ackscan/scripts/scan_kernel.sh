#!/bin/bash
# scan_kernel.sh MLIR OUTDIR "BDC env (space-separated K=V)" -- emit (bdc/auto.py + emit.py --no-top --host-mem, as
# cells/hw/build_bench.sh with BDC_AUTO=1), set every top DELAY_* parameter to 1, flatten with yosys (cells/rtl,
# xilinx primitives as blackboxes, keep_hierarchy dropped), run ackscan.py -> OUTDIR/scan.tsv
set -u
MLIR=$1; O=$2; XE=$3
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; W=${W:-$SHARED/helpers/ackscan/wt}; TC=$SHARED/research_tc/npnr_a18
S=$SHARED/helpers/ackscan/scripts
mkdir -p $O; cd $O || exit 1
unset BDC_LINK_FASTFALL NEXTPNR_ASYNC_GRAPH
env $XE python3 $W/bdc/auto.py $MLIR auto.mlir > log 2>&1 || { echo "AUTO FAIL"; exit 1; }
env $XE BDC_AUTO=1 python3 $W/bdc/emit.py auto.mlir --no-top --host-mem -o kernel.v >> log 2>&1 || { echo "EMIT FAIL $(grep Error log | tail -1)"; exit 1; }
TOP=$(grep -o '^module bdc_[A-Za-z0-9_]* #(parameter DELAY_' kernel.v | tail -1 | awk '{print $2}')
[ -n "$TOP" ] || TOP=$(grep '^module bdc_' kernel.v | tail -1 | awk '{print $2}' | sed 's/[#(].*//')
python3 - "$TOP" <<'PY'
import re, sys
top = sys.argv[1]
src = open("kernel.v").read().split("\n")
for i, ln in enumerate(src):
    if ln.startswith("module %s " % top) or ln.startswith("module %s #" % top):
        src[i] = re.sub(r"(parameter DELAY_[A-Za-z0-9_]+ = )\d+", r"\g<1>1", ln)
open("kernel1.v", "w").write("\n".join(src))
PY
OPT=""; for o in $W/cells/rtl/optin/*.v; do m=$(basename $o .v); grep -q "^ *$m " kernel.v && OPT="$OPT $o"; done
$TC/openxc7/bin/yosys -q -p "read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_sim.v; read_verilog $OPT $W/cells/rtl/*.v kernel1.v; hierarchy -top $TOP; proc; setattr -mod -unset keep_hierarchy *; flatten; opt_clean; select -module $TOP; write_json -selected flat.json" > ys.log 2>&1 || { echo "YOSYS FAIL $(tail -1 ys.log)"; exit 1; }
python3 $S/ackscan.py flat.json $TOP > scan.tsv 2> scan.err || { echo "SCAN FAIL $(tail -1 scan.err)"; exit 1; }
head -1 scan.tsv
