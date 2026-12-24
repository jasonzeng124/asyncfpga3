#!/usr/bin/env bash
# cutwalks.sh ID CORNER -- which walks the ACK CUT cut: research's sign-off at c2d4f478bc3 on refdack.sh's route of ID
# with CA_DEBUG_FOREIGN (install_ackcut logs "ACKCUT-<walk|walk_floor> at <launch>: <why>" per walked graph and launch;
# A' logs "ACKCUT <cell> at <C node>: <why>"), against the C++ (rulec_size --signoff, compat) with RULEC_DEBUG_FOREIGN
# ("ACKCUT-cutwalk at <launch>: without <arcs>" per cut walk it makes).  Out: runs/dack/cutwalk/ID_CORNER.{py,cxx}.log.
set -u
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/v341b/res; id=$1; c=$2; P=$N/runs/dack/ref/$id; O=$N/runs/dack/cutwalk
mkdir -p $O; rm -f $O/${id}_$c.py.log $O/${id}_$c.cxx.log; rm -rf $O/rule_${id}_$c
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
PD=$(awk '{for(i=1;i<=NF;i++) if($i=="dip") print $(i+1)}' $P/source.txt)
env CA_DEBUG_FOREIGN=$O/${id}_$c.py.log CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= \
  BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  nice -n 10 taskset -c ${CPUS:-4,5} python3 $R/research/tools/signoff_size.py $P/route --corner $c --prefix bridge_i.udut. \
  --out $O/rule_${id}_$c ${PD:+--dip $PD} > $O/${id}_$c.py.out 2>&1
echo "python rc=$? verdict vs refdack's: $(cmp -s $O/rule_${id}_$c/verdict.tsv $P/rule_$c/verdict.tsv && echo SAME || echo DIFFER)"
RULEC_DEBUG_FOREIGN=$O/${id}_$c.cxx.log $N/scratch/dack/cmpdack.sh $id $c cw > /dev/null 2>&1
find $O/rule_${id}_$c -name '*.sdf' -delete
echo "python: $(grep -c 'cut 1 arc' $O/${id}_$c.py.log) cut walk/A' decision lines; distinct launches cut:"
grep -E "^ACKCUT-(walk|walk_floor) at .*: cut " $O/${id}_$c.py.log | sed -E 's/^ACKCUT-[a-z_]+ at ([^:]+): .*/\1/' | sort | uniq -c
grep -E "^ACKCUT [^-].* at .*: cut " $O/${id}_$c.py.log | sed -E 's/: cut.*//' | sort | uniq -c
echo "c++: $(grep -c '^ACKCUT-cutwalk' $O/${id}_$c.cxx.log) cut walks; distinct launches:"
grep "^ACKCUT-cutwalk" $O/${id}_$c.cxx.log | sed -E 's/^ACKCUT-cutwalk at ([^ :]+).*: without (.*)/\1 without \2/' | sort | uniq -c
