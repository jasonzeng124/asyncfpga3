#!/bin/bash
# t_fullstack.sh TREE -- benchclk3 test (audit T273 B3-4): the bench period of research/tools/corner/fullstack_bands.sh
# (p_corner.sh's runs: slowmax), of research/tools/eventgraph/fullstack_dump.sh (lane2's dump) and p_corner.sh's report,
# run in a fake tree (fake_tree.sh: TREE's scripts, stubbed callees that log their arguments).  bench_sta.py is stubbed to
# print a period (STUB_BENCH_P); the checks read what the split, the simulator, the redump script and the flag got.
#   bands15     STUB 15000: gsplit GSPLIT_PERIOD=15000, gensim_dump +FCLK_PS=15000, dump_split.flag 15000, whole_dump.sh 15000
#   bands12     STUB 12000 (control): everything at 12000, as before
#   bandsfail   bench_sta fails: fullstack_bands exits 3 and never simulates
#   bandsbadp   STUB 15000 but the simulator stub writes BENCHRES at 13000: exit 3, run.log moved aside
#   pcorner     p_corner.sh slowmax, STUB 15000: its P line says bench_p=15000
#   dump15      fullstack_dump.sh, STUB 15000: BENCHCLK-REFUSED, exit 3, no simulation (its readers take 12 ns)
#   dump12      fullstack_dump.sh, STUB 12000 (control): runs at 12000
T=$(cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd); . "$H/fake_tree.sh"; X=$(mktemp -d); rc=0
res() { if [ "$2" = ok ]; then echo "PASS $1: $3"; else echo "FAIL $1: $3"; rc=1; fi; }
setup() { export FT=$X/ft; mkfake "$T" "$FT"; mkdir -p "$X/hw"; : > "$X/hw/k_bench_gen_routed.json"; : > "$X/hw/k_bench_gen.sdf"; : > "$X/hw/k_kernel_bench.v"; echo "1 2" > "$X/vec.hex"; rm -rf "$X/w"; }
runb() { ( cd "$X" && PATH=$FT/bin:$PATH TC=$X "$FT/research/tools/corner/fullstack_bands.sh" "$X/hw" k_bench_gen "$X/w" "$X/vec.hex" ) > "$X/out.txt" 2>&1; echo $?; }
gs() { sed -n 's/^gsplit GSPLIT_PERIOD=\([0-9]*\).*/\1/p' "$FT/calls.log" | head -1; }
fc() { grep '^gensim_dump' "$FT/calls.log" | grep -o '+FCLK_PS=[0-9]*' | head -1 | cut -d= -f2; }
# bands15 / bands12
for P in 15000 12000; do
  setup; e=$(STUB_BENCH_P=$P runb); g=$(gs); f=$(fc); fl=$(cat "$X/w/dump_split.flag" 2>/dev/null); wd=$(grep -o '+FCLK_PS=[0-9]*' "$X/w/whole_dump.sh" 2>/dev/null | cut -d= -f2)
  [ "$g" = $P ] && [ "$f" = $P ] && [ "$fl" = $P ] && [ "$wd" = $P ] && ok=ok || ok=no
  res "fullstack_bands bench_sta=$P" $ok "exit $e, gsplit GSPLIT_PERIOD=${g:-none}, gensim_dump +FCLK_PS=${f:-none}, dump_split.flag=${fl:-none}, whole_dump.sh +FCLK_PS=${wd:-none} (want all $P)"
done
# bandsfail
setup; e=$(STUB_BENCH_P=fail runb); f=$(fc)
[ "$e" = 3 ] && [ -z "$f" ] && ok=ok || ok=no
res "fullstack_bands bench_sta fails" $ok "exit $e, gensim_dump +FCLK_PS=${f:-not run} (want exit 3, not run)"
# bandsbadp: the simulator stub ignores its +FCLK_PS and writes 13000
setup; sed -i 's/^echo "BENCHRES batch=0 fclk_ps=$f /echo "BENCHRES batch=0 fclk_ps=13000 /' "$FT/research/tools/eventgraph/gensim_dump.sh"
e=$(STUB_BENCH_P=15000 runb)
[ "$e" = 3 ] && [ ! -e "$X/w/run.log" ] && ok=ok || ok=no
res "fullstack_bands run at another period" $ok "exit $e, run.log $( [ -e "$X/w/run.log" ] && echo present || echo absent) (want exit 3, absent)"
# pcorner
setup; ( cd "$X" && PATH=$FT/bin:$PATH TC=$X STUB_BENCH_P=15000 "$FT/research/tools/corner/p_corner.sh" "$X/hw" k "$X/w" "$X/vec.hex" slowmax ) > "$X/pc.txt" 2>&1
pl=$(grep '^P=' "$X/pc.txt" | head -1)
echo "$pl" | grep -q ' bench_p=15000 ' && ok=ok || ok=no
res "p_corner slowmax reports the bench period" $ok "P line: '$pl' (want bench_p=15000)"
# dump15 / dump12
for P in 15000 12000; do
  setup; e=$( ( cd "$X" && PATH=$FT/bin:$PATH TC=$X STUB_BENCH_P=$P "$FT/research/tools/eventgraph/fullstack_dump.sh" "$X/hw" k_bench_gen "$X/w" "$X/vec.hex" ) > "$X/out.txt" 2>&1; echo $?); f=$(fc)
  if [ $P = 15000 ]; then [ "$e" = 3 ] && [ -z "$f" ] && grep -q BENCHCLK-REFUSED "$X/out.txt" && ok=ok || ok=no; want="exit 3 BENCHCLK-REFUSED, not run"
  else [ "$f" = 12000 ] && [ "$(cat "$X/w/dump_split.flag" 2>/dev/null)" = 12000 ] && ok=ok || ok=no; want="run at 12000"; fi
  res "fullstack_dump bench_sta=$P" $ok "exit $e, gensim_dump +FCLK_PS=${f:-not run} ($want)"
done
rm -rf "$X"; exit $rc
