#!/bin/bash
# memsum s1 (task 45): the built_at rebuild's files, judged again with r/xray.sdf made by THIS checkout's xray_delay.py
# (the step rejudge_static.sh gained after task 45 had started; the same code, run by hand on the same files)
set -uo pipefail
cd /tmp/bot/tmp/wt_ra
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/ra COLUMNS=1000
S=/tmp/bot/runs/ra/t45/runs/bq; X=/tmp/bot/runs/ra/t45x; rm -rf $X; mkdir -p $X/runs/bq/hw $X/runs/bq/r
cp -r $S/hw/bq_memsum_1 $X/runs/bq/hw/; cp -r $S/r/bq_memsum_1 $X/runs/bq/r/
H=$X/runs/bq/hw/bq_memsum_1; RD=$X/runs/bq/r/bq_memsum_1; D=memsum_bench_gen; O=$X/out; mkdir -p $O
XT=$(cat cells/gls/fid/*.py | md5sum | cut -c1-16); XO=$(cat $RD/xray_tool.txt 2>/dev/null || echo none)
md5sum $RD/xray.sdf > $O/xray_before.md5
PYTHONPATH=$TC/openxc7-src/prjxray python3 cells/gls/fid/xray_delay.py --routed $H/${D}_routed.untrimmed.json --sdf $H/$D.sdf --out $RD/xray.sdf.rj > $O/xray_rj.log 2>&1 && mv $RD/xray.sdf.rj $RD/xray.sdf && echo $XT > $RD/xray_tool.txt || { echo XRAY-FAILED; exit 1; }
md5sum $RD/xray.sdf > $O/xray_after.md5
RUNS=$X/runs taskset -c 16-18 research/tools/static/rejudge_rule.sh $H $RD research/data/tripfuse/board_cutall/memsum_s1.spec $O "sdf=cf4c536b fasm=6cb3e999 bits=spec rebuild=none build_tree=fa0684a471 xray=remade:$XT" > $O/rule.out 2>&1
cat $O/result.txt
