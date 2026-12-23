#!/usr/bin/env bash
cd /tmp/bot/t274/c4
H=routes/fold64_s2/hw/fold64_bench_gen_routed.json; V=rs/kernels/fold64/vec.hex; E=out/oracle/fold64.exp
r() { n=$1; shift; ./scripts/run_gls.sh "$@" > gls/$n.out 2>&1; echo "$n $(cat gls/$n/result.txt 2>/dev/null)"; }
r f64_smax_d30_24000 routes/fold64_s2/smax $H gls/f64_smax_d30_24000 $V $E 63 neg/f64_d30_24000.gls.sed
r f64_smax_d30_27000 routes/fold64_s2/smax $H gls/f64_smax_d30_27000 $V $E 63 neg/f64_d30_27000.gls.sed
r f64_min_d30_17500_P10 routes/fold64_s2/min $H gls/f64_min_d30_17500_P10 $V $E 63 neg/f64min_d30_17500.gls.sed 10000
r f64_min_d30_20000_P10 routes/fold64_s2/min $H gls/f64_min_d30_20000_P10 $V $E 63 neg/f64min_d30_20000.gls.sed 10000
export GLS_EXTRA=+RUNGAP=0
r f64_min_base_P10_G0 routes/fold64_s2/min $H gls/f64_min_base_P10_G0 $V $E 63 "" 10000
r f64_min_in20000_P10_G0 routes/fold64_s2/min $H gls/f64_min_in20000_P10_G0 $V $E 63 neg/f64min_in20000.gls.sed 10000
r f64_min_in16000_P10_G0 routes/fold64_s2/min $H gls/f64_min_in16000_P10_G0 $V $E 63 neg/f64min_in16000.gls.sed 10000
unset GLS_EXTRA
r f64_min_in20000_P10 routes/fold64_s2/min $H gls/f64_min_in20000_P10 $V $E 63 neg/f64min_in20000.gls.sed 10000
echo QDONE
