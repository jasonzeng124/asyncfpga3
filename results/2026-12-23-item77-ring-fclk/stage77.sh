#!/bin/bash
# Item 77: ro_many_fclk_top beside the August ring route: ring before; F a; ring mid; F b.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_77.sh
D=build/hw/ro_many_fclk_top
echo "== 77 start $(date -u +%F' '%T) tree $(git -C $W rev-parse --short=10 HEAD)"
mkdir -p $D && cp ../research/board/ro_many_fclk/{ro_many_fclk_top.bit,ro_many_fclk_top.sdf,toolchain.txt} $D/
m=$(md5sum < $D/ro_many_fclk_top.bit | cut -c1-32); echo "fclk bit md5 $m"
[ $m = 906aa521e9472e3d27617fe4aa657561 ] || { echo "bit md5 mismatch, stop"; exit 1; }
F() { RO_DESIGN=ro_many_fclk_top RO_FORCE=1 RO_MEAS_TSV=$PWD/$D/measured_$1.tsv hw/board.sh python3 hw/ro_many_measure.py > $D/ring_$1.log 2>&1; rc=$?; echo "fclk $1 exit $rc"; rm -rf $L/fclk_raw_$1; cp -r $D/raw $L/fclk_raw_$1; cp $D/ring_$1.log $D/measured_$1.tsv $L/; }
ring before retry; F a; ring mid; F b
echo "== 77 session done $(date -u +%T)"
