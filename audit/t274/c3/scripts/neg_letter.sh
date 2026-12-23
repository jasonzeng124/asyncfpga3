#!/usr/bin/env bash
# neg_letter.sh TREE -- auditor helper c3: the patch picks CARRY4_O5 by "driver is a LUT O5 in the same SITE"; a same-site
# O5 of ANOTHER letter (A5LUT O5 -> DI1) can only reach DI1 through the B bypass (BX), so prjxray's class is CARRY4_BX.
# Synthetic route as dyntool's test (SLICE_X4Y70, SLICEM of CLBLM_L); the routed net carries the real site pips.
T=$1; W=$(mktemp -d /tmp/bot/t274/c3/work/tmp/nl.XXXX)
python3 - "$W" <<'PY'
import json, sys
w = sys.argv[1]
cells = {"l0": {"type": "SLICE_LUTX", "attributes": {"NEXTPNR_BEL": "SLICE_X4Y70/A5LUT"}, "parameters": {"INIT": "10"},
                "connections": {"A1": [10], "O5": [20]}},
         "c0": {"type": "CARRY4", "attributes": {"NEXTPNR_BEL": "SLICE_X4Y70/CARRY4"}, "parameters": {},
                "connections": {"DI1": [20], "S1": [30], "CO3": [40], "CIN": [], "CYINIT": []}}}
nets = {"a0": 10, "o5_A_to_DI1": 20, "s1": 30, "co3": 40}
rt = {"o5_A_to_DI1": "SITEWIRE/SLICE_X4Y70/BCY0_OUT;SITEPIP/SLICE_X4Y70/BCY0/BX;1;SITEWIRE/SLICE_X4Y70/BX;CLBLM_L_X4Y70/CLBLM_M_BX;1;SITEWIRE/SLICE_X4Y70/A5LUT_O5;;1"}
netnames = {n: {"bits": [b], "attributes": {"ROUTING": rt.get(n, "x")}} for n, b in nets.items()}
json.dump({"modules": {"top": {"cells": cells, "netnames": netnames}}}, open(w + "/r.json", "w"))
open(w + "/r.sdf", "w").write('(DELAYFILE (SDFVERSION "3.0") (DESIGN "t") (PROGRAM "nextpnr") (DIVIDER /) (TIMESCALE 1ps)\n'
  ' (CELL (CELLTYPE "CARRY4") (INSTANCE c0)\n    (DELAY\n      (ABSOLUTE\n        (IOPATH S1 CO3 (500:500:500) (500:500:500))\n      )\n    )\n  )\n)\n')
PY
PYTHONPATH=$TC/openxc7-src/prjxray XRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7 python3 $T/cells/gls/fid/xray_delay.py --routed $W/r.json --sdf $W/r.sdf --out $W/o.sdf > $W/log 2>&1
echo "xray_delay rc $?; DI line: $(grep 'IOPATH DI1 CO3' $W/o.sdf | sed 's/^ *//')"
echo "prjxray SLICEM CARRY4_BX DI1->CO3 = (150::187)(419::520) -> 150:419:520 FAST_MAX 187; CARRY4_O5 = 108:325:427 FAST_MAX 142"
grep carry4 $W/log
