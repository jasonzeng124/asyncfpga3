#!/bin/bash
# after_build_dd2.sh: wait for the digitdiv s2 dv3 build, then ceret_one + dead_vs_fasm on it.
B=/tmp/bot/t270/divack3; cd $B
P=build/route_dv3_digitdiv_2/seed1/pnr; HW=build/runs_dv3/hw/route_digitdiv_2
until [ -f $P/soak_xray.sdf ] || grep -q -E "FAILED" $HW/env.txt 2>/dev/null; do sleep 30; done
grep -E "FAILED|done" $HW/env.txt
[ -f $P/soak_xray.sdf ] || exit 1
bash scripts/ceret_one.sh dv3_digitdiv_s2 $B/$P/soak_xray.sdf $B/$P/soak_routed.json
TG=$SHARED/research_tc/npnr_a18/openxc7/share/nextpnr/prjxray-db/zynq7/xc7z010/tilegrid.json
timeout 1200 python3 scripts/dead_vs_fasm.py trees/new $P/soak_routed.json $HW/digitdiv_bench_gen.fasm $TG > runs/dead_vs_fasm_dv3_digitdiv_s2.txt 2>&1
timeout 1200 python3 scripts/dead_vs_fasm.py trees/new $P/soak_routed.json $HW/digitdiv_bench_gen.fasm $TG --broken > runs/dead_vs_fasm_dv3_digitdiv_s2_broken.txt 2>&1
python3 scripts/ceret_cmp.py runs/ceret/dv3_digitdiv_s2
tail -n 3 runs/dead_vs_fasm_dv3_digitdiv_s2.txt runs/dead_vs_fasm_dv3_digitdiv_s2_broken.txt
for v in old set; do cat runs/ceret/dv3_digitdiv_s2/$v.gate; done
