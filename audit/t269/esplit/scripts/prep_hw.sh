#!/usr/bin/env bash
# T269 esplit: the GLS / rule input dir hw/ from the rebuilt route (out/): bit, nextpnr SDF, TRIMMED routed json (the
# shipped bits' json; trims are LUT INIT only), the route's prjxray SDF (xray_delay.py, as lane2.sh makes it for the rule),
# the as-built sizes (size_io.py cur, as size_step.sh makes it) for corner_audit's sizes.vh.
set -u
E=/tmp/bot/t269/esplit; O=$E/out; H=$E/hw; R=$E/src; D=prime_bench_gen
export TC=$SHARED/research_tc/npnr_a18
rm -rf $H; mkdir -p $H
cp $O/$D.bit $O/$D.sdf $O/$D.fasm $O/${D}_routed.json $H/
cp $O/${K:-prime}_kernel_bench.v $H/ 2>/dev/null
PYTHONPATH=$TC/openxc7-src/prjxray timeout 1200 python3 $R/cells/gls/fid/xray_delay.py --routed $H/${D}_routed.json --sdf $H/$D.sdf --out $H/xray.sdf > $H/xray.log 2>&1
PYTHONPATH=$TC/openxc7-src/prjxray timeout 1200 python3 $R/cells/gls/fid/xray_delay.py --routed $O/${D}_routed.untrimmed.json --sdf $H/$D.sdf --out $H/xray_untrimmed.sdf > $H/xray_u.log 2>&1
python3 $R/research/tools/inplace/size_io.py cur $R $H/${D}_routed.json $R/research/data/validation/specs/x2/prime_s1_start.vh $H/sizes.vh
md5sum $H/* > $H/md5.txt
echo "prep done $(date -u)" >> $H/md5.txt
