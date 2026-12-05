# Board session 2026-11-29 (third session of the day, "sess1205f"): shared setup, sourced by stageA.sh / stageB.sh.
set -u
A=$HOME/dev2/proj/afpga-board
W=$HOME/runs/tree_cf306a
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 RO_FORCE=1
XSDB=$HOME/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb
cd $W/cells
L=build/hw/sess1205f; mkdir -p $L

# The August ring route, measured fresh (RO_FORCE=1), ratio to August by tools/ring_ratio.py.
ring() {
  local tag=$1 O=build/hw/ro_many_top AUG=../research/board/ro_many_aug t0 rc
  mkdir -p $O; cp $AUG/ro_many_top.bit $AUG/ro_many_top.sdf $AUG/toolchain.txt $AUG/ro_many_top_routed.json $AUG/ro_many_top.fasm $O/
  echo "== ring $tag $(date -u +%H:%M:%S) bit $(md5sum < $O/ro_many_top.bit | cut -c1-8)"
  t0=$(date +%s)
  RO_MEAS_TSV=$PWD/$O/measured_$tag.tsv hw/board.sh python3 hw/ro_many_measure.py > $L/ring_$tag.log 2>&1; rc=$?
  if [ $rc != 0 ] && [ "${2:-}" = retry ]; then
    echo "ring $tag exit $rc on the first try; retrying once (first JTAG connect after idle)"
    cp $L/ring_$tag.log $L/ring_$tag.try1.log
    RO_MEAS_TSV=$PWD/$O/measured_$tag.tsv hw/board.sh python3 hw/ro_many_measure.py > $L/ring_$tag.log 2>&1; rc=$?
  fi
  echo "ring $tag exit $rc ($(( $(date +%s) - t0 )) s)"
  rm -rf $L/ring_raw_$tag; cp -r $O/raw $L/ring_raw_$tag; cp $O/measured_$tag.tsv $L/ 2>/dev/null
  python3 $A/tools/ring_ratio.py $AUG/measured.tsv $O/measured_$tag.tsv $L/ring_$tag.ratio
}
