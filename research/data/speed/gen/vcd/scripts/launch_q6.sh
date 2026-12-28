#!/usr/bin/env bash
# when the divmods rebuild has ended: check it, link the route, start q6 (divmods arms, cmp, dm_post)
R=/tmp/bot/runs/gen_vcd; H=$R/bq/hw/bq_divmods_1; D=divmods_bench_gen
until grep -q 'divmods rebuild rc=' $R/rb/divmods_s1.txt 2>/dev/null; do sleep 15; done
rc=$(sed -n 's/.*divmods rebuild rc=\([0-9]*\).*/\1/p' $R/rb/divmods_s1.txt | tail -1)
s=$(md5sum < $H/$D.sdf | cut -c1-8); f=$(md5sum < $H/$D.fasm | cut -c1-8)
echo "$(date -u +%FT%TZ) divmods rebuild rc=$rc sdf $s fasm $f (spec 009b91ac / 2ce8bba0)" >> $R/launch.log
[ "$s" = 009b91ac ] || { echo "sdf mismatch: q6 not started" >> $R/launch.log; exit 1; }
mkdir -p $R/routes/dm_s1
for x in $D.fasm $D.sdf ${D}_routed.json divmods_kernel_bench.v $D.bit; do [ -e $H/$x ] && ln -sfn $H/$x $R/routes/dm_s1/$x; done
echo "$(date -u +%FT%TZ) launch q6 (fasm $f $([ "$f" = 2ce8bba0 ] && echo '= spec' || echo 'NOT the spec: check'))" >> $R/launch.log
$R/queue3.sh $R/q6.txt > $R/q6.log 2>&1
