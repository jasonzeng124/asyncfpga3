#!/bin/bash
# mkxray.sh TREE NAME CPU -- land341b (after rev2fix's tools/mkxray.sh): r/NAME for the three rev2fix routes (rcache tm12 /
# dd1 / cl1 s1, npnr_a18 8eb763d9512916cd, unpacked in /tmp/bot/tmp/l341b/routes) made with TREE's xray_delay.py (a18's prjxray).
T=$1; ON=$2; CPU=${3:-18}
TC=$SHARED/research_tc/npnr_a18; export TMPDIR=/tmp/bot/tmp/l341b/tmp PYTHONDONTWRITEBYTECODE=1
for n in tm12 dd1 cl1; do d=/tmp/bot/tmp/l341b/routes/$n/seed1; D=$(basename $d/hw/*_bench_gen.sdf .sdf)
  PYTHONPATH=$TC/openxc7-src/prjxray taskset -c $CPU python3 $T/cells/gls/fid/xray_delay.py --routed $d/hw/${D}_routed.json --sdf $d/hw/$D.sdf --out $d/r/$ON > $d/r/$ON.log 2>&1
  echo "$n $ON rc $? md5 $(md5sum < $d/r/$ON | cut -d' ' -f1) FAST_MAX $(grep -c FAST_MAX $d/r/$ON) IOPATH_DI $(grep -c 'IOPATH DI' $d/r/$ON)"
done
