#!/bin/bash
# t_rerun.sh TREE -- benchclk3 test (audit T273 B3-4): the scripts that re-run an existing env's bench take that env's
# bench period (bench_sta.txt's BENCHSTA period_ps, written by bench_gate.sh / fullstack_dump.sh), or refuse without one:
# research/tools/corner/whole_rejudge.sh (default FCLK_PS; a given one must not be shorter), research/tools/gsplit/
# run_env.sh, research/tools/itercost/lengthen.sh.  Fake tree (fake_tree.sh): the vvp stub logs its +FCLK_PS.
T=$(cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd); . "$H/fake_tree.sh"; X=$(mktemp -d); rc=0
res() { if [ "$2" = ok ]; then echo "PASS $1: $3"; else echo "FAIL $1: $3"; rc=1; fi; }
vf() { grep '^vvp' "$FT/calls.log" | grep -o '+FCLK_PS=[0-9]*' | head -1 | cut -d= -f2; }
pt() {   # pt BENCH_P|none: a splitcorner point dir with env/ (bench_sta.txt unless none) and ../exp.txt
  export FT=$X/ft; mkfake "$T" "$FT"; rm -rf "$X/pt"; mkdir -p "$X/pt/p/env"; echo 00000002 > "$X/pt/exp.txt"; echo "1 0" > "$X/vec.hex"
  echo "  SLICE_LUTX #(.TA1O6(100)) c_000001 (.A1(n1), .O6(n2));" > "$X/pt/p/env/netlist_baked.v"
  echo "c_000001 SLICE_X0Y0/A6LUT" > "$X/pt/p/env/names.map"
  [ "$1" = none ] || printf 'SUMMARY stub\nBENCHSTA period_ps=%s req_ps=1 worst_setup_ps=0 setup_fail=0 hold_fail=0 worst_hold_ps=1\n' "$1" > "$X/pt/p/env/bench_sta.txt"
}
# whole_rejudge.sh POINT VEC [F]
for c in "15000 - 15000" "15000 12000 refuse" "none - refuse" "15000 24000 24000"; do
  set -- $c; pt $1; a=(); [ "$2" = - ] || a=("$2")
  e=$( (PATH=$FT/bin:$PATH "$FT/research/tools/corner/whole_rejudge.sh" "$X/pt/p" "$X/vec.hex" "${a[@]}") > "$X/o.txt" 2>&1; echo $?); f=$(vf)
  if [ "$3" = refuse ]; then [ "$e" = 2 ] && [ -z "$f" ] && ok=ok || ok=no; else [ "$f" = "$3" ] && ok=ok || ok=no; fi
  res "whole_rejudge.sh bench_sta=$1 FCLK_PS arg=$2" $ok "exit $e, vvp +FCLK_PS=${f:-not run} (want $3) $(tail -1 "$X/o.txt" | cut -c1-90)"
done
# run_env.sh DIR NETLIST
for c in "15000 15000" "none refuse"; do
  set -- $c; pt $1
  e=$( (PATH=$FT/bin:$PATH "$FT/research/tools/gsplit/run_env.sh" "$X/pt/p/env" netlist_baked.v) > "$X/o.txt" 2>&1; echo $?); f=$(vf)
  if [ "$2" = refuse ]; then [ "$e" = 2 ] && [ -z "$f" ] && ok=ok || ok=no; else [ "$f" = "$2" ] && ok=ok || ok=no; fi
  res "run_env.sh bench_sta=$1" $ok "exit $e, vvp +FCLK_PS=${f:-not run} (want $2)"
done
# lengthen.sh WORK RJ CELL DELTA OUT VEC
echo '{"modules": {"top": {"attributes": {"top": 1}, "cells": {"cellX": {"attributes": {"NEXTPNR_BEL": "SLICE_X0Y0/A6LUT"}}}}}}' > "$X/rj.json"
for c in "12000 12000" "15000 15000" "none refuse"; do
  set -- $c; pt $1; rm -rf "$X/lo"
  e=$( (PATH=$FT/bin:$PATH "$FT/research/tools/itercost/lengthen.sh" "$X/pt/p/env" "$X/rj.json" cellX 500 "$X/lo" "$X/vec.hex") > "$X/o.txt" 2>&1; echo $?); f=$(vf)
  if [ "$2" = refuse ]; then [ "$e" = 2 ] && [ -z "$f" ] && ok=ok || ok=no; else [ "$f" = "$2" ] && ok=ok || ok=no; fi
  res "lengthen.sh bench_sta=$1" $ok "exit $e, vvp +FCLK_PS=${f:-not run} (want $2)"
done
rm -rf "$X"; exit $rc
