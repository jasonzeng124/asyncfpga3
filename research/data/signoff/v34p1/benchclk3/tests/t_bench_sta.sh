#!/bin/bash
# t_bench_sta.sh TREE PLANT_ENV ROUTED_JSON [ENV...] -- benchclk3 test (audit T273 B3-10): bench_sta.py must time the
# synchronous part of the pins whose cone also reaches an asynchronous source.
#   plant  PLANT_ENV = twoloops s1 x8 (sdf 74c3cb5c) at SLOW_MAX with the audit's own plant (audit/t273/b3/neg/nB_sta/
#          plant.diff: ICBUF ic_000059 into PS7 RDATA9, D 983 -> 20983 ps; RDATA9's cone also holds a latch). PASS iff
#          bench_sta's period >= 27977 ps (the audit's own from-scratch STA, aud_sta.py, for this pin: aud_ps7req.tsv
#          RDATA9 req_final) or bench_sta refuses (exit != 0 with REFUSED). The GLS at 15000 FAILs 4 / 11 (audit; repeated
#          here), at 31000 PASSes 11 / 11.
#   ENV... (optional) unplanted envs: printed, BENCHSTA line, for the no-change table (not a pass / fail here).
# To rebuild PLANT_ENV: benchclk3 tools/build_env.sh x8_twoloops_s1 research/data/suite/board/u8s1/twoloops_s1.spec smax,
# then sed '104273s/#(.D(983))/#(.D(20983))/' on its netlist_baked.v (names.map, nets.map beside it).
T=$(cd "$1" && pwd); E=$2; RJ=$3; shift 3; rc=0
o=$(python3 "$T/cells/gls/ps/bench_sta.py" "$E" "$RJ" --period 12000 2>&1); e=$?
p=$(echo "$o" | sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p')
if { [ -n "$p" ] && [ "$p" -ge 27977 ]; } || { [ $e != 0 ] && echo "$o" | grep -q REFUSED; }; then echo "PASS plant RDATA9 +20 ns: period ${p:-refused} (want >= 27977 or REFUSED)"
else echo "FAIL plant RDATA9 +20 ns: period ${p:-none}, exit $e (want >= 27977 or REFUSED)"; rc=1; fi
echo "   $(echo "$o" | grep '^BENCHSTA')"
for env in "$@"; do echo "   $env: $(python3 "$T/cells/gls/ps/bench_sta.py" "$env" "$RJ" --period 12000 2>&1 | grep '^BENCHSTA')"; done
exit $rc
