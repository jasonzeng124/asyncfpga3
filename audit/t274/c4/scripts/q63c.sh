#!/usr/bin/env bash
cd /tmp/bot/t274/c4
until grep -q QDONE tmp/q63.log; do sleep 10; done
H=routes/fold64_s2/hw/fold64_bench_gen_routed.json; V=rs/kernels/fold64/vec.hex; E=out/oracle/fold64.exp
r() { n=$1; shift; ./scripts/run_gls.sh "$@" > gls/$n.out 2>&1; echo "$n $(cat gls/$n/result.txt 2>/dev/null)"; }
export GLS_EXTRA=+RUNGAP=0
for x in 16000 19000 22000 26000; do r f64_min_inE${x}_P10_G0 routes/fold64_s2/min $H gls/f64_min_inE${x}_P10_G0 $V $E 63 neg/f64min_inE$x.gls.sed 10000; done
unset GLS_EXTRA
r f64_min_inE26000_P10 routes/fold64_s2/min $H gls/f64_min_inE26000_P10 $V $E 63 neg/f64min_inE26000.gls.sed 10000
echo GLSDONE
./scripts/run_rule.sh negroutes/f64_inE20000 research/data/tripfuse/board_comp/fold64_s2.spec rules/neg_f64_inE20000 63 slow
echo Q63C_DONE
