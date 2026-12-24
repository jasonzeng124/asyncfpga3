#!/usr/bin/env bash
# bandrw.sh ID... -- rw check 2, the band path: research's corner_audit.py --band 0.20 at the patched tree (runs/rw/res)
# on the reference round runs/rw/ref/ID's route, with the flow's band arguments (scratch/m5c/ref.sh: chain band, guards
# 0.90 / 1.10, CA_CELL_BAND=m36, BD_RAM_GUARD_PS=400), then npnr-rw's rulec_size --band 0.20 compat on corner_audit's own
# corner SDF (scratch/m5d/cmp_m5d.sh's arguments, --mode full): sizes.vh, negative_sized.tsv, verdict.tsv, and every W line
# of the base run (corner_audit's ca_band.txt / tighten log against rulec_size's report).  Out runs/rw/band/ID.  CPUs 6-7.
set -u
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; B=$N/runs/rw/npnr/xilinx/rulec/rulec_size
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
for id in "$@"; do
  P=$N/runs/rw/ref/$id; d=$N/runs/rw/band/$id; rm -rf $d; mkdir -p $d/route/pnr
  for f in soak_xray.sdf soak_routed.json sizes.vh; do ln -s $(readlink -f $P/route/pnr/$f) $d/route/pnr/$f; done
  /usr/bin/time -f "py band0.20 %e s wall %U user %S sys %M KB" -a -o $d/time.txt env \
    CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 CA_CELL_BAND=m36 \
    BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
    BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    nice -n 10 taskset -c 6,7 python3 $R/research/tools/corner_audit.py $d/route --prefix bridge_i.udut. --band 0.20 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $d/py > $d/ca_band.txt 2>&1
  echo "py rc=$?" >> $d/time.txt
  S=$(ls $d/py/*.sdf 2>/dev/null | head -1)
  /usr/bin/time -f "cxx band0.20 %e s wall %U user %S sys %M KB" -a -o $d/time.txt env CA_CELL_BAND=m36 BD_RAM_GUARD_PS=400 \
    nice -n 10 taskset -c 6,7 $B --sdf $S --json $P/route/pnr/soak_routed.json --sizes $P/route/pnr/sizes.vh --band 0.20 \
    --out $d/cx --route $d/cxroute --guard-lo 0.90 --guard-hi 1.10 --pad-stall 10 --prefix bridge_i.udut. --chain-band 0.20 \
    --mode full --threads 1 --py-round --line-order cpython --set-order cpython > $d/cx.err 2>&1
  echo "cxx rc=$?" >> $d/time.txt
  {
    echo "== $id band 0.20: $(tr '\n' ';' < $d/time.txt) corner SDF $(basename "$S")"
    diff <(grep define $d/py/sizes.vh) <(grep define $d/cx/sizes.vh) > /dev/null && echo "sizes.vh SAME ($(grep -c define $d/py/sizes.vh) defines)" || echo "sizes.vh DIFFER"
    diff $d/py/negative_sized.tsv $d/cx/negative_sized.tsv > /dev/null && echo "negative_sized SAME ($(($(wc -l < $d/py/negative_sized.tsv)-1)) rows)" || { echo "negative_sized DIFFER"; diff $d/py/negative_sized.tsv $d/cx/negative_sized.tsv | head -6; }
    cmp -s $d/py/verdict.tsv $d/cx/verdict.tsv && echo "verdict.tsv SAME ($(wc -l < $d/py/verdict.tsv) lines)" || { echo "verdict.tsv DIFFER"; diff $d/py/verdict.tsv $d/cx/verdict.tsv | head -6; }
    for f in $d/py/*.txt $d/ca_band.txt; do grep -h -E "^ *W " $f; done | sed 's/^ *//' | sort -u > $d/w_py.txt
    for f in $d/cx/*.txt $d/cx.err; do grep -h -E "^ *W " $f; done | sed 's/^ *//' | sort -u > $d/w_cx.txt
    echo "W lines: python $(wc -l < $d/w_py.txt), c++ $(wc -l < $d/w_cx.txt); $(diff $d/w_py.txt $d/w_cx.txt > /dev/null && echo SAME || echo DIFFER)"
    diff $d/w_py.txt $d/w_cx.txt | head -10
  } > $d/cmp.txt 2>&1
  cat $d/cmp.txt
  rm -f $d/py/*.sdf $d/cx/*.sdf
done
