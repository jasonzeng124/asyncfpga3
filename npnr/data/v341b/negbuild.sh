#!/usr/bin/env bash
# negbuild.sh PART TARGET... -- check 5's negative controls: a copy of npnr-v341b's xilinx/rulec + xray_rc_core.{cc,h}
# in runs/v341b/neg/PART with that part's commit reverted (patch -R of its diff, restricted to those files; carrydi: its
# xray_rc_core.cc hunks only, so that xray_rc_cli still builds), then make TARGET... there (CPUs 4-5, nice 10, -j2).
set -euo pipefail
P=$1; shift
N=$HOME/dev2/proj/afpga-npnr; SRC=$N/runs/v341b/npnr; O=$N/runs/v341b/neg/$P
declare -A C=([sdf_unescape]=9fdf5f0c [READ_FIRST]=8f2120d3 [carrydi]=e3cdc888 [racehole]=5f597b4b [P3]=160c0c4c [P1]=0b3ba265
              [P2]=91cfd0fe [P4]=5cae817c)
c=${C[$P]:?unknown part}
rm -rf $O; mkdir -p $O/xilinx
cp -a $SRC/xilinx/rulec $O/xilinx/rulec; cp $SRC/xilinx/xray_rc_core.cc $SRC/xilinx/xray_rc_core.h $O/xilinx/
( cd $O/xilinx/rulec && make clean > /dev/null 2>&1 || true )
if [ $P = carrydi ]; then F=(xilinx/xray_rc_core.cc); else F=(xilinx/rulec xilinx/xray_rc_core.cc xilinx/xray_rc_core.h); fi
git -C $SRC diff $c^ $c -- "${F[@]}" ':!xilinx/rulec/xray_rc_cli.cc' ':!xilinx/rulec/Makefile' ':!xilinx/rulec/.gitignore' > $O/revert.diff
( cd $O && patch -R -p1 --no-backup-if-mismatch < revert.diff > patch.log ) || { cat $O/patch.log; exit 1; }
echo "neg $P: reverted $c ($(grep -c '^@@' $O/revert.diff) hunk(s) in $(grep -c '^diff --git' $O/revert.diff) file(s))"
cd $O/xilinx/rulec && nice -n 10 taskset -c ${CPUS:-4,5} make -j2 "$@" > make.log 2>&1 || { tail -5 make.log; exit 1; }
echo "neg $P: built $*"
