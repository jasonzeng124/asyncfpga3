#!/usr/bin/env bash
# annotate_split.sh ENV ROUTED_JSON WORK [MONITOR.v ...] -- CLAUDE.md's annotation check on the split netlist: gsplit.py on
# ENV/netlist.v (the netlist $sdf_annotate fills in), ENV/annot.sdf cut to the CELLs that stay at gate level, and
# cells/gls/tb_gate.v through iverilog's annotator; prints "annotate DONE|MISSING sdf-warn/err N", and the same with
# the UNCUT annot.sdf (a check that can fail: every arc of a cell the model replaced has no instance to land on).
set -uo pipefail
ENV=$(cd "$1" && pwd); RJ=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); shift 3
T=$(cd "$(dirname "$0")" && pwd); R=$(cd "$T/../../.." && pwd); G=$R/cells/gls
cd "$W"
GSPLIT_NETLIST=netlist.v python3 "$R/cells/gls/ps/gsplit.py" "$ENV" "$RJ" netlist_split_annot.v "$@" > /dev/null
python3 "$R/cells/gls/ps/gsplit_sdf.py" "$ENV/annot.sdf" netlist_split_annot.v annot_split.sdf
iverilog -gspecify -I. -o gate_split.vvp "$G/tb_gate.v" netlist_split_annot.v "$G/prims.v" "$G/ps/ps7_bench.v" > gate_compile.log 2>&1
for S in annot_split.sdf "$ENV/annot.sdf"; do
  ln -sf "$S" annot.sdf
  vvp gate_split.vvp > "annotate_$(basename "$S" .sdf).log" 2>&1 || true
  L=annotate_$(basename "$S" .sdf).log
  echo "$(basename "$S"): annotate $(grep -q ANNOTATE_DONE "$L" && echo DONE || echo MISSING) sdf-warn/err $(grep -ciE 'SDF (WARNING|ERROR)' "$L" || true)"
done
rm -f gate_split.vvp annot.sdf
