#!/usr/bin/env bash
# prep_a1.sh -- the backslash fixture as a sizing round dir: runs/m14/a1/r1 = s11t's A1 route (varshift plain s1,
# BD_SYNTH_ARM=abc9, built at ea5c9fd7c4c + synth_arm + both patches with tc/m13t: runs/s11t/arms/abc9_s1, KEEP):
# routed.json / nextpnr.sdf (symlinks), the xray SDF + arcs.tsv by runs/m14/res's xray_delay.py (= ea5c9fd7c4c's, md5
# 9e772f05; checked against s11t's m13t hook SDF 178544f2), an empty start.vh (the route was built BD_SIZES=none: emit.py's
# estimates, no START line) and sizes.vh = size_io.py cur on it, as size_step.sh's first line makes it.  CPUs 4,5, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/m14/res; F=$D/runs/s11t/arms/abc9_s1; O=$D/runs/m14/a1; d=$O/r1
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m13 PYTHONDONTWRITEBYTECODE=1
rm -rf $O; mkdir -p $d
ln -s $F/varshift_bench_gen_routed.json $d/routed.json; ln -s $F/varshift_bench_gen.sdf $d/nextpnr.sdf
: > $O/start.vh
/usr/bin/time -f "xray %e s wall" -o $O/xray.time env PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c 4,5 \
  python3 $R/cells/gls/fid/xray_delay.py --routed $d/routed.json --sdf $d/nextpnr.sdf --out $d/xray.sdf --arcs $d/arcs.tsv > $O/xray.log 2>&1
echo "xray rc=$? $(cat $O/xray.time): sdf $(md5sum < $d/xray.sdf | cut -c1-8) (s11t m13t hook $(md5sum < $F/m13t_xray.sdf | cut -c1-8): $(cmp -s $d/xray.sdf $F/m13t_xray.sdf && echo EQUAL || echo DIFFER)); arcs.tsv vs hook's: $(cmp -s $d/arcs.tsv $F/m13t_xray.sdf.arcs.tsv && echo EQUAL || echo DIFFER)"
python3 $R/research/tools/inplace/size_io.py cur $R $d/routed.json $O/start.vh $d/sizes.vh; echo "size_io cur rc=$?: $(grep -c define $d/sizes.vh) defines"
echo "backslash cells under bridge_i.udut.: $(python3 -c "import json,sys; c=list(json.load(open(sys.argv[1]))['modules'].values())[0]['cells']; print(sum(1 for n in c if n.startswith('bridge_i.udut.') and '\\\\' in n))" $d/routed.json)"
