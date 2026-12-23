#!/usr/bin/env bash
cd /tmp/bot/t274/c4
r() { n=$1; shift; ./scripts/run_gls.sh "$@" > gls/$n.out 2>&1; echo "$n $(cat gls/$n/result.txt 2>/dev/null)"; }
HC=$(ls routes/crc32buf_s1/hw/*_routed.json | head -1); HP=$(ls routes/prime_s1/hw/*_routed.json | head -1)
VC=rs/kernels/crc32buf/vec.hex; VP=rs/kernels/prime/vec.hex; EC=out/oracle/crc32buf.exp; EP=out/oracle/prime.exp
r crc_smax_base routes/crc32buf_s1/smax $HC gls/crc_smax_base $VC $EC 60
r crc_min_base_P10 routes/crc32buf_s1/min $HC gls/crc_min_base_P10 $VC $EC 60 "" 10000
r prime_smax_base routes/prime_s1/smax $HP gls/prime_smax_base $VP $EP 60
r prime_min_base_P10 routes/prime_s1/min $HP gls/prime_min_base_P10 $VP $EP 60 "" 10000
echo Q60_DONE
