#!/usr/bin/env bash
# test_xray_carry4_di_pip.sh -- (carrydi: dyntool's test_xray_carry4_di.sh with the DI nets' ROUTING carrying the
# CY0 site pip, as on a real route; expectations unchanged) -- cells/gls/fid/xray_delay.py must give a CARRY4's DI pins prjxray-db's arcs (helper dyntool,
# 2026-12-23; dyntool_carry4_di_arcs.patch). nextpnr's SDF writes a CARRY4's S / CIN / CYINIT arcs only, so without them
# the GLS keeps prims.v's 100 ps nominal for DI -> CO / O and an STA on the SDF has no path through DI (f20c 489).
# Lives outside cells/gls so that adding it does not move the cells/gls tree id (memo keys).
# Synthetic route on real xc7z010 sites (SLICE_X4Y70 / X4Y71: SLICEM of CLBLM_L), template SDF with one S arc per CARRY4:
#   POS-o5   carry c0 (X4Y70): DI1 driven by the SAME site's B5LUT O5, CO3 connected (CO1 not): DI1 -> CO3 must be prjxray's
#            CARRY4_O5 SLICEM arc, (0.108::0.142)(0.325::0.427) ns -> "(IOPATH DI1 CO3 (108:325:427) (108:325:427)) /* FAST_MAX 142 */";
#   POS-x    carry c1 (X4Y71): DI1 driven by a LUT O5 of ANOTHER site (the CY0 mux takes the BX pin): CARRY4_BX SLICEM,
#            (0.150::0.187)(0.419::0.520) -> "(IOPATH DI1 CO3 (150:419:520) ...) /* FAST_MAX 187 */";
#   NEG-out  c0's DI1 -> CO1 must NOT be written (CO1 unconnected);
#   NEG-gnd  c0's DI0, on $PACKER_GND_NET, gets no arc;
#   NEG-same apart from the inserted DI lines the output must equal the same run with the DI lines removed... i.e. the
#            template's own S arcs are still there and unchanged in number;
#   HEAD     run from a checkout without the patch, POS-o5 / POS-x fail (TEST FAIL): the check can fail.
# Needs prjxray (PYTHONPATH) and prjxray-db (XRAY_DB); defaults: $TC (or ~/dev2/lib/fpgatoolchain)'s.
# Prints one line per check and TEST PASS / TEST FAIL; exit 0 only on PASS.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); XD=$R/cells/gls/fid/xray_delay.py
T=${TC:-$HOME/dev2/lib/fpgatoolchain}
export PYTHONPATH=${PYTHONPATH:-$T/openxc7-src/prjxray} XRAY_DB=${XRAY_DB:-$T/openxc7/share/nextpnr/prjxray-db/zynq7}
W=$(mktemp -d "${TMPDIR:-/tmp}/t_c4di.XXXXXX")
python3 - "$W" <<'EOF'
import json, sys
w = sys.argv[1]
def lut(bel, a1, o5):
    return {"type": "SLICE_LUTX", "attributes": {"NEXTPNR_BEL": bel}, "parameters": {"INIT": "10"},
            "connections": {"A1": [a1], "O5": [o5]}}
def carry(bel, di0, di1, s1, co3):
    return {"type": "CARRY4", "attributes": {"NEXTPNR_BEL": bel}, "parameters": {},
            "connections": {"DI0": [di0], "DI1": [di1], "S1": [s1], "CO3": [co3], "CO1": [], "CIN": [], "CYINIT": []}}
cells = {"l0": lut("SLICE_X4Y70/B5LUT", 10, 20), "l1": lut("SLICE_X5Y72/B5LUT", 11, 21),
         "c0": carry("SLICE_X4Y70/CARRY4", 2, 20, 30, 40), "c1": carry("SLICE_X4Y71/CARRY4", 2, 21, 31, 41)}
nets = {"$PACKER_GND_NET": 2, "a0": 10, "a1": 11, "o5_same": 20, "o5_other": 21, "s0": 30, "s1": 31, "co0": 40, "co1": 41}
netnames = {n: {"bits": [b], "attributes": {"ROUTING": "x"}} for n, b in nets.items()}
# carrydi 2026-12-23: the DI nets carry the CY0 site pip a real route has (nextpnr ROUTING "wire;pip;strength;"), so the
# source is read from the route: c0's DI1 from its own B5LUT O5, c1's DI1 through the BX pin (the other site's O5 routed in)
netnames["o5_same"]["attributes"]["ROUTING"] = "SITEWIRE/SLICE_X4Y70/BCY0_OUT;SITEPIP/SLICE_X4Y70/BCY0/B5LUT_O5;1;"
netnames["o5_other"]["attributes"]["ROUTING"] = "SITEWIRE/SLICE_X4Y71/BCY0_OUT;SITEPIP/SLICE_X4Y71/BCY0/BX;1;"
json.dump({"modules": {"top": {"cells": cells, "netnames": netnames}}}, open(w + "/r.json", "w"))
sdf = ['(DELAYFILE (SDFVERSION "3.0") (DESIGN "t") (PROGRAM "nextpnr") (DIVIDER /) (TIMESCALE 1ps)']
for c in ("c0", "c1"):
    sdf += [' (CELL (CELLTYPE "CARRY4") (INSTANCE %s)' % c, '    (DELAY', '      (ABSOLUTE',
            '        (IOPATH S1 CO3 (500:500:500) (500:500:500))', '      )', '    )', '  )']
sdf.append(")")
open(w + "/r.sdf", "w").write("\n".join(sdf) + "\n")
EOF
python3 "$XD" --routed "$W/r.json" --sdf "$W/r.sdf" --out "$W/o.sdf" > "$W/log" 2>&1; rc=$?
ok=1
blk() { awk -v c="$1" '/\(INSTANCE/{on = ($0 ~ "INSTANCE " c "\\)")} on' "$W/o.sdf"; }
echo "xray_delay exit $rc ($(grep -c 'IOPATH' "$W/o.sdf" 2>/dev/null) IOPATH lines; $(grep -E 'carry4_di' "$W/log" | tr -s ' ' | tr '\n' ';'))"
[ "$rc" = 0 ] || ok=0
want='(IOPATH DI1 CO3 (108:325:427) (108:325:427)) /* FAST_MAX 142 */'
blk c0 | grep -qF "$want" && r=ok || { r=FAIL; ok=0; }
echo "POS-o5  c0 DI1 -> CO3 from its own B5LUT O5 = prjxray CARRY4_O5: $r ($(blk c0 | grep -o 'IOPATH DI1 CO3[^/]*' | head -1))"
want='(IOPATH DI1 CO3 (150:419:520) (150:419:520)) /* FAST_MAX 187 */'
blk c1 | grep -qF "$want" && r=ok || { r=FAIL; ok=0; }
echo "POS-x   c1 DI1 -> CO3 from another site (BX)  = prjxray CARRY4_BX: $r ($(blk c1 | grep -o 'IOPATH DI1 CO3[^/]*' | head -1))"
blk c0 | grep -q 'IOPATH DI1 CO1' && { r=FAIL; ok=0; } || r=ok
echo "NEG-out c0 DI1 -> CO1 (CO1 unconnected) not written: $r"
grep -q 'IOPATH DI0 ' "$W/o.sdf" && { r=FAIL; ok=0; } || r=ok
echo "NEG-gnd DI0 on \$PACKER_GND_NET gets no arc: $r"
n=$(grep -c 'IOPATH S1 CO3' "$W/o.sdf"); [ "$n" = 2 ] && r=ok || { r=FAIL; ok=0; }
echo "NEG-same the template's S1 -> CO3 arcs still there (2): $r ($n)"
[ "${KEEP_TEST:-0}" = 1 ] && echo "kept $W" || rm -rf "$W"
[ $ok = 1 ] && { echo "TEST PASS"; exit 0; } || { echo "TEST FAIL"; exit 1; }
