#!/bin/bash
# neg.sh KIND BASE_B -- one negative control on a Dynamatic route whose dyn_gate.sh WORK is BASE_B/gls:
#   routed.sdf edits (KIND without a_): edited routed.sdf -> gen.py (gls38.sh's environment) -> both gates
#   annot.sdf edits (a_*): gen.py's base outputs, annot.sdf edited -> both gates; a_missing_file: annot.sdf removed
#   value: netlist_baked.v's first ICBUF D + 1 ps -> both gates
# then the generator's own parse of netlist_baked.v (gen_sim.py code, the dyn38 host): what it does with the edit
set -uo pipefail
K=$1; BB=$2; BW=$BB/gls
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt; G=$WT/cells/gls; S=/tmp/bot/tmp/gen_annot/scripts
export TMPDIR=/tmp/bot/tmp/gen_annot PYTHONPATH=$SH/research_tc/npnr_a18/openxc7-src/prjxray
N=/tmp/bot/tmp/gen_annot/neg/$(basename $BB)/$K; rm -rf $N; mkdir -p $N; cd $N
cp $BW/routed.json $BW/dyn38_mem.v .
case $K in
  a_*|value)
    cp $BW/routed.sdf $BW/annot.sdf $BW/netlist.v $BW/netlist_baked.v $BW/names.map .
    case $K in
      a_missing_file) rm annot.sdf; echo "$K: annot.sdf removed" > edit.txt;;
      value) cp netlist_baked.v nb.orig; python3 - > edit.txt <<'PY'
import re
s = open('nb.orig').read()
m = re.search(r"ICBUF #\(\.D\((\d+)\)\) (ic_\d+) ", s)
print("value: netlist_baked.v %s D %s -> %d" % (m.group(2), m.group(1), int(m.group(1)) + 1))
s = s[:m.start(1)] + str(int(m.group(1)) + 1) + s[m.end(1):]
open('netlist_baked.v', 'w').write(s)
PY
        rm nb.orig;;
      *) mv annot.sdf annot.orig; python3 $S/edit_sdf.py $K annot.orig annot.sdf > edit.txt; rm annot.orig;;
    esac;;
  *)
    python3 $S/edit_sdf.py $K $BW/routed.sdf routed.sdf routed.json > edit.txt
    GLS_WORK=$N GLS_MODEL=fid GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 \
      GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 python3 $G/gen.py > gen.log 2>&1
    echo "gen.py rc=$? $(grep -h 'SDF claims\|IOPATH  claimed' gen.log | tr '\n' ' ')" >> edit.txt
    cmp -s names.map $BW/names.map || echo "names.map differs from the base" >> edit.txt;;
esac
iverilog -gspecify -DDYN38_TOP=tb_gate.dut -I. -o gate.vvp $G/tb_gate.v netlist.v $G/prims.v $BB/host/dynsil_ps7.v dyn38_mem.v > gate_compile.log 2>&1
vvp gate.vvp > annotate_ivl.log 2>&1; echo "vvp rc=$?" >> annotate_ivl.log; rm -f gate.vvp
nw=$(grep -ciE 'SDF (WARNING|ERROR)' annotate_ivl.log); dn=$(grep -c ANNOTATE_DONE annotate_ivl.log)
IV=PASS; { [ "$dn" = 0 ] || [ "$nw" != 0 ]; } && IV=FAIL
python3 $WT/research/data/speed/gen/annot_gate.py . netlist_baked.v > annotate.log 2>&1; grc=$?
gw=$(grep -ciE 'SDF (WARNING|ERROR)' annotate.log); gd=$(grep -c ANNOTATE_DONE annotate.log)
GV=PASS; { [ "$gd" = 0 ] || [ "$gw" != 0 ]; } && GV=FAIL
GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$BB/host/dynsil_ps7.v GENSIM_DYN_MEM=$N/dyn38_mem.v python3 -I $WT/research/data/speed/gen/gen_sim.py code netlist_baked.v gs > gensim.log 2>&1; src=$?
rm -rf gs
{ echo "== $K"; cat edit.txt
  echo "iverilog gate (gls38 rule): $IV  ANNOTATE_DONE=$dn SDF warn/err lines=$nw  $(grep -iE 'SDF (WARNING|ERROR)|^WARNING' annotate_ivl.log | head -2 | sed 's#/orcd[^ ]*/##' | cut -c1-200 | tr '\n' '|') $(grep 'vvp rc' annotate_ivl.log)"
  echo "generator gate:             $GV  ANNOTATE_DONE=$gd SDF warn lines=$gw rc=$grc  $(grep '^SDF WARNING' annotate.log | head -2 | cut -c1-220 | tr '\n' '|')"
  echo "                            $(grep '^GENANNOT' annotate.log | cut -c1-400)"
  echo "gen_sim.py code (the generator's parse): rc=$src $(grep -v '^\s*$' gensim.log | tail -1 | cut -c1-200)"; } > summary.txt
cat summary.txt
