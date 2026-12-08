#!/usr/bin/env bash
# T259: own synthesis of one kernel bench (T258 synth.sh with the v24 emission env, MC=1 or 0) -- from FXD/K
# steps 1-2 + its yosys script, at research commit RC, with the emission environment of suite13t_s5a_v17ip (or ENVSET=v14
# for the arbitrated host port).  No place / route.  usage: synth.sh KERNEL [ENVSET]  -> /tmp/bot/t258/ENVSET/KERNEL/
set -u
K=$1; ES=$2; W=/tmp/bot/rs; B=/tmp/bot/t258/$ES/$K; FXD=${FXD:-$W/build/frontend}
rm -rf $B; mkdir -p $B/build; cp -r $W/cells $B/cells; cp -r $W/bdc $B/bdc; mkdir -p $B/build/frontend; cp -r $FXD/$K $B/build/frontend/
case $ES in
  v17ip) XE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BD_DSP=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2";;
  x24) XE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BD_DSP=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1";;
  mc0) XE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BD_DSP=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=0";;
esac
source $TC/openxc7/export.sh >/dev/null 2>&1
cd $B/cells; TOP=${K}_bench_gen; MLIR=../build/frontend/$K/comp/handshake_transformed.mlir; mkdir -p build/gen
{
env $XE python3 ../bdc/auto.py $MLIR build/gen/${K}_auto.mlir || exit 2
env $XE python3 ../bdc/emit.py build/gen/${K}_auto.mlir --no-top --host-mem -o build/gen/${K}_kernel_bench.v || exit 3
env $XE python3 hw/gen_bench.py $K --top $TOP -o build/gen/$TOP.v || exit 4
SRCS="rtl/*.v build/gen/${K}_kernel_bench.v build/gen/$TOP.v"
for o in rtl/optin/*.v; do m=$(basename $o .v); grep -q "^ *$m " build/gen/${K}_kernel_bench.v && SRCS="$o $SRCS"; done
Y=$TC/openxc7/bin/yosys; CS=$TC/openxc7/share/yosys/xilinx/cells_sim.v; CX=$TC/openxc7/share/yosys/xilinx/cells_xtra.v
$Y -p "
read_verilog -lib -specify $CS
read_verilog -lib $CX
read_verilog $SRCS
synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top $TOP -run begin:map_luts
opt_expr -mux_undef -noclkinv
abc -luts 2:2,3,6:5,10,20
clean
techmap -map +/xilinx/ff_map.v
techmap -map +/xilinx/lut_map.v -map +/xilinx/cells_map.v -D LUT_WIDTH=6
opt_lut_ins -tech xilinx
synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top $TOP -run finalize:
write_json $B/$TOP.json
stat
" > $B/synth.log 2>&1 || exit 5
} > $B/run.log 2>&1
echo "$K $ES rc=$? $(ls -la $B/$TOP.json 2>/dev/null | awk '{print $5}')"
