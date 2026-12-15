#!/usr/bin/env python3
"""T265: mutants of the knob-free code (c42537904d).  mutants.py WT NAME -> applies mutant NAME to WT in place (each
replacement must match exactly once); mutants.py list -> the names.  Restore with git checkout between mutants."""
import sys
E, S, X = "bdc/emit.py", "cells/verify/skew.py", "research/tools/suite/suite_x4.sh"
M = {
    "m1_mode1":      (E, "    # the read components (the split's former mode 2)", "    return cls\n    # the read components (the split's former mode 2)"),
    "m2_mode2":      (E, "                    if cls[c] != 2:   # an O reader does not join (the former mode 3)", "                    if True:"),
    "m3_nosplit":    (E, "_sink_classes(nodes, fusable, value_consumers) if TRIP_FUSE else None)", "None)"),
    "m4_notrip":     (E, "\nTRIP_FUSE = True\n", "\nTRIP_FUSE = False\n"),
    "m5_cast0":      (E, 'CAST_FUSE = os.environ.get("BDC_CAST_FUSE", "1") == "1"', 'CAST_FUSE = os.environ.get("BDC_CAST_FUSE", "0") == "1"'),
    "m6_max4":       (E, 'MAX_FUSE_NODES = int(os.environ.get("BDC_MAX_FUSE_NODES", "64"))', 'MAX_FUSE_NODES = int(os.environ.get("BDC_MAX_FUSE_NODES", "4"))'),
    "m7_ring8":      (E, 'RING_FUSE_MAX = int(os.environ.get("BDC_RING_FUSE_MAX", "64"))', 'RING_FUSE_MAX = int(os.environ.get("BDC_RING_FUSE_MAX", "8"))'),
    "m8_sib0":       (E, 'SIBLING_FUSE = os.environ.get("BDC_SIBLING_FUSE", "1") == "1"', 'SIBLING_FUSE = os.environ.get("BDC_SIBLING_FUSE", "0") == "1"'),
    "m9_base_max64": (E, 'MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "4")),', 'MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "64")),'),
    "m10_base_trip": (E, "g.update(TRIP_FUSE=False, CAST_FUSE=cast,", "g.update(TRIP_FUSE=True, CAST_FUSE=cast,"),
    "m11_base_sib":  (E, 'SIBLING_FUSE=os.environ.get("BDC_SIBLING_FUSE", "0") == "1")', 'SIBLING_FUSE=os.environ.get("BDC_SIBLING_FUSE", "1") == "1")'),
    "m12_base_cast": (E, 'cast = os.environ.get("BDC_CAST_FUSE", "0") == "1"', 'cast = os.environ.get("BDC_CAST_FUSE", "1") == "1"'),
    "m13_offcyc_m":  (E, "                    if cls[c] != 2:   # an O reader does not join (the former mode 3)", "                    if cls[m] != 2:"),
    "m14_base_ring": (E, 'RING_FUSE_MAX=int(os.environ.get("BDC_RING_FUSE_MAX", "8")),', 'RING_FUSE_MAX=int(os.environ.get("BDC_RING_FUSE_MAX", "64")),'),
    "m15_lapcut_off": (S, "\nGATE_LAPS_OFF = True\n", "\nGATE_LAPS_OFF = False\n"),
    "m16_x4_gate":   (X, 'os=NA\nif [ -s "$CY" ]; then',
                      '[ -s "$CY" ] || out "$L2 form=x2 oshare=NA x4=not-tried(no cyc_$it.txt)"\n'
                      'python3 "$R/research/tools/unroll/oshare.py" "$FX" "$CY" > "$O/oshare.txt" 2>&1\n'
                      'OL=$(grep \'^oshare=\' "$O/oshare.txt" | tail -1)\n'
                      'os=$(echo "$OL" | grep -o \'^oshare=[^ ]*\' | cut -d= -f2)\n'
                      'python3 -c "import sys; sys.exit(0 if float(\'$os\') >= 0.5 else 1)" || out "$L2 form=x2 oshare=$os"\n'
                      'if false; then'),
    "m17_x4_noslow": (X, "python3 -c \"import sys; sys.exit(0 if float('$l4') < float('$l2') else 1)\" 2>/dev/null \\",
                      "python3 -c \"import sys; sys.exit(0)\" 2>/dev/null \\"),
}
if sys.argv[1] == "list":
    print(" ".join(M)); sys.exit(0)
wt, name = sys.argv[1], sys.argv[2]
f, a, b = M[name]
p = f"{wt}/{f}"; s = open(p).read()
assert s.count(a) == 1, (name, s.count(a))
open(p, "w").write(s.replace(a, b))
print(name, "applied to", f)
