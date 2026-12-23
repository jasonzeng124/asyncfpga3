#!/usr/bin/env bash
cd /tmp/bot/t274/c4
until [ -f gls/f64_min_inE22000_P10_G0/result.txt ]; do sleep 10; done
echo "f64_min_inE22000_P10_G0 $(cat gls/f64_min_inE22000_P10_G0/result.txt)"
H=routes/fold64_s2/hw/fold64_bench_gen_routed.json; V=rs/kernels/fold64/vec.hex; E=out/oracle/fold64.exp
./scripts/run_gls.sh routes/fold64_s2/min $H gls/f64_min_inE26000_P10 $V $E 63 neg/f64min_inE26000.gls.sed 10000 > gls/f64_min_inE26000_P10.out 2>&1
echo "f64_min_inE26000_P10 $(cat gls/f64_min_inE26000_P10/result.txt)"
echo Q63D_DONE
