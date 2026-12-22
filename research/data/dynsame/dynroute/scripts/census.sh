#!/bin/bash
# census.sh CPU -- for every staged Dynamatic export ($SHARED/dyn38/front*/K/v), build38.sh's yosys synthesis of the kernel
# alone (no wrapper; -top K, same synth_xilinx flags), and the number of cells whose NAME carries the export's directory
# (the cells that put the build dir into nextpnr's SDF). Output: $WD/out/census.tsv (front kernel cells_with_path cells).
set -uo pipefail
CPU=$1; SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/dynroute; T=/tmp/bot/tmp/dynroute
TC=$HOME/dev2/lib/fpgatoolchain; export TMPDIR=$T/tmp; O=$WD/out/census.tsv; C=$T/census; mkdir -p $C; : > $O
for FD in $SHARED/dyn38/front*; do F=$(basename $FD)
  for KD in $FD/*/; do K=$(basename $KD); [ -f $KD/v/$K.v ] || continue
    J=$C/${F}_$K.json
    taskset -c $CPU timeout 900 $TC/openxc7/bin/yosys -q -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find "$KD/v" -name '*.v' | sort | tr '\n' ' ')
synth_xilinx -family xc7 -top $K -flatten -nosrl -nolutram -nobram -noclkbuf
write_json $J" > $C/${F}_$K.log 2>&1
    r=$(python3 -I -c '
import json, sys
d = json.load(open(sys.argv[1])); m = d["modules"][sys.argv[2]]
p = sys.argv[3]; c = [n for n in m["cells"] if p in n]
print(len(c), len(m["cells"]), ",".join(sorted(set(m["cells"][n]["type"] for n in c))) or "-")' $J $K "$KD" 2>/dev/null || echo "ERR - -")
    printf '%s\t%s\t%s\n' $F $K "$(echo $r | tr ' ' '\t')" >> $O; rm -f $J
  done
done
echo "done $(date -u +%FT%TZ)" >> $C/census.done
