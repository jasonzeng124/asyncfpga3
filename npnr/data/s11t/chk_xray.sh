#!/usr/bin/env bash
# chk_xray.sh ARM -- on runs/s11t/arms/ARM_s1 (a route built by build_arms.sh with tc/m13t's NEXTPNR_XRAY_SDF hook):
#   py_new  research's xray_delay.py at ea5c9fd7c4c (re.sub unescape, v34.1b)         -> py_new/xray.sdf, arcs.tsv
#   py_old  the same file with the pre-v34.1b unescape s.replace("\\", "") (NEG CTL)  -> py_old/xray.sdf, arcs.tsv
#   C++     m13t_xray.sdf / .arcs.tsv (m13 6eaaa187's xray_rc, in process)
#   cmp C++ vs py_new (must be equal) and py_old vs py_new (must differ on a route with backslash names)
#   fasm2net --ps7 re-key (ea5c's, and the NEG CTL copy) onto the bits-decoded netlist -> <tag>/max/fid/fasm.sdf, then
#   research's bscheck.py per tag: new (py_new + fasm2net new), m13t (C++ SDF + fasm2net new), old (py_old + fasm2net old)
set -u
D=$HOME/dev2/proj/afpga-npnr; A=$D/runs/s11t/arms/$1_s1; R=$D/runs/s11t/res; O=$D/runs/s11t/old
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m13t PYTHONDONTWRITEBYTECODE=1
export PYTHONPATH=$TC/openxc7-src/prjxray
J=$A/varshift_bench_gen_routed.json; S=$A/varshift_bench_gen.sdf; B=$A/varshift_bench_gen.bit
run() { nice -n 10 taskset -c 4,5 "$@"; }
for t in ${CHK_PY:-new old}; do
  T=$R; [ $t = old ] && T=$O
  mkdir -p $A/py_$t
  run python3 $T/cells/gls/fid/xray_delay.py --routed $J --sdf $S --out $A/py_$t/xray.sdf --arcs $A/py_$t/arcs.tsv \
    > $A/py_$t/xray.log 2>&1; echo "xray_delay $t rc=$?"
done
echo "== C++ (m13t hook) vs xray_delay.py new: SDF $(cmp -s $A/m13t_xray.sdf $A/py_new/xray.sdf && echo EQUAL || echo DIFFER)," \
     "arcs $(cmp -s $A/m13t_xray.sdf.arcs.tsv $A/py_new/arcs.tsv && echo EQUAL || echo DIFFER)"
echo "== py_old vs py_new: SDF $(cmp -s $A/py_old/xray.sdf $A/py_new/xray.sdf && echo EQUAL || echo DIFFER) ($(diff $A/py_old/xray.sdf $A/py_new/xray.sdf | grep -c '^>') lines differ)," \
     "arcs $(cmp -s $A/py_old/arcs.tsv $A/py_new/arcs.tsv && echo EQUAL || echo DIFFER)"
for f in $A/m13t_xray.sdf $A/py_new/xray.sdf $A/py_old/xray.sdf; do echo "  $(md5sum < $f | cut -c1-8) $(basename $(dirname $f))/$(basename $f)"; done
# arcs kept at nextpnr's number on backslash-named destinations (the arcs.tsv flag column)
python3 - $A <<'PY'
import sys, collections
A = sys.argv[1]
for tag, p in (("C++", A + "/m13t_xray.sdf.arcs.tsv"), ("py_new", A + "/py_new/arcs.tsv"), ("py_old", A + "/py_old/arcs.tsv")):
    c = collections.Counter(); fi = None
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if fi is None: fi = f.index("flag"); continue
        c[(f[0], f[fi] or "-")] += 1
    print("  arcs.tsv %-6s" % tag, " ".join("%s:%s=%d" % (k + (v,)) for k, v in sorted(c.items())))
PY
for t in ${CHK_TAGS:-new m13t old}; do
  F=$R; X=$A/py_new/xray.sdf
  [ $t = m13t ] && X=$A/m13t_xray.sdf
  [ $t = old ] && { F=$O; X=$A/py_old/xray.sdf; }
  rm -rf $A/$t; mkdir -p $A/$t/max
  run python3 $F/cells/gls/fid/fasm2net.py --ps7 --bit $B --out $A/$t/max/fid --names $J --sdf $X > $A/$t/fasm2net.log 2>&1
  echo "fasm2net $t rc=$? fasm.sdf $(md5sum < $A/$t/max/fid/fasm.sdf | cut -c1-8)"
  echo "bscheck $t:"; python3 $D/scratch/s11t/bscheck.py $A $t | sed 's/^/  /'
done
