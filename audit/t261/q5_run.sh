#!/bin/bash
# q5_run.sh ENV_DIR NETLIST(split|baked) FCLK_PS OUT [FORCE_V] -- audit T261: one GLS run of a splitcorner point (its
# env/ as bench_gate.sh built it) with the audit's own dump of the harness's o_req path (core_o_req, the 2-flop level
# sync, the edge-latch sync, bench_o_ack, the FSM state) to OUT/oreq.vcd.  NETLIST split = gsplit's netlist_split.v
# (bench_gate.sh's run), baked = the whole netlist_baked.v (whole_rejudge.sh's).  Same compile defines and plusargs as
# bench_gate.sh (FCLK_PS, MODE 1, NRUNS 2, the suite's vector file, MEMDUMP, TBATCH, TEND, runt thresholds).
# FORCE_V: an extra Verilog file (e.g. a negative control forcing core_o_req) compiled in.
E=$(cd "$1" && pwd); NL=$2; F=$3; O=$4; FV=${5:-}; mkdir -p "$O"; cd "$O" || exit 1
WSC=${WSC:-/tmp/bot/wsc}; G=$WSC/cells/gls; VEC=${VEC:-$WSC/research/data/suite/vec/share_test_1.hex}
N=netlist_split.v; [ "$NL" = baked ] && N=netlist_baked.v
cat > dump.v <<'V'
module audit_dump;
  initial begin
    $dumpfile("oreq.vcd");
    $dumpvars(0, tb_ps.dut.n6493, tb_ps.dut.n3084, tb_ps.dut.n2173, tb_ps.dut.n1905, tb_ps.dut.n1449,
                 tb_ps.dut.n2009, tb_ps.dut.n3565, tb_ps.dut.n5159, tb_ps.dut.n8187, tb_ps.dut.n7144, tb_ps.dut.n7872);
  end
endmodule
V
MON=""; for f in mon_gen.v runt_mon.v; do [ -f "$E/$f" ] && MON="$MON $E/$f"; done
date -u +%FT%TZ > start.txt
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I"$E" -o run.vvp $G/ps/tb_ps.v "$E/$N" $G/prims.v $G/ps/ps7_bench.v $MON $([ "${NODUMP:-0}" = 1 ] || echo dump.v) $FV > build.log 2>&1 || { echo COMPILE-FAIL; exit 2; }
vvp run.vvp +FCLK_PS=$F +MODE=1 +NRUNS=2 +VECFILE=$VEC +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run.log 2>&1
rm -f run.vvp; date -u +%FT%TZ > end.txt
grep BENCHRES run.log | sed 's/sig=.*odata=/odata=/' | cut -c1-200
