#!/usr/bin/env bash
# redo.sh -- cap_static3 (own-pin data) + cmp.py on every vertex run (v1 and NEG); CPU 53
cd /tmp/bot/tmp/sof; H=runs/hw
for r in h_mul_example_1 p_mul_example_1 p_gather_4; do
  K=mul_example; [ $r = p_gather_4 ] && K=gather_4
  J=$H/$r/${K}_bench_gen_routed.json
  for c in slow fast; do
    s3=s3/${r}_v1_$c.txt
    [ $r != p_gather_4 ] && taskset -c 53 python3 -I tools/cap_static3.py $J vtx/$r/v1_$c/run/env/xray.sdf vtx > $s3
    python3 -I tools/cmp.py so2/$r vtx/$r $c "" $( [ $r != p_gather_4 ] && echo $s3) > out2/cmp_${r}_$c.txt 2>&1
  done
done
for d in neg/*_f*/; do
  d=${d%/}; b=$(basename $d); r=${b%_f*}; f=${b##*_f}; sh=${r%_example_1}
  for c in slow fast; do
    [ -d $d/vtx/v1_$c ] || continue
    J=$H/$r/mul_example_bench_gen_routed.json
    taskset -c 53 python3 -I tools/cap_static3.py $J $d/vtx/v1_$c/run/env/xray.sdf vtx > $d/s3_$c.txt
    python3 -I tools/cmp.py $d/so $d/vtx $c "" $d/s3_$c.txt > out2/cmp_neg_${sh}_f${f}_$c.txt 2>&1
  done
done
echo redo done
