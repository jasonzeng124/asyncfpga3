#!/bin/bash
# negctl3.sh BIN OUT -- negative controls for M3 on countloop sel2_s1 r1, band 0.20: one arc moved under an E row, a J
# row and an A'j row; compare3.py against the untouched reference must flag those rows (DIFFERS), by the amount the
# rule's arithmetic says.
set -u
BIN=$1; mkdir -p "$2"; OUT=$(cd "$2" && pwd)
N=~/dev2/proj/afpga-npnr; SRC=${RULEC_SRC:-$N/runs/rulec3/src}
R=$N/runs/cyc4/fx/sel2_s1/sizer/bq_countloop_1/r1; D=$R/ca/rule_0.20; U=bridge_i.udut
. ~/.venvs/afpga/bin/activate
run() { # name, rulec args...
  local n=$1; shift
  nice -n 10 "$BIN" --sdf "$D/soak.sdf" --json "$R/routed.json" --rows "$OUT/$n.tsv" "$@" 2> "$OUT/$n.err"
  echo "== $n: $*"
  python3 "$N/scratch/rulec3/compare3.py" "$SRC" "$D" "$OUT/$n.tsv" | cut -c1-420 | head -14
}
run base
# E: the request's last hop into umux12.uj0/A5 (320 ps) +500: the request arrives 500 ps later -> guarded +450
run e_req --set-arc "$U.ulink_n118__2.many.stage[1].u.rdly.chain.g[2].u/O6" "$U.umux12.uj0/A5" 820
# J: ucontrol_merge2.uarb1 client 1's A0 into ua1 (306 ps) +300: A0 late +300 -> guarded about -330 (+ shared part)
run j_late --set-arc "$U.ucontrol_merge2_olink.uack.chain.g[1].u/O6" "$U.ucontrol_merge2.uarb1.ua1.u/A3" 606
# A'j: the data into its worst capture, ucmpi4.uz_n172 -> ulink_n127_folink.lat.odd.u/A4 (300 ps) +500: data +500
run aj_data --set-arc "$U.ucmpi4.uz_n172/O6" "$U.ulink_n127_folink.lat.odd.u/A4" 800
# the guard constants: E and J with GUARD_HI 1.15 (every E / J row moves)
run guard_hi --guard-hi 1.15
