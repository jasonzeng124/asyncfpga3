#!/bin/bash
# synth_dyn.sh FRONT_K_DIR K OUTDIR -- yosys as research/tools/dyn38/build38.sh step 4 (synth_xilinx -flatten -nosrl -nolutram
# -nobram -noclkbuf), on the export alone, through DSP mapping; prints the DSP configurations (dspcfg.py)
R=$SHARED/helpers/gen_cover/wt; TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
F=$1; K=$2; O=$3; mkdir -p $O
$TC/openxc7/bin/yosys -p "
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find $F/v -name '*.v' | sort | tr '\n' ' ')
synth_xilinx -family xc7 -top $K -flatten -nosrl -nolutram -nobram -noclkbuf -run begin:map_luts
hierarchy -top $K
select $K
write_json -selected $O/$K.json
stat
" > $O/$K.synth.log 2>&1 || { echo "SYNTH FAILED $(tail -2 $O/$K.synth.log)"; exit 1; }
python3 $SHARED/helpers/gen_cover/scripts/dspcfg.py $O/$K.json $R/cells/gls $R/research/data/speed/gen
