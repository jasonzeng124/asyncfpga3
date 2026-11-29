#!/usr/bin/env bash
# baseline_graph.sh SPEC -- a board spec's route rebuilt by the baseline toolchain tc/base and CHECKED byte for byte
# (board_rebuild.sh: sdf and trimmed fasm), timed by the event graph at the flow column (p_corner.sh worst), and made
# into a template for nextpnr's cycle-time timing (mk_template.py -> runs/tmpl/<K>_s<SEED>.tsv).  Work files:
# ~/dev2/proj/afpga-npnr/runs/base (hw/bq_K_S, pc/K_sS_worst); own lane per kernel so several can build at once.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
SPEC=$(readlink -f "$1")
. ~/.venvs/afpga/bin/activate
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/base BQ_RUNS=$D/runs/base BQ_LANE=npnr_base_$K
export BD_TOOLCHAIN_LOG=$D/runs/base/toolchain.log
mkdir -p $D/runs/base $D/runs/tmpl
cd $D/repo
nice -n 10 research/tools/suite/board_rebuild.sh "$SPEC" || { echo "baseline_graph: $K s$S NOT REPRODUCED"; exit 1; }
VF=kernels/$K/vec.hex; [ -f "$VF" ] || VF=research/data/suite/vec/$K.hex
W=$D/runs/base/pc/${K}_s${S}_worst
nice -n 10 research/tools/corner/p_corner.sh "$D/runs/base/hw/bq_${K}_$S" "$K" "$W" "$VF" worst > "$W.txt" 2>&1
grep -o 'P=[0-9]*.*VERDICT: [A-Z]*' "$W.txt" | head -1
OD=$(grep -o 'odata=[0-9a-f]*' "$W.txt" | sort -u | tr '\n' ' ')
echo "baseline_graph: $K s$S $(grep -o 'P=[0-9]*' "$W.txt" | head -1) spec $(sed -n 's/.*P=\([0-9]*\);.*/\1/p' "$SPEC" | head -1) $OD"
python3 npnr/tools/mk_template.py "$W/eventgraph" "$D/runs/tmpl/${K}_s${S}.tsv"
